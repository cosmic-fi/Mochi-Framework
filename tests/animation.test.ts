/**
 * @author Cosmic-fi
 * @file tests/animation.test.ts
 * @module Mochi tests Animation Test
 * @description Tests for Animation behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { mkdtemp, writeFile } from "node:fs/promises";
import os from "node:os";
import path from "node:path";
import test from "node:test";
import { compileProjectArtifacts } from "../src/compiler.ts";

async function build(css: string) {
	const directory = await mkdtemp(path.join(os.tmpdir(), "luml-anim-"));
	await writeFile(path.join(directory, "a.luml"), '<ui name="A"><link href="a.luss" /><frame class="box" /></ui>');
	await writeFile(path.join(directory, "a.luss"), css);
	return compileProjectArtifacts(directory);
}

test("compiles @keyframes and animation into a runtime call", async () => {
	const result = await build(`@keyframes pulse { from { scale: 1; } 50% { scale: 1.1; rotate: 5deg; } to { scale: 1; } }
.box { width: 10px; height: 10px; animation: pulse 0.8s ease-in-out infinite; }`);
	assert.deepEqual(result.diagnostics, []);
	assert.match(result.files[0].source, /Runtime\.animate\(screen, "box".*at = 0\.5.*count = -1/);
});

test("compiles size, position and border keyframes", async () => {
	const result = await build(`@keyframes grow { from { width: 10px; left: 0%; border-width: 1px; } to { width: 50%; left: 20px; border-width: 4px; } }
.box { animation: grow 1s; }`);
	assert.deepEqual(result.diagnostics, []);
	assert.match(result.files[0].source, /width = UDim\.new\(0\.5, 0\)/);
	assert.match(result.files[0].source, /borderWidth = 4/);
});

test("moves :hover and :active values into transitions", async () => {
	const result = await build(`.box { width: 10px; transition: all 0.2s ease-out; }
.box:hover { scale: 1.1; padding: 4px; } .box:active { scale: 0.9; }`);
	assert.deepEqual(result.diagnostics, []);
	assert.match(result.files[0].source, /trigger = "hover"/);
	assert.match(result.files[0].source, /trigger = "active"/);
});

test("reports unknown keyframes and unsupported properties", async () => {
	const result = await build(`@keyframes bad { from { display: flex; } to { scale: 2; } }
.box { animation: nope 1s; }`);
	const messages = result.diagnostics.map((item) => item.message).join("\n");
	assert.match(messages, /Unsupported keyframe/);
	assert.match(messages, /No @keyframes named "nope"/);
});
