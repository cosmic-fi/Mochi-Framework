import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

test("VS Code Mochi reference covers every public tag and rich hover data", async () => {
	const source = await readFile(new URL("../editors/vscode-mochi/reference.json", import.meta.url), "utf8");
	const reference = JSON.parse(source);
	for (const tag of ["ui", "frame", "scroll", "text", "button", "input", "image", "image-button", "canvas", "viewport", "video", "billboard", "surface", "grid", "table", "pages", "corner", "stroke", "gradient", "padding", "aspect-ratio", "size-constraint", "text-size-constraint", "flex-item", "property"]) {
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
