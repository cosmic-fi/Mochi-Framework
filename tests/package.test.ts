/**
 * @author Cosmic-fi
 * @file tests/package.test.ts
 * @module Mochi tests Package Test
 * @description Tests for Package behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { access, readFile } from "node:fs/promises";
import path from "node:path";
import test from "node:test";

test("package metadata exposes the public CLI and typed library entrypoints", async () => {
	const packagePath = path.resolve("package.json");
	const packageJson = JSON.parse(await readFile(packagePath, "utf8")) as {
		name: string;
		license: string;
		private?: boolean;
		bin: Record<string, string>;
		types: string;
		exports: Record<string, { types: string; import: string }>;
		files: string[];
	};

	assert.equal(packageJson.private, undefined);
	assert.equal(packageJson.name, "mochi-roblox-ui");
	assert.equal(packageJson.license, "MIT");
	assert.ok(packageJson.files.includes("LICENSE"));
	assert.ok(packageJson.files.includes("runtime/"));
	assert.ok(!packageJson.files.some((file) => file.startsWith("plugin/")));
	assert.deepEqual(packageJson.bin, {
		mochi: "dist/cli/index.js",
	});
	assert.equal(packageJson.types, "./dist/index.d.ts");
	assert.deepEqual(packageJson.exports["."], {
		types: "./dist/index.d.ts",
		import: "./dist/index.js",
	});
	assert.ok(packageJson.files.includes("icon.png"));

	for (const asset of ["index.html", "preview.css", "preview.js", "renderer.js", "mochi-logo.png", "favicon.ico"]) {
		await access(path.resolve("dist", "preview", "web", asset));
	}

	const declarations = await readFile(path.resolve("dist", "index.d.ts"), "utf8");
	assert.doesNotMatch(declarations, /\.ts["']/);
});
