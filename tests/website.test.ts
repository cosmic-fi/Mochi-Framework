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

test("website brand palette uses Matcha, gold, and deep royal blue without Sakura tokens", async () => {
	const tokens = await readFile(new URL("../website/src/lib/styles/tokens.css", import.meta.url), "utf8");
	assert.match(tokens, /--color-matcha:\s*#a8d672/i);
	assert.match(tokens, /--color-green:\s*var\(--color-matcha\)/i);
	assert.match(tokens, /--color-gold:\s*#ffc629/i);
	assert.match(tokens, /--color-blue:\s*#1e3a8a/i);
	assert.match(tokens, /--color-blue-foreground:\s*#ffffff/i);
	assert.match(tokens, /--color-background:\s*var\(--color-paper\)/i);
	assert.match(tokens, /--color-coral:\s*#ff4d5e/i);
	assert.match(tokens, /--color-brand:\s*var\(--color-blue\)/i);
	assert.match(tokens, /--color-brand-ink:\s*var\(--color-blue\)/i);
	assert.match(tokens, /:root\[data-theme="dark"\]\s*\{[^}]*--color-brand:\s*#8fcaff/i);
	assert.doesNotMatch(tokens, /--color-(?:sakura|sakura-wash|kinako|sky):/i);

	const appHtml = await readFile(new URL("../website/src/app.html", import.meta.url), "utf8");
	assert.match(appHtml, /<meta name="theme-color" content="#f4f7ff">/i);

	const blueConsumers = [
		"../website/src/routes/+error.svelte",
		"../website/src/routes/+page.svelte",
		"../website/src/lib/components/ArticleNavigation.svelte",
		"../website/src/lib/components/SiteHeader.svelte",
		"../website/src/lib/components/DocsHeader.svelte",
		"../website/src/lib/components/DocsSidebar.svelte",
		"../website/src/lib/components/SearchDialog.svelte",
		"../website/src/lib/components/SiteFooter.svelte",
	];
	for (const consumer of blueConsumers) {
		const source = await readFile(new URL(consumer, import.meta.url), "utf8");
		assert.match(source, /color:\s*var\(--color-blue-foreground\)/, consumer);
	}

	const home = await readFile(new URL("../website/src/routes/+page.svelte", import.meta.url), "utf8");
	assert.match(home, /\.get-started-inner nav a:hover\s*\{[^}]*color:\s*var\(--color-ink\)/);
	assert.match(home, /\.get-started-inner nav a:hover \.tool-icon\s*\{[^}]*color:\s*var\(--color-ink\)/);

	const goldConsumers = [
		["../website/src/routes/+page.svelte", /\.hero-cta\s*\{[^}]*color:\s*var\(--color-ink\)/],
		["../website/src/lib/components/ThemeToggle.svelte", /\.theme-toggle\s*\{[^}]*color:\s*var\(--color-ink\)/],
		["../website/src/routes/docs/+page.svelte", /\.article-content :global\(\.code-copy\)\s*\{[^}]*color:\s*var\(--color-ink\)/],
	] as const;
	for (const [consumer, foreground] of goldConsumers) {
		const source = await readFile(new URL(consumer, import.meta.url), "utf8");
		assert.match(source, foreground, consumer);
	}
});

test("docs registry discovers public articles and generates safe navigation", async () => {
	const { getDocuments, getDocumentBySlug, getNavigation } = await import("../website/src/lib/docs/registry.js");
	const documents = getDocuments();
	assert.ok(documents.length >= 12);
	assert.equal(getDocumentBySlug("introduction")?.title, "Introduction");
	assert.equal(getDocumentBySlug("languages/luml")?.category, "Languages");
	assert.deepEqual(getNavigation().map((category: { title: string }) => category.title), [
		"Start here",
		"Author UI",
		"Project & Studio",
		"Reference",
	]);
	assert.ok(getNavigation().some((category: { title: string; articles: Array<{ slug: string }> }) =>
		category.title === "Author UI"
		&& category.articles.some((article) => article.slug === "templates")
		&& category.articles.some((article) => article.slug === "surface-ui")
	));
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
	assert.equal(navigation[0]?.title, "Start here");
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
	assert.equal(result?.slug, "project-structure");
	assert.equal(result?.url, "/docs/project-structure");
});

test("docs search returns matching sections, snippets, and heading URLs", async () => {
	const { createDocsSearchIndex } = await import("../website/src/lib/docs/search-index.js");
	const { getDocuments } = await import("../website/src/lib/docs/registry.js");
	const index = createDocsSearchIndex(getDocuments());
	const [result] = index.search("margin");
	assert.equal(result?.heading, "margin");
	assert.ok(result?.excerpt);
	assert.ok(result?.url.endsWith("/docs/reference/luss-properties#margin"));
	assert.equal(index.search("marg")[0]?.heading, "margin");
	assert.equal(index.search("margni").length, 0);

	const [intro] = index.search("file-driven UI framework for Roblox");
	assert.equal(intro?.slug, "introduction");
	assert.equal(intro?.url, "/docs/introduction#introduction");
});

test("docs search indexes code and requires all query terms in one section", async () => {
	const { createDocsSearchIndex } = await import("../website/src/lib/docs/search-index.js");
	const { getDocuments } = await import("../website/src/lib/docs/registry.js");
	const index = createDocsSearchIndex(getDocuments());
	const codeResult = index.search("00000040").find((result) => result.heading === "box-shadow");
	assert.ok(codeResult?.excerpt.includes("00000040"));
	const splitTermsIndex = createDocsSearchIndex([{
		slug: "split-terms",
		title: "Split terms",
		description: "Terms occur in separate sections.",
		headings: [],
		searchSections: [
			{ heading: "Margins", id: "margins", text: "margin only" },
			{ heading: "Width", id: "width", text: "width only" },
		],
		url: "/docs/split-terms",
	}]);
	assert.equal(splitTermsIndex.search("margin width").length, 0);
});

test("docs search keeps article metadata as a single result", async () => {
	const { createDocsSearchIndex } = await import("../website/src/lib/docs/search-index.js");
	const index = createDocsSearchIndex([{
		slug: "metadata-only",
		title: "Unique Page Title",
		description: "Searchable metadata phrase",
		headings: [],
		searchSections: [{ heading: "Overview", id: "overview", text: "Body without metadata." }],
		searchText: "",
		url: "/docs/metadata-only",
	}]);
	const results = index.search("searchable metadata phrase");
	assert.equal(results.length, 1);
	assert.equal(results[0]?.url, "/docs/metadata-only");
	assert.equal(results[0]?.heading, "Unique Page Title");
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

test("primary navigation exposes useful guides, project start, and repository links", async () => {
	const header = await readFile(new URL("../website/src/lib/components/SiteHeader.svelte", import.meta.url), "utf8");
	assert.doesNotMatch(header, /File formats/);
	assert.match(header, />Setup</);
	assert.match(header, /<details\b[^>]*class="nav-guides">/);
	assert.match(header, /<summary>[\s\S]*Guides/);
	assert.match(header, /href="\/docs\/quick-start"/);
	assert.match(header, /Quick Start/);
	assert.match(header, /href="\/docs\/installation"/);
	assert.match(header, /Installation/);
	assert.match(header, /href="\/docs\/reference\/roblox-ui"/);
	assert.match(header, /UI Reference/);
	assert.match(header, /href="\/docs"/);
	assert.match(header, /All docs/);
	assert.match(header, /href="https:\/\/github\.com\/cosmic-fi\/Mochi-Framework"/);
	assert.match(header, /Start a project/);
	assert.match(header, /aria-controls="primary-nav-links"/);
	assert.match(header, /\.nav-links\s*\{[^}]*margin-left:\s*auto/);
	assert.match(header, /\.nav-links\s*\{[^}]*border:\s*0/);
});

test("homepage and docs use compact section spacing", async () => {
	const home = await readFile(new URL("../website/src/routes/+page.svelte", import.meta.url), "utf8");
	const docs = await readFile(new URL("../website/src/routes/docs/+page.svelte", import.meta.url), "utf8");

	assert.match(home, /\.file-roles\s*\{\s*padding:\s*clamp\(2\.5rem,\s*4vw,\s*4rem\)\s+0;/);
	assert.match(home, /\.workflow\s*\{\s*padding:\s*clamp\(2\.5rem,\s*4vw,\s*4rem\)\s+0;/);
	assert.match(docs, /article\s*\{\s*max-width:\s*48rem;\s*margin:\s*1\.25rem auto 2rem;\s*padding:\s*2rem 1\.25rem 3rem;/);
	assert.match(docs, /\.article-header\s*\{\s*margin-bottom:\s*1\.5rem;/);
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

	const studioPlugin = await readFile(new URL("../website/src/content/docs/studio-plugin.md", import.meta.url), "utf8");
	assert.match(studioPlugin, /https:\/\/create\.roblox\.com\/store\/asset\/78442838543392\/Mochi-Sync/);
	assert.doesNotMatch(studioPlugin, /public plugin download is planned/i);
});

test("dismissible layer ignores inside pointers and dismisses on outside pointers or Escape", async () => {
	const { installDismissibleLayer } = await import("../website/src/lib/navigation/dismissible-layer.js");
	class RecordingEventTarget extends EventTarget {
		listeners = new Map<string, EventListener>();

		override addEventListener(type: string, listener: EventListenerOrEventListenerObject | null) {
			if (typeof listener === "function") this.listeners.set(type, listener);
		}

		override removeEventListener(type: string, listener: EventListenerOrEventListenerObject | null) {
			if (typeof listener === "function" && this.listeners.get(type) === listener) this.listeners.delete(type);
		}

		emit(type: string, target: EventTarget | null, key?: string) {
			const event = new Event(type);
			Object.defineProperty(event, "target", { value: target });
			if (key) Object.defineProperty(event, "key", { value: key });
			this.listeners.get(type)?.call(this, event);
		}
	}

	const eventTarget = new RecordingEventTarget();
	const inside = new EventTarget();
	const outside = new EventTarget();
	let dismissals = 0;
	const removeListeners = installDismissibleLayer((target) => target === inside, () => dismissals += 1, eventTarget);

	eventTarget.emit("pointerdown", inside);
	assert.equal(dismissals, 0);
	eventTarget.emit("pointerdown", outside);
	assert.equal(dismissals, 1);
	eventTarget.emit("keydown", null, "Escape");
	assert.equal(dismissals, 2);

	removeListeners();
	assert.equal(eventTarget.listeners.size, 0);
});

test("primary navigation and docs drawer use the dismissible-layer behavior", async () => {
	const header = await readFile(new URL("../website/src/lib/components/SiteHeader.svelte", import.meta.url), "utf8");
	const sidebar = await readFile(new URL("../website/src/lib/components/DocsSidebar.svelte", import.meta.url), "utf8");

	assert.match(header, /installDismissibleLayer/);
	assert.match(sidebar, /installDismissibleLayer/);
	assert.match(header, /aria-expanded=\{menuOpen\}/);
	assert.match(header, /aria-controls="primary-nav-links"/);
	assert.match(header, /onclick=\{\(\) => menuOpen = false\}/);
	assert.match(header, /@media \(max-width: 760px\) \{[\s\S]*?\.nav-links \{[^}]*position: absolute;[^}]*left: 0;[^}]*right: 0;/);
});

test("downloads page links to verified install, source, plugin, and VS Code destinations", async () => {
	const route = await readFile(new URL("../website/src/routes/downloads/+page.svelte", import.meta.url), "utf8");
	const header = await readFile(new URL("../website/src/lib/components/SiteHeader.svelte", import.meta.url), "utf8");
	const footer = await readFile(new URL("../website/src/lib/components/SiteFooter.svelte", import.meta.url), "utf8");

	assert.match(route, /https:\/\/www\.npmjs\.com\/package\/mochi-roblox-ui/);
	assert.match(route, /https:\/\/github\.com\/cosmic-fi\/Mochi-Framework/);
	assert.match(route, /https:\/\/github\.com\/cosmic-fi\/Mochi-Framework\/releases/);
	assert.match(route, /href="\/docs\/studio-plugin"/);
	assert.match(route, /https:\/\/create\.roblox\.com\/store\/asset\/78442838543392\/Mochi-Sync/);
	assert.match(route, /https:\/\/marketplace\.visualstudio\.com\/items\?itemName=Cosmicfi\.mochi-lang-tool/);
	assert.match(route, /npm install --global mochi-roblox-ui/);
	assert.match(header, /href="\/downloads"/);
	assert.match(footer, /href="\/downloads"/);
});

test("wide layouts are narrower and scrollbars use a dark neutral thumb", async () => {
	const tokens = await readFile(new URL("../website/src/lib/styles/tokens.css", import.meta.url), "utf8");
	const global = await readFile(new URL("../website/src/lib/styles/global.css", import.meta.url), "utf8");
	const docs = await readFile(new URL("../website/src/routes/docs/+page.svelte", import.meta.url), "utf8");

	assert.match(tokens, /--content-width:\s*72rem;/);
	assert.match(docs, /width:\s*min\(100% - 2rem,\s*82rem\);/);
	assert.match(global, /scrollbar-color:\s*var\(--color-ink\)\s+var\(--color-surface-soft\)/);
	assert.match(global, /::-webkit-scrollbar-thumb\s*\{[^}]*background:\s*var\(--color-ink\)/);
	assert.match(global, /::-webkit-scrollbar-thumb:hover\s*\{\s*background:\s*var\(--color-green\)/);
	assert.match(global, /::-webkit-scrollbar-thumb:active\s*\{\s*background:\s*var\(--color-gold\)/);
});

test("website uses a mesh background and a flat docs navigation rail", async () => {
	const global = await readFile(new URL("../website/src/lib/styles/global.css", import.meta.url), "utf8");
	const sidebar = await readFile(new URL("../website/src/lib/components/DocsSidebar.svelte", import.meta.url), "utf8");

	assert.match(global, /background-image:\s*radial-gradient\(/);
	assert.doesNotMatch(global, /radial-gradient\(circle,\s*var\(--color-dot\)\s+1\.5px/);
	assert.match(sidebar, /background:\s*linear-gradient/);
	assert.doesNotMatch(sidebar, /border-radius:\s*0 var\(--radius-lg\)/);
	assert.match(sidebar, /aria-current=\{article\.slug === activeSlug \? "page" : undefined\}/);
});

test("docs page and heading indicators track route, scroll, and hash changes", async () => {
	const toc = await readFile(new URL("../website/src/lib/components/TableOfContents.svelte", import.meta.url), "utf8");
	const sidebar = await readFile(new URL("../website/src/lib/components/DocsSidebar.svelte", import.meta.url), "utf8");

	assert.match(toc, /hashchange/);
	assert.match(toc, /scroll/);
	assert.match(toc, /aria-current=\{activeId === heading\.id \? "location" : undefined\}/);
	assert.match(toc, /\$effect\(/);
	assert.match(sidebar, /aria-current=\{article\.slug === activeSlug \? "page" : undefined\}/);
	assert.match(sidebar, /\.active\s*\{[^}]*border-left:/);
});

test("docs routes include the site footer and brand navigation resets home scroll", async () => {
	const docs = await readFile(new URL("../website/src/routes/docs/+page.svelte", import.meta.url), "utf8");
	const brand = await readFile(new URL("../website/src/lib/components/Brand.svelte", import.meta.url), "utf8");

	assert.match(docs, /import SiteFooter from "#lib\/components\/SiteFooter\.svelte"/);
	assert.match(docs, /<SiteFooter \/>/);
	assert.match(brand, /import \{ goto \} from "\$app\/navigation"/);
	assert.match(brand, /goto\("\/"\)/);
	assert.match(brand, /window\.scrollTo\(\{ top: 0, left: 0, behavior: "auto" \}\)/);
});

test("docs refresh adds focused guides and flattens the documentation shell", async () => {
	const { getDocumentBySlug } = await import("../website/src/lib/docs/registry.js");
	const templates = getDocumentBySlug("templates");
	const surfaceUi = getDocumentBySlug("surface-ui");
	assert.match(templates?.html ?? "", /ui\.templates/);
	assert.match(surfaceUi?.html ?? "", /SurfaceGui/);
	assert.match(surfaceUi?.html ?? "", /(?:<surface>|&lt;surface&gt;|&#x3C;surface)/);

	const sidebar = await readFile(new URL("../website/src/lib/components/DocsSidebar.svelte", import.meta.url), "utf8");
	const docs = await readFile(new URL("../website/src/routes/docs/+page.svelte", import.meta.url), "utf8");
	const docsHeader = await readFile(new URL("../website/src/lib/components/DocsHeader.svelte", import.meta.url), "utf8");
	assert.doesNotMatch(sidebar, /border:\s*3px solid/);
	assert.doesNotMatch(sidebar, /border-radius:\s*0 var\(--radius-lg\)/);
	assert.doesNotMatch(sidebar, /box-shadow:\s*var\(--shadow-floating\)/);
	assert.doesNotMatch(docs, /article\s*\{[\s\S]*?border:\s*3px solid/);
	assert.doesNotMatch(docs, /border-radius:\s*var\(--radius-xl\)/);
	assert.doesNotMatch(docs, /box-shadow:\s*var\(--shadow-card\)/);
	assert.match(docsHeader, /\.search-button kbd\s*\{[^}]*color:\s*var\(--color-ink\)/);
});
