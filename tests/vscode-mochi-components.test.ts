/**
 * @author Cosmic-fi
 * @file tests/vscode-mochi-components.test.ts
 * @module Mochi tests Vscode Mochi Components Test
 * @description Tests for Vscode Mochi Components behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { createRequire } from "node:module";
import test from "node:test";

const require = createRequire(import.meta.url);
const { getImportedComponents } = require("../editors/vscode-mochi/component-support.cjs");

test("discovers distinct imported component names and paths", () => {
	const source = `<ui>
		<import from='./Card.luml' name='Card' />
		<import name="Card" from="./Duplicate.luml" />
		<import name="Panel" from="./Panel.luml" />
	</ui>`;
	assert.deepEqual(getImportedComponents(source), [
		{ name: "Card", from: "./Card.luml" },
		{ name: "Panel", from: "./Panel.luml" },
	]);
});

test("ignores commented and incomplete imports", () => {
	const source = `<!-- <import name="Hidden" from="./Hidden.luml" /> -->
	<ui>
		<import name="lowercase" from="./lowercase.luml" />
		<import name="MissingPath" />
		<import from="./MissingName.luml" />
	</ui>`;
	assert.deepEqual(getImportedComponents(source), []);
});
