/**
 * @author Cosmic-fi
 * @file tests/vscode-mochi-format.test.ts
 * @module Mochi tests Vscode Mochi Format Test
 * @description Tests for Vscode Mochi Format behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { readFileSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { dirname, join } from "node:path";
import test from "node:test";

const require = createRequire(import.meta.url);
const { formatLuml, formatLuss } = require("../editors/vscode-mochi/formatters.cjs");
const extensionDirectory = join(dirname(fileURLToPath(import.meta.url)), "../editors/vscode-mochi");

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

test("configures language-specific comment commands and highlighting", () => {
	const extension = JSON.parse(readFileSync(join(extensionDirectory, "package.json"), "utf8"));
	const languages = extension.contributes.languages;
	const luml = languages.find((language) => language.id === "luml");
	const luss = languages.find((language) => language.id === "luss");
	const lumlConfiguration = JSON.parse(readFileSync(join(extensionDirectory, luml.configuration), "utf8"));
	const lussConfiguration = JSON.parse(readFileSync(join(extensionDirectory, luss.configuration), "utf8"));
	const lumlGrammar = JSON.parse(readFileSync(join(extensionDirectory, "syntaxes/luml.tmLanguage.json"), "utf8"));
	const lussGrammar = JSON.parse(readFileSync(join(extensionDirectory, "syntaxes/luss.tmLanguage.json"), "utf8"));

	assert.deepEqual(lumlConfiguration.comments.blockComment, ["<!--", "-->"]);
	assert.deepEqual(lussConfiguration.comments.blockComment, ["/*", "*/"]);
	assert.ok(lumlGrammar.patterns.some((pattern) =>
		pattern.name === "comment.block.luml" && pattern.begin === "<!--" && pattern.end === "-->",
	));
	assert.ok(lussGrammar.patterns.some((pattern) => pattern.name === "comment.block.luss"));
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
