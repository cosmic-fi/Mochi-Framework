/**
 * @author Cosmic-fi
 * @file tests/vscode-mochi-animations.test.ts
 * @module Mochi tests Vscode Mochi Animations Test
 * @description Tests for Vscode Mochi Animations behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { readFile } from "node:fs/promises";
import test from "node:test";

const require = createRequire(import.meta.url);
const { getKeyframeNames, getPropertyInfo, isInsideKeyframes } = require("../editors/vscode-mochi/animation-support.cjs");

test("discovers keyframe names while ignoring comments", () => {
	const source = `/* @keyframes ignored { from {} } */
	@keyframes pulse { from { scale: 1; } to { scale: 1.1; } }
	@keyframes fade-out { from { opacity: 1; } to { opacity: 0; } }`;
	assert.deepEqual(getKeyframeNames(source), ["pulse", "fade-out"]);
});

test("detects keyframe declarations inside nested stop blocks", () => {
	const source = "/* @keyframes fake { } */ @keyframes pulse { from { scale: 1; } to { scale: 1.1; } } .box { animation: pulse 0.8s; }";
	assert.equal(isInsideKeyframes(source, source.indexOf("scale")), true);
	assert.equal(isInsideKeyframes(source, source.indexOf("1.1")), true);
	assert.equal(isInsideKeyframes(source, source.indexOf("animation:")), false);
});

test("selects only reference data valid for the current animation context", async () => {
	const source = await readFile(new URL("../editors/vscode-mochi/reference.json", import.meta.url), "utf8");
	const reference = JSON.parse(source);
	assert.equal(getPropertyInfo(reference, "animation", true), null);
	assert.equal(getPropertyInfo(reference, "animation", false), reference.lussProperties.animation);
	assert.equal(getPropertyInfo(reference, "width", true), reference.animationProperties.width);
});
