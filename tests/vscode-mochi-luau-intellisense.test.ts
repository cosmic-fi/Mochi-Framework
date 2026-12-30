/**
 * @author Cosmic-fi
 * @file tests/vscode-mochi-luau-intellisense.test.ts
 * @module Mochi tests Vscode Mochi Luau Intellisense Test
 * @description Tests for Vscode Mochi Luau Intellisense behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { createRequire } from "node:module";
import test from "node:test";

const require = createRequire(import.meta.url);
const {
	getMochiMemberContext,
	getMochiModuleNameForMemberAccess,
} = require("../editors/vscode-mochi/ui-intellisense.cjs");

const catalog = {
	schemaVersion: 1,
	modules: [
		{
			name: "Hud",
			sourceFile: "src/UI/hud.luml",
			fields: [
				{ name: "screen", type: "ScreenGui" },
				{ name: "coins", type: "TextLabel" },
			],
			templates: ["ItemCard"],
		},
		{
			name: "Shop",
			sourceFile: "src/UI/shop.luml",
			fields: [
				{ name: "screen", type: "ScreenGui" },
				{ name: "coins", type: "TextButton" },
			],
			templates: [],
		},
	],
};

test("resolves the mounted handle and field type from a literal module name", () => {
	const source = 'local hud = mount("Hud")\nhud.coins';
	const result = getMochiMemberContext(source, source.length, catalog);

	assert.equal(result.variable, "hud");
	assert.equal(result.module.name, "Hud");
	assert.equal(result.section, "fields");
	assert.equal(result.member.name, "coins");
	assert.equal(result.member.type, "TextLabel");
});

test("identifies local literal mounts before loading a UI type catalog", () => {
	const source = 'local hud = mount("Hud")\nhud.coins';
	const unrelated = "local widgets = {}\nwidgets.";
	const dynamic = "local hud = mount(moduleName)\nhud.";

	assert.equal(getMochiModuleNameForMemberAccess(source, source.length), "Hud");
	assert.equal(getMochiModuleNameForMemberAccess(unrelated, unrelated.length), undefined);
	assert.equal(getMochiModuleNameForMemberAccess(dynamic, dynamic.length), undefined);
});

test("completion contexts distinguish handle fields from named templates", () => {
	const source = "local hud = mount('Hud')\nhud.\nhud.templates.";
	const fieldContext = getMochiMemberContext(source, source.indexOf("hud.") + 4, catalog);
	const templateContext = getMochiMemberContext(source, source.length, catalog);

	assert.equal(fieldContext.section, "fields");
	assert.equal(fieldContext.member, undefined);
	assert.equal(templateContext.section, "templates");
	assert.equal(templateContext.member, undefined);
});

test("repeated field names resolve against the selected UI module", () => {
	const source = 'local shop = mount("Shop")\nshop.coins';
	const result = getMochiMemberContext(source, source.length, catalog);

	assert.equal(result.module.name, "Shop");
	assert.equal(result.member.type, "TextButton");
});

test("does not infer dynamic modules, unrelated tables, or shadowed handles", () => {
	const dynamic = "local hud = mount(moduleName)\nhud.";
	const unrelated = "local hud = {}\nhud.";
	const shadowed = 'local hud = mount("Hud")\nlocal hud = {}\nhud.';

	assert.equal(getMochiMemberContext(dynamic, dynamic.length, catalog), undefined);
	assert.equal(getMochiMemberContext(unrelated, unrelated.length, catalog), undefined);
	assert.equal(getMochiMemberContext(shadowed, shadowed.length, catalog), undefined);
});

test("does not return an unknown member as a UI handle field", () => {
	const source = 'local hud = mount("Hud")\nhud.unknown';

	assert.equal(getMochiMemberContext(source, source.length, catalog), undefined);
});

test("does not infer a mount declaration that appears only in a comment", () => {
	const source = '-- local hud = mount("Hud")\nhud.';

	assert.equal(getMochiMemberContext(source, source.length, catalog), undefined);
});

test("does not infer non-local mount assignments", () => {
	const source = 'hud = mount("Hud")\nhud.';

	assert.equal(getMochiMemberContext(source, source.length, catalog), undefined);
});
