/**
 * @author Cosmic-fi
 * @file tests/background.test.ts
 * @module Mochi tests Background Test
 * @description Tests for Background behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { mkdtemp, writeFile } from "node:fs/promises";
import os from "node:os";
import path from "node:path";
import test from "node:test";
import { compileProjectArtifacts } from "../src/compiler.ts";

async function build(markup: string, css: string) {
	const directory = await mkdtemp(path.join(os.tmpdir(), "luml-bg-"));
	await writeFile(path.join(directory, "a.luml"), `<ui name="A"><link href="a.luss" />${markup}</ui>`);
	await writeFile(path.join(directory, "a.luss"), css);
	return compileProjectArtifacts(directory);
}

test("compiles background images on buttons", async () => {
	const result = await build('<button class="play">PLAY</button>', '.play { width: 100px; background-image: url("rbxassetid://123"); background-slice: 12px 100px 100px; }');
	assert.deepEqual(result.diagnostics, []);
	assert.match(result.files[0].source, /Runtime\.backgroundImage\(screen, "play".*Rect\.new\(12, 12, 88, 88\)/);
});

test("supports text, rejects other elements and compiles overflow", async () => {
	const css = '.a { overflow: hidden; background-image: url("rbxassetid://1"); }';
	const good = await build('<text class="a">Hi</text><frame class="a" />', css);
	assert.deepEqual(good.diagnostics, []);
	assert.match(good.files[0].source, /ClipsDescendants"\] = true/);
	const bad = await build('<scroll class="a" />', css);
	assert.match(bad.diagnostics[0].message, /not supported on <scroll>/);
});

test("rejects bad addresses and the removed image-button tag", async () => {
	const bad = await build('<frame class="box" />', '.box { background-image: url("https://example.com/a.png"); }');
	assert.match(bad.diagnostics[0].message, /Roblox asset/);
	const removed = await build('<image-button src="rbxassetid://1" />', "");
	assert.match(removed.diagnostics[0].message, /Unknown tag/);
});
