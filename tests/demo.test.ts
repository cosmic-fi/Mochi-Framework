/**
 * @author Cosmic-fi
 * @file tests/demo.test.ts
 * @module Mochi tests Demo Test
 * @description Tests for Demo behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import path from "node:path";
import test from "node:test";

import { compileProject } from "../src/compiler.ts";

test("lobby demo compiles the component modules", async () => {
	const demoRoot = path.resolve("mochi-lobby-demo");
	const compiled = await compileProject(path.join(demoRoot, "src", "UI"));

	assert.deepEqual(compiled.diagnostics, []);
	assert.deepEqual(compiled.files.map((file) => file.path), [
		"About",
		"Bag",
		"Daily",
		"EnemyBar",
		"Hud",
		"Installation",
		"LoadingUI",
		"Settings",
		"Shop",
		"Wall",
		"Welcome",
	]);
	assert.ok(compiled.files.every((file) => file.source.length < 200_000));

	const hud = compiled.files.find((file) => file.path === "Hud");
	assert.ok(hud);
	assert.match(hud.source, /\["questFill"\]\s*=/);
	for (const label of ["Daily quest", "Leaderboard"]) {
		assert.ok(hud.source.includes(label), `compiled HUD is missing "${label}"`);
	}
});
