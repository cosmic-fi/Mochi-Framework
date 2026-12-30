/**
 * @author Cosmic-fi
 * @file tests/project.test.ts
 * @module Mochi tests Project Test
 * @description Tests for Project behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { access, mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import os from "node:os";
import path from "node:path";
import test from "node:test";

import { compileProject, initProject, readMochiProject } from "../src/index.ts";
import {
	buildMochiProject,
	checkMochiProject,
	resolveProjectMode,
	watchMochiProject,
} from "../src/cli/commands.ts";
import { resolveMochiProject } from "../src/project-resolver.ts";

test("initProject creates the full Mochi starter tree with a stable project id", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-"));

	try {
		await initProject(root);

		const firstManifest = await readMochiProject(root);
		const secondManifest = await readMochiProject(root);
		assert.deepEqual(firstManifest.diagnostics, []);
		assert.deepEqual(secondManifest.diagnostics, []);
		assert.match(firstManifest.manifest?.id ?? "", /^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i);
		assert.equal(secondManifest.manifest?.id, firstManifest.manifest?.id);
		assert.equal(firstManifest.manifest?.name, path.basename(root));
		assert.equal(firstManifest.manifest?.uiTarget, "ReplicatedStorage/MochiUI");
		assert.deepEqual(firstManifest.manifest?.tree.children.map((node) => node.name), [
			"ReplicatedStorage",
			"ServerScriptService",
			"StarterGui",
			"StarterPlayer",
		]);

		const readme = await readFile(path.join(root, "README.md"), "utf8");
		assert.match(readme, new RegExp(`# ${path.basename(root)}`));
		assert.match(readme, /mochi check/);
		assert.match(readme, /mochi build/);
		assert.match(readme, /mochi serve/);
		assert.match(readme, /Mochi Studio plugin/);
		assert.match(readme, /Press Play in Studio to see the sample UI/);
		assert.match(readme, /src\/Server\/init\.server\.luau/);
		assert.match(readme, /src\/Server\/RoundManager\.luau/);
		assert.match(readme, /src\/Client\/init\.client\.luau/);
		assert.match(readme, /src\/UI\/index\.luml/);
		assert.match(readme, /src\/UI\/styl\.luss/);
		assert.match(readme, /suffix selects the script type/);
		assert.match(readme, /plain \.luau modules in Client and Server are ModuleScript children of their respective init scripts/);

		await access(path.join(root, "src", "Shared", "Config.luau"));
		const serverEntry = await readFile(path.join(root, "src", "Server", "init.server.luau"), "utf8");
		assert.match(serverEntry, /require\(script:WaitForChild\("RoundManager"\)\)/);
		assert.match(serverEntry, /RoundManager\.start\(\)/);
		const roundManager = await readFile(path.join(root, "src", "Server", "RoundManager.luau"), "utf8");
		assert.match(roundManager, /return RoundManager/);
		const client = await readFile(path.join(root, "src", "Client", "init.client.luau"), "utf8");
		assert.match(client, /game:GetService\("ReplicatedStorage"\):WaitForChild\("MochiUI"\)/);
		assert.match(client, /require\(uiModules:WaitForChild\("HelloWorld"\)\)/);
		assert.match(client, /HelloWorld\.mount\(\)/);
		assert.doesNotMatch(client, /Players\.LocalPlayer|PlayerGui/);
		const markup = await readFile(path.join(root, "src", "UI", "index.luml"), "utf8");
		assert.match(markup, /<ui\s+name="HelloWorld">[\s\S]*<link href="styl\.luss"\s*\/>/);
		assert.match(markup, /Hello, world!/);
		const compiled = await compileProject(path.join(root, "src", "UI"));
		assert.deepEqual(compiled.diagnostics, []);
		assert.equal(compiled.files[0].path, "HelloWorld");
		assert.match(compiled.files[0].source, /Color3\.fromHex\("1f2937"\)/);
		assert.match(compiled.files[0].source, /TextSize/);
		await access(path.join(root, "src", "UI", "styl.luss"));
		await assert.rejects(access(path.join(root, "src", "UI", "shop.luml")));
		await assert.rejects(access(path.join(root, "luml.toml")));

		const resolution = await resolveMochiProject(root);
		assert.deepEqual(resolution.diagnostics, []);
		assert.ok(resolution.snapshot?.nodes.some((node) =>
			node.path === "ReplicatedStorage/Shared/Config" && node.className === "ModuleScript"));
		assert.ok(resolution.snapshot?.nodes.some((node) =>
			node.path === "ServerScriptService/init" && node.className === "Script"));
		assert.ok(resolution.snapshot?.nodes.some((node) =>
			node.path === "ServerScriptService/init/RoundManager" && node.className === "ModuleScript"));
		assert.ok(resolution.snapshot?.nodes.some((node) =>
			node.path === "StarterPlayer/StarterPlayerScripts/init" && node.className === "LocalScript"));
		assert.ok(!resolution.snapshot?.nodes.some((node) =>
			node.path === "StarterPlayer/StarterPlayerScripts"));
		assert.ok(resolution.snapshot?.nodes.some((node) =>
			node.path === "ReplicatedStorage/MochiUI/HelloWorld" && node.className === "ModuleScript"));
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("initProject refuses a legacy project without creating partial Mochi files", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-"));
	const configPath = path.join(root, "luml.toml");

	try {
		await writeFile(configPath, "keep this file", "utf8");

		await assert.rejects(initProject(root), /already exists/);
		assert.equal(await readFile(configPath, "utf8"), "keep this file");
		await assert.rejects(access(path.join(root, "mochi.project.json")));
		await assert.rejects(access(path.join(root, "src")));
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("initProject uses the selected UI module name and Roblox target", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-"));

	try {
		await initProject(root, {
			projectName: "SettingsDemo",
			uiName: "Settings",
			target: "StarterGui/Settings",
		});

		const manifest = await readMochiProject(root);
		assert.equal(manifest.manifest?.name, "SettingsDemo");
		assert.equal(manifest.manifest?.uiTarget, "StarterGui/Settings");
		const markup = await readFile(path.join(root, "src", "UI", "index.luml"), "utf8");
		assert.match(markup, /<ui name="Settings">/);
		assert.match(markup, /href="styl\.luss"/);
		const client = await readFile(path.join(root, "src", "Client", "init.client.luau"), "utf8");
		assert.match(client, /game:GetService\("StarterGui"\):WaitForChild\("Settings"\)/);
		assert.match(client, /require\(uiModules:WaitForChild\("Settings"\)\)/);
		assert.match(client, /Settings\.mount\(\)/);
		const compiled = await compileProject(path.join(root, "src", "UI"));
		assert.deepEqual(compiled.diagnostics, []);
		assert.equal(compiled.files[0].path, "Settings");
		await access(path.join(root, "src", "UI", "styl.luss"));
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("initProject rejects invalid or reserved UI module names", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-"));

	try {
		await assert.rejects(initProject(root, { uiName: "bad-name" }), /valid Luau identifier/);
		await assert.rejects(initProject(root, { uiName: "MochiRuntime" }), /valid Luau identifier/);
		await assert.rejects(initProject(root, { target: "C:/outside" }), /target/i);
		await assert.rejects(access(path.join(root, "mochi.project.json")));
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("resolveProjectMode routes Mochi and legacy projects and rejects ambiguous manifests", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-mode-"));
	try {
		await writeFile(path.join(root, "mochi.project.json"), "{}", "utf8");
		assert.deepEqual(await resolveProjectMode(root), { kind: "mochi", root });

		await writeFile(path.join(root, "luml.toml"), "", "utf8");
		await assert.rejects(resolveProjectMode(root), /both.*mochi\.project\.json.*luml\.toml/i);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("resolveProjectMode warns when retaining the legacy UI-only mode", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-legacy-"));
	const originalWarn = console.warn;
	let warning = "";
	try {
		await writeFile(path.join(root, "luml.toml"), "", "utf8");
		console.warn = (message?: unknown): void => { warning = String(message); };
		const mode = await resolveProjectMode(root);

		assert.equal(mode.kind, "legacy");
		assert.match(warning, /deprecated|mochi/i);
	} finally {
		console.warn = originalWarn;
		await rm(root, { recursive: true, force: true });
	}
});

test("checkMochiProject returns manifest diagnostics", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-check-"));
	try {
		await writeFile(path.join(root, "mochi.project.json"), '{"id":"bad"}', "utf8");
		const result = await checkMochiProject(root);

		assert.equal(result.snapshot, undefined);
		assert.equal(result.diagnostics[0].file, "mochi.project.json");
		assert.match(result.diagnostics[0].message, /UUID/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("buildMochiProject writes deterministic sync data and generated UI modules", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-build-"));
	const output = path.join(root, "out");
	try {
		await initProject(root);

		const result = await buildMochiProject(root, output);
		assert.deepEqual(result.diagnostics, []);
		assert.ok(result.snapshot);
		const syncPath = path.join(output, "mochi-sync.json");
		const syncFirst = await readFile(syncPath, "utf8");
		const generated = path.join(output, "ReplicatedStorage", "MochiUI", "HelloWorld.luau");
		assert.match(await readFile(generated, "utf8"), /function HelloWorld\.mount/);
		await buildMochiProject(root, output);
		assert.equal(await readFile(syncPath, "utf8"), syncFirst);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("watchMochiProject refreshes its snapshot when Luau source changes", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-watch-"));
	const controller = new AbortController();
	let latestSource = "";
	try {
		await initProject(root);
		const scriptPath = path.join(root, "src", "Shared", "Config.luau");
		const watching = watchMochiProject(root, path.join(root, "out"), (result) => {
			const node = result.snapshot?.nodes.find((candidate) => candidate.path.endsWith("/Config"));
			if (node?.source) latestSource = node.source;
		}, controller.signal);

		await waitFor(() => latestSource.includes("Version = 1"));
		await writeFile(scriptPath, "return { Version = 2 }\n", "utf8");
		await waitFor(() => latestSource.includes("Version = 2"));
		controller.abort();
		await watching;
	} finally {
		controller.abort();
		await rm(root, { recursive: true, force: true });
	}
});

async function waitFor(check: () => boolean): Promise<void> {
	const deadline = Date.now() + 5000;
	while (Date.now() < deadline) {
		if (check()) return;
		await new Promise((resolve) => setTimeout(resolve, 25));
	}
	throw new Error("Timed out waiting for the project snapshot to update.");
}
