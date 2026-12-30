/**
 * @author Cosmic-fi
 * @file tests/parser/markup.test.ts
 * @module Mochi tests Markup Test
 * @description Tests for Markup behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import test from "node:test";

import { parseMarkup } from "../../src/parser/markup.ts";

test("parses a nested ui, frame, and text tree", () => {
	const source = '<ui name="Shop"><frame><text id="title">Shop</text></frame></ui>';
	const result = parseMarkup(source, "shop.luml");

	assert.equal(result.diagnostics.length, 0);
	assert.equal(result.document?.root.tag, "ui");
	assert.deepEqual(result.document?.root.position, { line: 1, column: 1 });
	assert.equal(result.document?.root.attributes.name, "Shop");

	const frame = result.document?.root.children[0];
	assert.equal(frame?.tag, "frame");

	const text = frame?.children[0];
	assert.equal(text?.tag, "text");
	assert.equal(text?.attributes.id, "title");
	assert.equal(text?.text, "Shop");
});

test("ignores HTML comments around and inside the UI root", () => {
	const source = [
		"<!-- before -->",
		'<ui name="Shop"><!-- inside --><text>Hi<!-- between -->!</text></ui>',
		"<!-- after -->",
	].join("\n");
	const result = parseMarkup(source, "shop.luml");

	assert.deepEqual(result.diagnostics, []);
	assert.equal(result.document?.root.children.length, 1);
	assert.equal(result.document?.root.children[0]?.text, "Hi!");
});

test("reports unterminated HTML comments with a suggested close", () => {
	const result = parseMarkup('<ui name="Shop"><!-- unfinished</ui>', "shop.luml");

	assert.equal(result.document, null);
	assert.ok(result.diagnostics.some((diagnostic) =>
		diagnostic.message.includes("Unterminated LUML comment."),
	));
	assert.ok(result.diagnostics.some((diagnostic) =>
		diagnostic.suggestedFix.includes("-->"),
	));
});

test("rejects duplicate ids", () => {
	const source = '<ui name="Shop"><text id="title">A</text><text id="title">B</text></ui>';
	const result = parseMarkup(source, "shop.luml");
	const firstId = source.indexOf('id="title"');
	const duplicateId = source.indexOf('id="title"', firstId + 1);

	assert.equal(result.document, null);
	assert.equal(result.diagnostics.length, 1);
	assert.equal(result.diagnostics[0].file, "shop.luml");
	assert.equal(result.diagnostics[0].position.line, 1);
	assert.equal(result.diagnostics[0].position.column, duplicateId + 1);
	assert.match(result.diagnostics[0].message, /Duplicate id "title"/);
});

test("rejects an unknown tag", () => {
	const result = parseMarkup('<ui name="Shop"><div>Buy</div></ui>', "shop.luml");

	assert.equal(result.document, null);
	assert.match(result.diagnostics[0].message, /Unknown tag "div"\. Supported tags:/);
	assert.equal(result.diagnostics[0].position.column, 18);
	assert.match(result.diagnostics[0].suggestedFix, /Use one of/);
});

test("rejects a missing closing tag", () => {
	const result = parseMarkup('<ui name="Shop"><frame>', "shop.luml");

	assert.equal(result.document, null);
	assert.equal(result.diagnostics.length, 2);
	assert.ok(result.diagnostics.some((diagnostic) => diagnostic.message.includes('"</frame>"')));
	assert.ok(result.diagnostics.some((diagnostic) => diagnostic.message.includes('"</ui>"')));
	assert.equal(result.diagnostics[0].position.line, 1);
	assert.equal(result.diagnostics[0].position.column, 17);
});

test("rejects unsupported attributes", () => {
	const source = '<ui name="Shop" width="100%">';
	const result = parseMarkup(source, "shop.luml");

	assert.equal(result.document, null);
	assert.equal(result.diagnostics[0].position.column, 17);
	assert.match(result.diagnostics[0].message, /Unsupported attribute "width" on tag "ui"/);
	assert.match(result.diagnostics[0].suggestedFix, /Remove it or use "name"/);
});

test("parses curated behavior attributes", () => {
	const source = '<ui name="Shop" enabled="true" ignore-inset="false"><frame visible="false" active="true" rotation="12" /><text text-wrapped="true" rich-text="false">Shop</text></ui>';
	const result = parseMarkup(source, "shop.luml");

	assert.equal(result.diagnostics.length, 0);
	assert.equal(result.document?.root.attributes.enabled, "true");
	assert.equal(result.document?.root.children[0]?.attributes.visible, "false");
	assert.equal(result.document?.root.children[1]?.attributes["text-wrapped"], "true");
});

test("parses additional Roblox GUI element tags", () => {
	const source = '<ui name="RichGui"><canvas /><viewport /><video src="rbxassetid://456" looped="true" /></ui>';
	const result = parseMarkup(source, "rich.luml");

	assert.equal(result.diagnostics.length, 0);
	assert.equal(result.document?.root.children.map((child) => child.tag).join(","), "canvas,viewport,video");
});

test("parses world GUI tags with explicit adornee bindings", () => {
	const source = '<ui name="WorldGui"><billboard adornee="workspace.Head" /><surface adornee="workspace.ScreenPart" /></ui>';
	const result = parseMarkup(source, "world.luml");

	assert.equal(result.diagnostics.length, 0);
	assert.equal(result.document?.root.children.map((child) => child.tag).join(","), "billboard,surface");
});

test("rejects unexpected text outside text elements", () => {
	const result = parseMarkup('<ui name="Shop">Shop</ui>', "shop.luml");

	assert.equal(result.document, null);
	assert.equal(result.diagnostics[0].position.column, 17);
	assert.match(result.diagnostics[0].message, /Unexpected text outside a text element/);
	assert.match(result.diagnostics[0].suggestedFix, /Move the text inside/);
});

test("tracks CRLF positions and supports self-closing elements", () => {
	const source = '<ui name="Shop">\r\n  <frame id="card" />\r\n</ui>';
	const result = parseMarkup(source, "shop.luml");

	assert.equal(result.diagnostics.length, 0);
	assert.equal(result.document?.root.children[0].position.line, 2);
	assert.equal(result.document?.root.children[0].position.column, 3);
	assert.equal(result.document?.root.children[0].attributes.id, "card");
});

test("parses v1 tags, classes, links, templates, and placeholders", () => {
	const source = [
		'<ui name="Shop">',
		'  <link href="theme.luss" />',
		'  <scroll id="items" class="grid">',
		'    <template name="ItemCard">',
		'      <button class="card">',
		'        <image src="{icon}" />',
		'        <text>{title}</text>',
		"      </button>",
		"    </template>",
		"  </scroll>",
		"</ui>",
	].join("\n");
	const result = parseMarkup(source, "shop.luml");

	assert.deepEqual(result.diagnostics, []);
	const scroll = result.document?.root.children[1];
	assert.equal(scroll?.tag, "scroll");
	assert.equal(scroll?.attributes.class, "grid");
	const template = scroll?.children[0];
	assert.equal(template?.tag, "template");
	assert.equal(template?.attributes.name, "ItemCard");
	const button = template?.children[0];
	assert.equal(button?.tag, "button");
	assert.equal(button?.attributes.class, "card");
	assert.equal(button?.children[0].attributes.src, "{icon}");
	assert.equal(button?.children[1].text, "{title}");
});
