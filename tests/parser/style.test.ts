/**
 * @author Cosmic-fi
 * @file tests/parser/style.test.ts
 * @module Mochi tests Style Test
 * @description Tests for Style behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import test from "node:test";

import { parseStyles } from "../../src/parser/style.ts";

test("parses root variables and ordered style rules with source positions", () => {
	const result = parseStyles(
		":root {\n  --accent: #3b82f6;\n}\n.panel { width: 50%; }\n",
		"theme.luss",
	);

	assert.deepEqual(result.diagnostics, []);
	assert.equal(result.styleSheet?.variables["--accent"].value, "#3b82f6");
	assert.equal(result.styleSheet?.variables["--accent"].file, "theme.luss");
	assert.equal(result.styleSheet?.rules[0].selector, ".panel");
	assert.deepEqual(result.styleSheet?.rules[0].declarations[0].position, { line: 4, column: 10 });
});

test("reports an unclosed style rule at its selector", () => {
	const result = parseStyles(".panel {\n  width: 50%;\n", "shop.luss");

	assert.equal(result.styleSheet, null);
	assert.equal(result.diagnostics.length, 1);
	assert.equal(result.diagnostics[0].file, "shop.luss");
	assert.deepEqual(result.diagnostics[0].position, { line: 1, column: 1 });
	assert.match(result.diagnostics[0].message, /Missing closing }/);
	assert.match(result.diagnostics[0].suggestedFix, /Add }/);
});

test("rejects a declaration missing its colon without hanging", () => {
	const result = parseStyles(".panel { width 50%; }", "shop.luss");

	assert.equal(result.styleSheet, null);
	assert.equal(result.diagnostics.length, 1);
	assert.match(result.diagnostics[0].message, /missing a colon/);
	assert.deepEqual(result.diagnostics[0].position, { line: 1, column: 10 });
});

test("parses --mochi declarations separately from root design tokens", () => {
	const result = parseStyles(".panel { --mochi-safe-area: enabled; }", "shop.luss");

	assert.deepEqual(result.diagnostics, []);
	assert.equal(result.styleSheet?.rules[0].declarations[0].property, "--mochi-safe-area");
});

test("reserves --mochi names from root design tokens", () => {
	const result = parseStyles(":root { --mochi-safe-area: enabled; }", "theme.luss");

	assert.equal(result.styleSheet, null);
	assert.equal(result.diagnostics.length, 1);
	assert.match(result.diagnostics[0].message, /reserved.*extension/i);
	assert.match(result.diagnostics[0].suggestedFix, /design token/i);
	assert.deepEqual(result.diagnostics[0].position, { line: 1, column: 9 });
});

test("accepts place-content, place-items, and place-self centering aliases", () => {
	const result = parseStyles(".panel { place-content: center; place-items: center; }\n.item { place-self: center; }", "test.luss");

	assert.equal(result.diagnostics.length, 0);
	assert.equal(result.styleSheet?.rules[0]?.declarations.some((item) => item.property === "place-content"), true);
});
