import assert from "node:assert/strict";
import { access, readFile } from "node:fs/promises";
import test from "node:test";

test("website is an isolated SvelteKit app with persistent light and dark themes", async () => {
	const packageUrl = new URL("../website/package.json", import.meta.url);
	const packageMetadata = JSON.parse(await readFile(packageUrl, "utf8")) as {
		name: string;
		type: string;
		scripts: Record<string, string>;
		devDependencies: Record<string, string>;
	};
	assert.equal(packageMetadata.name, "mochi-website");
	assert.equal(packageMetadata.type, "module");
	assert.match(packageMetadata.scripts.dev, /vite dev/);
	assert.match(packageMetadata.scripts.check, /svelte-check/);
	assert.match(packageMetadata.scripts.build, /vite build/);
	assert.ok(packageMetadata.devDependencies["@sveltejs/kit"]);
	assert.ok(packageMetadata.devDependencies["@sveltejs/adapter-static"]);

	const viteConfig = await readFile(new URL("../website/vite.config.js", import.meta.url), "utf8");
	assert.match(viteConfig, /sveltekit\(\{\s*adapter:\s*adapter\(\)/);
	assert.equal(await access(new URL("../website/svelte.config.js", import.meta.url)).then(() => true, () => false), false);

	const themeUrl = new URL("../website/src/lib/theme.js", import.meta.url);
	const { getThemePreference, setThemePreference } = await import(themeUrl.href);
	const values = new Map<string, string>();
	const storage = {
		getItem: (key: string) => values.get(key) ?? null,
		setItem: (key: string, value: string) => values.set(key, value),
	};
	assert.equal(getThemePreference(storage), null);
	setThemePreference(storage, "dark");
	assert.equal(getThemePreference(storage), "dark");
	setThemePreference(storage, "light");
	assert.equal(getThemePreference(storage), "light");
	assert.throws(() => setThemePreference(storage, "sepia"), /Unsupported theme/);
});

test("docs registry discovers public articles and generates safe navigation", async () => {
	const { getDocuments, getDocumentBySlug, getNavigation } = await import("../website/src/lib/docs/registry.js");
	const documents = getDocuments();
	assert.ok(documents.length >= 12);
	assert.equal(getDocumentBySlug("introduction")?.title, "Introduction");
	assert.equal(getDocumentBySlug("languages/luml")?.category, "Languages");
	assert.ok(getNavigation().some((category: { title: string }) => category.title === "Getting Started"));
	assert.equal(getDocumentBySlug("missing-article"), undefined);
	for (const document of documents) {
		assert.ok(document.title.length > 0);
		assert.ok(document.description.length > 0);
		assert.ok(typeof document.html === "string");
		assert.ok(Array.isArray(document.headings));
		assert.ok(typeof document.searchText === "string");
		assert.equal(document.draft, false);
		assert.equal(document.hidden, false);
	}
});

test("docs renderer sanitizes raw HTML and unsafe URLs", async () => {
	const { renderMarkdown } = await import("../website/src/lib/docs/render-markdown.js");
	const { mapMarkdownImageUrl } = await import("../website/src/lib/docs/markdown-assets.js");
	const rendered = await renderMarkdown("# Hello\n\n<script>alert('x')</script>\n\n[Bad](javascript:alert(1))\n\n![Example](./images/example.png)", "reference/nested");
	assert.doesNotMatch(rendered.html, /<script/i);
	assert.doesNotMatch(rendered.html, /javascript:/i);
	assert.match(rendered.html, /<h1[^>]*id="[^"]*hello"/);
	assert.equal(mapMarkdownImageUrl("./images/example.png", "reference/nested"), "/images/reference/nested/example.png");
});

test("docs routes expose root, nested, 404, and adjacent navigation contracts", async () => {
	const rootLoader = await import("../website/src/routes/docs/+page.server.js");
	const rootData = await rootLoader.load();
	assert.equal(rootData.document.slug, "introduction");

	const articleLoader = await import("../website/src/routes/docs/[...slug]/+page.server.js");
	const nestedData = await articleLoader.load({ params: { slug: "languages/luml" } });
	assert.equal(nestedData.document.slug, "languages/luml");
	const entries = articleLoader.entries();
	assert.ok(entries.some((entry: { slug: string }) => entry.slug === "languages/luml"));

	try {
		await articleLoader.load({ params: { slug: "missing-article" } });
		assert.fail("missing article should throw 404");
	} catch (error) {
		assert.equal((error as { status: number }).status, 404);
	}

	const { getNavigation, getDocumentBySlug } = await import("../website/src/lib/docs/registry.js");
	const { getAdjacentDocuments } = await import("../website/src/lib/docs/navigation.js");
	const navigation = getNavigation();
	assert.equal(navigation[0]?.title, "Getting Started");
	assert.ok(getDocumentBySlug("quick-start"));
	const adjacent = getAdjacentDocuments(navigation, "quick-start");
	assert.equal(adjacent.previous?.slug, "installation");
	assert.equal(adjacent.next?.slug, "project-structure");
});

test("docs search indexes articles by their stable slug", async () => {
	const { createDocsSearchIndex } = await import("../website/src/lib/docs/search-index.js");
	const index = createDocsSearchIndex([{
		slug: "project-structure",
		title: "Project structure",
		description: "Understand the project tree.",
		headings: [{ text: "Project nodes" }],
		searchText: "Project tree and project nodes.",
		url: "/docs/project-structure",
	}]);
	const [result] = index.search("project");
	assert.equal(result?.id, "project-structure");
	assert.equal(result?.url, "/docs/project-structure");
});

test("docs code copy controls attach to article code and copy its contents", async () => {
	const { installArticleCodeCopy } = await import("../website/src/lib/docs/article-code-copy.js");
	let copied = "";
	const button = {
		type: "",
		className: "",
		textContent: "",
		listener: undefined as ((event: { preventDefault(): void }) => Promise<void>) | undefined,
		addEventListener(_name: string, listener: (event: { preventDefault(): void }) => Promise<void>) {
			this.listener = listener;
		},
		setAttribute() {},
	};
	const code = { textContent: "print('hello')" };
	const pre = {
		ownerDocument: { createElement: () => button },
		querySelector(selector: string) {
			return selector === "code" ? code : null;
		},
		append(child: typeof button) {
			assert.equal(child, button);
		},
	};
	const root = { querySelectorAll: (selector: string) => selector === ".article-content pre" ? [pre] : [] };
	const clipboard = { writeText: async (value: string) => { copied = value; } };

	installArticleCodeCopy(root, clipboard);
	assert.equal(button.type, "button");
	await button.listener?.({ preventDefault() {} });
	assert.equal(copied, "print('hello')");
	assert.equal(button.textContent, "Copied");

	clipboard.writeText = async () => { throw new Error("Permission denied"); };
	await button.listener?.({ preventDefault() {} });
	assert.equal(button.textContent, "Copy failed");
});

test("landing page explains Mochi's Roblox project workflow in plain language", async () => {
	const source = await readFile(new URL("../website/src/routes/+page.svelte", import.meta.url), "utf8");
	assert.match(source, /Build Roblox UI from files/i);
	assert.match(source, /file-driven UI framework/i);
	assert.match(source, /Keep game scripts, UI layouts, and styles in one project/i);
	assert.match(source, /Game logic stays in Luau/i);
	assert.match(source, /Describe what appears on screen/i);
	assert.match(source, /Set colors, sizes, and spacing/i);
	assert.match(source, /mochi init -y/);
	assert.match(source, /href="\/docs\/quick-start"/);
	assert.match(source, /Start a project/);
	assert.doesNotMatch(source, /Browse the docs/);
	assert.match(source, /Install the CLI with npm/);
	assert.match(source, /mochi-roblox-ui v0\.1\.0/);
	assert.match(source, /Install the Studio plugin/);
	assert.match(source, /Install the VS Code extension/);
	assert.match(source, /published extension from the Marketplace/i);
	assert.match(source, /href="\/docs\/vscode-extension"/);
	assert.match(source, /from "@lucide\/svelte"/);
	assert.doesNotMatch(source, /hero-context|section-context/);
	assert.doesNotMatch(source, /source-example|index\.luml|styl\.luss|markupSource|styleSource/);
	assert.doesNotMatch(source, /ComponentShowcase|feature-grid|item-grid|Inventory|Upgrades/);
	assert.doesNotMatch(source, /protocol-v2|Mochi-managed|deterministic|full snapshot/i);
	assert.doesNotMatch(source, /Mochi:CreateWindow|Lorem ipsum|Coming soon|Placeholder/i);
});

test("primary navigation uses direct labels and keeps its controls connected to the mobile menu", async () => {
	const header = await readFile(new URL("../website/src/lib/components/SiteHeader.svelte", import.meta.url), "utf8");
	assert.match(header, /File formats/);
	assert.match(header, />Setup</);
	assert.match(header, />Docs</);
	assert.doesNotMatch(header, /How it works/);
	assert.match(header, /aria-controls="primary-nav-links"/);
});

test("docs and layout loaders stay server-only", async () => {
	assert.equal(await access(new URL("../website/src/routes/+layout.server.js", import.meta.url)).then(() => true, () => false), true);
	assert.equal(await access(new URL("../website/src/routes/docs/+page.server.js", import.meta.url)).then(() => true, () => false), true);
	assert.equal(await access(new URL("../website/src/routes/docs/[...slug]/+page.server.js", import.meta.url)).then(() => true, () => false), true);
});

test("release files provide search, SEO, sitemap, robots, and authoring instructions", async () => {
	assert.equal(await access(new URL("../website/src/lib/components/SearchDialog.svelte", import.meta.url)).then(() => true, () => false), true);
	assert.equal(await access(new URL("../website/src/routes/sitemap.xml/+server.js", import.meta.url)).then(() => true, () => false), true);
	assert.equal(await access(new URL("../website/static/robots.txt", import.meta.url)).then(() => true, () => false), true);

	const layout = await readFile(new URL("../website/src/routes/+layout.svelte", import.meta.url), "utf8");
	assert.match(layout, /og:type/);
	assert.match(layout, /og:title/);
	assert.match(layout, /og:description/);

	const sitemap = await readFile(new URL("../website/src/routes/sitemap.xml/+server.js", import.meta.url), "utf8");
	assert.match(sitemap, /<urlset/);
	assert.match(sitemap, /getDocuments/);

	const robots = await readFile(new URL("../website/static/robots.txt", import.meta.url), "utf8");
	assert.match(robots, /Sitemap:/);

	const footer = await readFile(new URL("../website/src/lib/components/SiteFooter.svelte", import.meta.url), "utf8");
	assert.match(footer, /Created by/);
	assert.match(footer, /https:\/\/github\.com\/cosmic-fi/);

	const tokens = await readFile(new URL("../website/src/lib/styles/tokens.css", import.meta.url), "utf8");
	assert.match(tokens, /--color-sakura:\s*#ff9ebb/i);
	assert.match(tokens, /--color-matcha:\s*#a8d672/i);
	assert.match(tokens, /--color-kinako:\s*#ffd166/i);

	const installation = await readFile(new URL("../website/src/content/docs/installation.md", import.meta.url), "utf8");
	assert.match(installation, /published npm package version is `0\.1\.0`/i);
	assert.match(installation, /npm install --global mochi-roblox-ui/);
	assert.match(installation, /npm install mochi-roblox-ui/);
	assert.doesNotMatch(installation, /public npm release is planned|not available yet/i);

	const vscode = await readFile(new URL("../website/src/content/docs/vscode-extension.md", import.meta.url), "utf8");
	assert.match(vscode, /Mochi Language `0\.1\.0` is published on the Visual Studio Marketplace/i);
	assert.match(vscode, /https:\/\/marketplace\.visualstudio\.com\/items\?itemName=Cosmicfi\.mochi-lang-tool/);
	assert.match(vscode, /code --install-extension Cosmicfi\.mochi-lang-tool/);
	assert.match(vscode, /npm install --global mochi-roblox-ui/);
	assert.doesNotMatch(vscode, /public Marketplace release is\s+planned/i);
});
