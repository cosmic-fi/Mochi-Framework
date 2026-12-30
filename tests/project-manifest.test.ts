/**
 * @author Cosmic-fi
 * @file tests/project-manifest.test.ts
 * @module Mochi tests Project Manifest Test
 * @description Tests for Project Manifest behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { mkdtemp, rm, writeFile } from "node:fs/promises";
import os from "node:os";
import path from "node:path";
import test from "node:test";

import { readMochiProject } from "../src/index.ts";

const manifestFile = "mochi.project.json";
const projectId = "d9428888-122b-4b44-9a5e-93e8f63c2b0c";

async function readManifest(source: string) {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-manifest-"));

	try {
		await writeFile(path.join(root, manifestFile), source, "utf8");
		return await readMochiProject(root);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
}

function createManifest(tree: unknown, extra: Record<string, unknown> = {}): string {
	return JSON.stringify({
		id: projectId,
		name: "MyGame",
		tree,
		...extra,
	});
}

function projectTree(value: unknown): unknown {
	return {
		$className: "DataModel",
		ReplicatedStorage: value,
	};
}

test("parses the project tree and supported tagged values", async () => {
	const properties = {
		Title: "Mochi",
		Enabled: true,
		MaxPlayers: 16,
		Accent: { $type: "Color3", r: 0.1, g: 0.2, b: 0.3 },
		CanvasSize: { $type: "Vector2", x: 640, y: 480 },
		Position: { $type: "Vector3", x: 1, y: 2, z: 3 },
		Thickness: { $type: "UDim", scale: 0, offset: 2 },
		Size: {
			$type: "UDim2",
			x: { scale: 1, offset: 2 },
			y: { scale: 0.5, offset: 0 },
		},
		Font: { $type: "EnumItem", enumType: "Font", name: "Gotham" },
	};
	const result = await readManifest(createManifest(projectTree({
		$path: "src/ReplicatedStorage",
		$properties: properties,
	})));

	assert.deepEqual(result.diagnostics, []);
	assert.ok(result.manifest);
	assert.equal(result.manifest.id, projectId);
	assert.equal(result.manifest.name, "MyGame");
	assert.equal(result.manifest.uiTarget, "ReplicatedStorage/MochiUI");
	assert.deepEqual(result.manifest.tree, {
		name: "DataModel",
		className: "DataModel",
		properties: {},
		children: [{
			name: "ReplicatedStorage",
			className: "ReplicatedStorage",
			sourcePath: "src/ReplicatedStorage",
			properties,
			children: [],
		}],
	});
});

test("defaults non-service nodes to Folder and respects declared classes", async () => {
	const result = await readManifest(createManifest({
		$className: "DataModel",
		CustomFolder: {},
		CustomModel: { $className: "Model" },
	}));

	assert.deepEqual(result.diagnostics, []);
	assert.deepEqual(result.manifest?.tree.children.map(({ name, className }) => ({ name, className })), [
		{ name: "CustomFolder", className: "Folder" },
		{ name: "CustomModel", className: "Model" },
	]);
});

test("uses a configured uiTarget", async () => {
	const result = await readManifest(createManifest(projectTree({}), {
		uiTarget: "StarterGui/HUD",
	}));

	assert.deepEqual(result.diagnostics, []);
	assert.equal(result.manifest?.uiTarget, "StarterGui/HUD");
});

test("rejects malformed tagged property values", async () => {
	const invalidValues = [
		["null", "null is unsupported"],
		["[]", "arrays are unsupported"],
		['{"$type":"CFrame"}', "unknown tags are unsupported"],
		['{"$type":"Color3","r":1,"g":0}', "missing components are rejected"],
		['{"$type":"Vector2","x":1,"y":2,"z":3}', "extra components are rejected"],
		['{"$type":"Vector2","x":1e400,"y":0}', "non-finite components are rejected"],
		['{"enumType":"Font","name":"Gotham"}', "untagged objects are rejected"],
	] as const;

	for (const [value, reason] of invalidValues) {
		const source = `{"id":"${projectId}","name":"MyGame","tree":{"$className":"DataModel","ReplicatedStorage":{"$properties":{"Value":${value}}}}}`;
		const result = await readManifest(source);

		assert.equal(result.manifest, undefined, reason);
		assert.equal(result.diagnostics.length, 1, reason);
		assert.equal(path.basename(result.diagnostics[0].file), manifestFile, reason);
		assert.ok(result.diagnostics[0].suggestedFix, reason);
	}
});

test("rejects invalid uiTarget paths", async () => {
	for (const uiTarget of ["/absolute", "ReplicatedStorage/../Workspace", "ReplicatedStorage\\HUD"]) {
		const result = await readManifest(createManifest(projectTree({}), { uiTarget }));

		assert.equal(result.manifest, undefined);
		assert.equal(result.diagnostics.length, 1);
		assert.equal(path.basename(result.diagnostics[0].file), manifestFile);
		assert.ok(result.diagnostics[0].position.line >= 1);
		assert.ok(result.diagnostics[0].position.column >= 1);
		assert.ok(result.diagnostics[0].suggestedFix);
	}
});

test("rejects absolute and escaping $path values", async () => {
	const invalidPaths = [
		"/outside",
		"C:/outside",
		"../outside",
		"src/../outside",
		".",
		"",
		"src\\Assets",
		"src//Assets",
	] as const;

	for (const sourcePath of invalidPaths) {
		const result = await readManifest(createManifest(projectTree({ $path: sourcePath })));

		assert.equal(result.manifest, undefined, `accepted $path ${JSON.stringify(sourcePath)}`);
		assert.equal(result.diagnostics.length, 1, `diagnostics for $path ${JSON.stringify(sourcePath)}`);
		assert.equal(path.basename(result.diagnostics[0].file), manifestFile);
		assert.ok(result.diagnostics[0].suggestedFix);
	}
});

test("rejects duplicate source mappings", async () => {
	const result = await readManifest(createManifest({
		$className: "DataModel",
		ReplicatedStorage: { $path: "src/shared" },
		ServerScriptService: { $path: "src/shared" },
	}));

	assert.equal(result.manifest, undefined);
	assert.equal(result.diagnostics.length, 1);
	assert.match(result.diagnostics[0].message, /duplicate/i);
	assert.equal(path.basename(result.diagnostics[0].file), manifestFile);
	assert.ok(result.diagnostics[0].suggestedFix);
});

test("reports malformed JSON with a source position", async () => {
	const source = `{
  "id": "${projectId}",
  "name": "MyGame",
  "tree": {
    "$className": DataModel
  }
}`;
	const result = await readManifest(source);

	assert.equal(result.manifest, undefined);
	assert.equal(result.diagnostics.length, 1);
	assert.equal(path.basename(result.diagnostics[0].file), manifestFile);
	assert.deepEqual(result.diagnostics[0].position, { line: 5, column: 19 });
	assert.ok(result.diagnostics[0].suggestedFix);
});

test("rejects duplicate JSON fields instead of silently choosing one", async () => {
	const source = `{"id":"${projectId}","id":"${projectId}","name":"MyGame","tree":{"$className":"DataModel"}}`;
	const result = await readManifest(source);

	assert.equal(result.manifest, undefined);
	assert.equal(result.diagnostics.length, 1);
	assert.match(result.diagnostics[0].message, /duplicate/i);
	assert.equal(path.basename(result.diagnostics[0].file), manifestFile);
	assert.ok(result.diagnostics[0].suggestedFix);
});

test("rejects invalid project identities and non-DataModel roots", async () => {
	const invalidManifests = [
		createManifest(projectTree({}), { id: "not-a-uuid" }),
		createManifest(projectTree({}), { name: "  " }),
		createManifest({ $className: "Folder" }),
	] as const;

	for (const source of invalidManifests) {
		const result = await readManifest(source);

		assert.equal(result.manifest, undefined);
		assert.equal(result.diagnostics.length, 1);
		assert.equal(path.basename(result.diagnostics[0].file), manifestFile);
		assert.ok(result.diagnostics[0].suggestedFix);
	}
});

test("reports a missing manifest with a creation suggestion", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-manifest-"));

	try {
		const result = await readMochiProject(root);

		assert.equal(result.manifest, undefined);
		assert.equal(result.diagnostics.length, 1);
		assert.equal(result.diagnostics[0].file, manifestFile);
		assert.deepEqual(result.diagnostics[0].position, { line: 1, column: 1 });
		assert.match(result.diagnostics[0].suggestedFix, /create.*mochi\.project\.json/i);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});
