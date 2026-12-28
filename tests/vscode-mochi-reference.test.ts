import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";
import { getDocumentBySlug } from "../website/src/lib/docs/registry.js";

test("VS Code Mochi reference covers every public tag and rich hover data", async () => {
	const source = await readFile(new URL("../editors/vscode-mochi/reference.json", import.meta.url), "utf8");
	const reference = JSON.parse(source);
	for (const tag of ["ui", "frame", "scroll", "text", "button", "input", "image", "canvas", "viewport", "video", "billboard", "surface", "grid", "table", "pages", "corner", "stroke", "gradient", "padding", "aspect-ratio", "size-constraint", "text-size-constraint", "flex-item", "property", "component", "import", "slot"]) {
		assert.ok(reference.elements[tag]?.documentation, `missing rich docs for ${tag}`);
		assert.ok(reference.elements[tag]?.attributes, `missing attributes for ${tag}`);
	}
});

test("VS Code Mochi reference covers LUSS properties and values", async () => {
	const source = await readFile(new URL("../editors/vscode-mochi/reference.json", import.meta.url), "utf8");
	const reference = JSON.parse(source);
	for (const property of ["width", "height", "display", "place-content", "margin", "padding", "border", "box-shadow", "background", "color", "font-family"]) {
		assert.ok(reference.lussProperties[property]?.documentation, `missing rich docs for ${property}`);
		assert.ok(reference.lussProperties[property]?.values?.length, `missing values for ${property}`);
	}
});

test("VS Code Mochi reference and grammar cover recent LUSS features", async () => {
	const source = await readFile(new URL("../editors/vscode-mochi/reference.json", import.meta.url), "utf8");
	const reference = JSON.parse(source);
	const properties = ["overflow", "background-image", "background-size", "background-slice"];
	for (const property of properties) {
		const entry = reference.lussProperties[property];
		assert.ok(entry?.documentation, `missing docs for ${property}`);
		assert.ok(entry?.values?.length, `missing values for ${property}`);
		assert.ok(entry?.context, `missing context for ${property}`);
		assert.ok(entry?.example, `missing example for ${property}`);
	}
	assert.deepEqual(reference.lussProperties.overflow.values, ["hidden", "visible"]);
	assert.match(reference.lussProperties["background-image"].documentation, /Roblox asset/i);
	assert.deepEqual(reference.lussProperties["background-size"].values, ["cover", "contain", "stretch"]);

	const lussGrammar = await readFile(new URL("../editors/vscode-mochi/syntaxes/luss.tmLanguage.json", import.meta.url), "utf8");
	for (const property of properties) {
		assert.ok(lussGrammar.includes(property), `missing syntax highlighting for ${property}`);
	}

	const lumlGrammar = await readFile(new URL("../editors/vscode-mochi/syntaxes/luml.tmLanguage.json", import.meta.url), "utf8");
	assert.ok(!reference.elements["image-button"], "image-button must remain unsupported");
	assert.doesNotMatch(lumlGrammar, /\bimage-button\b/, "image-button must remain unsupported in syntax highlighting");
});

test("VS Code Mochi reference and grammar cover component syntax", async () => {
	const source = await readFile(new URL("../editors/vscode-mochi/reference.json", import.meta.url), "utf8");
	const reference = JSON.parse(source);
	for (const tag of ["component", "import", "slot"]) {
		assert.ok(reference.elements[tag]?.documentation, `missing docs for ${tag}`);
		assert.ok(reference.elements[tag]?.attributes, `missing attributes for ${tag}`);
		assert.ok(reference.elements[tag]?.example, `missing example for ${tag}`);
	}
	assert.ok(reference.elements.component.documentation.includes("exactly one root"));
	assert.ok(reference.attributes.props?.documentation);
	assert.ok(reference.attributes.from?.documentation);

	const grammar = await readFile(new URL("../editors/vscode-mochi/syntaxes/luml.tmLanguage.json", import.meta.url), "utf8");
	for (const token of ["component", "import", "slot", "props", "from", "A-Z"]) {
		assert.ok(grammar.includes(token), `missing component syntax token ${token}`);
	}
});

test("VS Code Mochi reference and grammar cover keyframe animations", async () => {
	const source = await readFile(new URL("../editors/vscode-mochi/reference.json", import.meta.url), "utf8");
	const reference = JSON.parse(source);
	assert.ok(reference.lussAtRules.keyframes.documentation);
	assert.ok(reference.lussProperties.animation.documentation);
	assert.ok(reference.lussProperties.transition.documentation);
	for (const property of ["scale", "rotate", "opacity", "border-width", "border-color", "font-family"]) {
		assert.ok(reference.animationProperties[property]?.documentation, `missing animation docs for ${property}`);
		assert.ok(reference.animationProperties[property]?.values?.length, `missing animation values for ${property}`);
	}

	const grammar = await readFile(new URL("../editors/vscode-mochi/syntaxes/luss.tmLanguage.json", import.meta.url), "utf8");
	for (const token of ["@keyframes", "from", "to", "scale", "rotate", "infinite", "alternate", "ms"]) {
		assert.ok(grammar.includes(token), `missing animation syntax token ${token}`);
	}
	assert.ok(!reference.lussProperties.scale, "keyframe-only properties must not be suggested as regular LUSS properties");
});

test("maps every hover reference to an existing docs page and heading", async () => {
	const source = await readFile(new URL("../editors/vscode-mochi/reference.json", import.meta.url), "utf8");
	const reference = JSON.parse(source);
	const entries = [
		...Object.entries(reference.elements),
		...Object.entries(reference.attributes),
		...Object.entries(reference.lussProperties),
		...Object.entries(reference.lussAtRules),
		...Object.entries(reference.animationProperties),
	];
	entries.push(["animationOptions", reference.animationOptions]);

	for (const [name, entry] of entries) {
		assert.ok(entry.docs?.route, `${name} is missing a website docs route`);
		assert.ok(entry.docs?.source, `${name} is missing a GitHub Markdown source path`);
		const route = entry.docs.route.match(/^\/docs\/([-a-z0-9/]+)#([-a-z0-9-]+)$/);
		assert.ok(route, `${name} has a malformed route: ${entry.docs.route}`);
		const [, slug, anchor] = route;
		const document = getDocumentBySlug(slug);
		assert.ok(document, `${name} points to a missing docs page: ${slug}`);
		assert.ok(document.headings.some((heading) => heading.id === anchor), `${name} points to a missing heading: ${entry.docs.route}`);

		const [sourceFile, sourceAnchor] = entry.docs.source.split("#");
		assert.ok(sourceFile && !sourceFile.startsWith("/") && !sourceFile.split("/").includes(".."), `${name} source must stay under website/src/content/docs`);
		assert.equal(sourceAnchor, anchor, `${name} source and website routes should share an anchor`);
		assert.equal(sourceFile.replace(/\.md$/, ""), slug, `${name} source and website routes should resolve to the same article`);
		await readFile(new URL(`../website/src/content/docs/${sourceFile}`, import.meta.url), "utf8");
	}

	assert.equal(reference.animationOptions.docs.route, "/docs/reference/luss-properties#animation-options");
});

test("documents every attribute exposed by supported elements", async () => {
	const source = await readFile(new URL("../editors/vscode-mochi/reference.json", import.meta.url), "utf8");
	const reference = JSON.parse(source);
	for (const [element, details] of Object.entries(reference.elements)) {
		for (const attribute of details.attributes ?? []) {
			assert.ok(reference.attributes[attribute], `<${element}> exposes undocumented attribute "${attribute}"`);
			assert.ok(reference.attributes[attribute].docs, `attribute "${attribute}" is missing its docs mapping`);
		}
	}
});
