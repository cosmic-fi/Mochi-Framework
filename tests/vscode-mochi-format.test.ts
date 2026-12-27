import assert from "node:assert/strict";
import { createRequire } from "node:module";
import test from "node:test";

const require = createRequire(import.meta.url);
const { formatLuml, formatLuss } = require("../editors/vscode-mochi/formatters.cjs");

test("formats nested LUML elements using configured spaces", () => {
	const source = '<ui name="Shop"><frame id="card"><text>Hi</text><image src="rbxassetid://1"/></frame></ui>';
	assert.equal(
		formatLuml(source, { tabSize: 2, insertSpaces: true }),
		'<ui name="Shop">\n  <frame id="card">\n    <text>Hi</text>\n    <image src="rbxassetid://1"/>\n  </frame>\n</ui>',
	);
});

test("preserves LUML comments and mixed inline text", () => {
	const source = "<ui><!-- before --><text>Hello <frame id=\"nested\" /> world</text></ui>";
	assert.equal(
		formatLuml(source, { tabSize: 4, insertSpaces: false }),
		"<ui>\n\t<!-- before -->\n\t<text>Hello <frame id=\"nested\" /> world</text>\n</ui>",
	);
});

test("formats LUSS selector blocks and declarations without changing values", () => {
	const source = '.card, .card:hover{ /*keep*/ width:100px;background-image:url("rbxassetid://123;45");}';
	assert.equal(
		formatLuss(source, { tabSize: 2, insertSpaces: true }),
		'.card, .card:hover {\n  /*keep*/ width: 100px;\n  background-image: url("rbxassetid://123;45");\n}',
	);
});

test("formats LUSS indentation with tabs", () => {
	assert.equal(
		formatLuss(".card{width:100px;}", { tabSize: 4, insertSpaces: false }),
		".card {\n\twidth: 100px;\n}",
	);
});

test("preserves CRLF and formats idempotently", () => {
	const source = ".card{width:100px;}\r\n";
	const expected = ".card {\r\n  width: 100px;\r\n}\r\n";
	const formatted = formatLuss(source, { tabSize: 2, insertSpaces: true });
	assert.equal(formatted, expected);
	assert.equal(formatLuss(formatted, { tabSize: 2, insertSpaces: true }), expected);
});

test("formats incomplete source without throwing or losing content", () => {
	const luml = "<ui><frame>unfinished";
	const luss = ".card{width:100px";
	assert.doesNotThrow(() => formatLuml(luml, { tabSize: 2, insertSpaces: true }));
	assert.doesNotThrow(() => formatLuss(luss, { tabSize: 2, insertSpaces: true }));
	assert.ok(formatLuml(luml, { tabSize: 2, insertSpaces: true }).includes("unfinished"));
	assert.ok(formatLuss(luss, { tabSize: 2, insertSpaces: true }).includes("100px"));
});
