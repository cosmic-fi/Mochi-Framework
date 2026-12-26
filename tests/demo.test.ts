import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import path from "node:path";
import test from "node:test";

import { compileProject } from "../src/compiler.ts";

test("lobby demo compiles the design preview into one component board", async () => {
	const demoRoot = path.resolve("mochi-lobby-demo");
	const compiled = await compileProject(path.join(demoRoot, "src", "UI"));

	assert.deepEqual(compiled.diagnostics, []);
	assert.deepEqual(compiled.files.map((file) => file.path), ["Gallery"]);
	assert.ok(compiled.files.every((file) => file.source.length < 200_000));

	const gallery = compiled.files.find((file) => file.path === "Gallery");
	assert.ok(gallery);
	for (const id of [
		"playButton",
		"healthFill",
		"slotSword",
		"shopBuyButton",
		"sampleInput",
		"petsTab",
		"leaderboard",
		"questFill",
		"volumeTrack",
		"hotbarSword",
	]) {
		assert.match(gallery.source, new RegExp(`\\["${id}"\\]\\s*=`));
	}
	for (const label of [
		"HUD bars and currency",
		"Inventory slots",
		"Shop card",
		"Inputs and settings",
		"Daily quest",
		"Leaderboard",
	]) {
		assert.ok(gallery.source.includes(label), `compiled component board is missing "${label}"`);
	}
});
