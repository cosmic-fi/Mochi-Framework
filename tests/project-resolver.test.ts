/**
 * @author Cosmic-fi
 * @file tests/project-resolver.test.ts
 * @module Mochi tests Project Resolver Test
 * @description Tests for Project Resolver behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { mkdir, mkdtemp, rm, symlink, writeFile } from "node:fs/promises";
import os from "node:os";
import path from "node:path";
import test from "node:test";

import { resolveMochiProject } from "../src/index.ts";

const manifestFile = "mochi.project.json";
const projectId = "3f127488-34c3-47b0-bd83-f139f0105c5e";

async function createProject(
	tree: unknown,
	files: Record<string, string> = {},
	uiTarget?: string,
): Promise<string> {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-resolver-"));
	const manifest: Record<string, unknown> = {
		id: projectId,
		name: "ResolverFixture",
		tree,
	};
	if (uiTarget !== undefined) {
		manifest.uiTarget = uiTarget;
	}
	await writeFile(path.join(root, manifestFile), JSON.stringify(manifest), "utf8");
	for (const [relativePath, source] of Object.entries(files)) {
		const destination = path.join(root, relativePath);
		await mkdir(path.dirname(destination), { recursive: true });
		await writeFile(destination, source, "utf8");
	}
	return root;
}

function serviceTree(services: Record<string, unknown>): unknown {
	return { $className: "DataModel", ...services };
}

test("rejects DataModel root properties that cannot be represented in a snapshot", async () => {
	const root = await createProject({
		$className: "DataModel",
		$properties: { Name: "ResolverFixture" },
		ReplicatedStorage: {},
	});

	try {
		const result = await resolveMochiProject(root);

		assert.equal(result.snapshot, undefined);
		assert.equal(result.diagnostics.length, 1);
		assert.match(result.diagnostics[0].message, /DataModel.*properties/i);
		assert.ok(result.diagnostics[0].suggestedFix);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("rejects service properties that the Studio plugin cannot apply", async () => {
	const root = await createProject(serviceTree({
		ReplicatedStorage: { $properties: { Name: "RenamedStorage" } },
	}));

	try {
		const result = await resolveMochiProject(root);

		assert.equal(result.snapshot, undefined);
		assert.equal(result.diagnostics.length, 1);
		assert.match(result.diagnostics[0].message, /service.*properties/i);
		assert.ok(result.diagnostics[0].suggestedFix);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("maps StarterPlayer script sources without claiming native containers", async () => {
	const root = await createProject(serviceTree({
		StarterPlayer: {
			StarterPlayerScripts: { $path: "src/Client" },
		},
	}), {
		"src/Client/init.client.luau": "print('client')\n",
	});

	try {
		const result = await resolveMochiProject(root);

		assert.deepEqual(result.diagnostics, []);
		assert.ok(result.snapshot?.nodes.some((node) =>
			node.path === "StarterPlayer/StarterPlayerScripts/init" && node.className === "LocalScript"));
		assert.ok(!result.snapshot?.nodes.some((node) =>
			node.path === "StarterPlayer/StarterPlayerScripts"));
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("maps client and server modules beneath their init scripts", async () => {
	const root = await createProject(serviceTree({
		ServerScriptService: { $path: "src/Server" },
		StarterPlayer: {
			StarterPlayerScripts: { $path: "src/Client" },
		},
	}), {
		"src/Client/init.client.luau": "print('client')\n",
		"src/Client/ClientModule.luau": "return {}\n",
		"src/Client/Other.client.luau": "print('other client')\n",
		"src/Server/init.server.luau": "print('server')\n",
		"src/Server/ServerModule.luau": "return {}\n",
		"src/Server/Worker.server.luau": "print('worker')\n",
	});

	try {
		const result = await resolveMochiProject(root);
		const nodes = new Map(result.snapshot?.nodes.map((node) => [node.path, node.className]));

		assert.deepEqual(result.diagnostics, []);
		assert.equal(nodes.get("StarterPlayer/StarterPlayerScripts/init"), "LocalScript");
		assert.equal(nodes.get("StarterPlayer/StarterPlayerScripts/init/ClientModule"), "ModuleScript");
		assert.equal(nodes.get("StarterPlayer/StarterPlayerScripts/Other"), "LocalScript");
		assert.equal(nodes.get("ServerScriptService/init"), "Script");
		assert.equal(nodes.get("ServerScriptService/init/ServerModule"), "ModuleScript");
		assert.equal(nodes.get("ServerScriptService/Worker"), "Script");
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("keeps modules beside the native container when no init script exists", async () => {
	const root = await createProject(serviceTree({
		StarterPlayer: {
			StarterPlayerScripts: { $path: "src/Client" },
		},
	}), {
		"src/Client/ClientModule.luau": "return {}\n",
	});

	try {
		const result = await resolveMochiProject(root);

		assert.deepEqual(result.diagnostics, []);
		assert.ok(result.snapshot?.nodes.some((node) =>
			node.path === "StarterPlayer/StarterPlayerScripts/ClientModule" && node.className === "ModuleScript"));
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("rejects properties on native StarterPlayer script containers", async () => {
	const root = await createProject(serviceTree({
		StarterPlayer: {
			StarterPlayerScripts: {
				$path: "src/Client",
				$properties: { Name: "ManagedContainer" },
			},
		},
	}), {
		"src/Client/init.client.luau": "print('client')\n",
	});

	try {
		const result = await resolveMochiProject(root);

		assert.equal(result.snapshot, undefined);
		assert.equal(result.diagnostics.length, 1);
		assert.match(result.diagnostics[0].message, /native container.*properties/i);
		assert.ok(result.diagnostics[0].suggestedFix);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("maps Luau suffixes to native script classes", async () => {
	const root = await createProject(serviceTree({
		ReplicatedStorage: { $path: "src/ReplicatedStorage" },
		ServerScriptService: { $path: "src/ServerScriptService" },
		StarterPlayer: { $path: "src/StarterPlayer" },
	}), {
		"src/ReplicatedStorage/Shared/Config.luau": "return { enabled = true }\n",
		"src/ServerScriptService/Game/RoundManager.server.luau": "print('server')\n",
		"src/StarterPlayer/StarterPlayerScripts/Client.client.luau": "print('client')\n",
		"src/StarterPlayer/StarterCharacterScripts/Character.client.luau": "print('character')\n",
	});

	try {
		const result = await resolveMochiProject(root);

		assert.deepEqual(result.diagnostics, []);
		assert.ok(result.snapshot);
		assert.equal(result.snapshot.projectId, projectId);
		assert.equal(result.snapshot.projectName, "ResolverFixture");
		assert.deepEqual(result.snapshot.nodes.map(({ path: nodePath, className }) => [nodePath, className]), [
			["ReplicatedStorage", "ReplicatedStorage"],
			["ReplicatedStorage/Shared", "Folder"],
			["ReplicatedStorage/Shared/Config", "ModuleScript"],
			["ServerScriptService", "ServerScriptService"],
			["ServerScriptService/Game", "Folder"],
			["ServerScriptService/Game/RoundManager", "Script"],
			["StarterPlayer", "StarterPlayer"],
			["StarterPlayer/StarterCharacterScripts/Character", "LocalScript"],
			["StarterPlayer/StarterPlayerScripts/Client", "LocalScript"],
		]);
		assert.equal(
			result.snapshot.nodes.find((node) => node.path === "ServerScriptService/Game/RoundManager")?.source,
			"print('server')\n",
		);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("compiles UI sources beneath the configured Mochi UI target", async () => {
	const root = await createProject(serviceTree({
		ReplicatedStorage: { $path: "src/ReplicatedStorage" },
	}), {
		"src/ReplicatedStorage/UI/shop.luml": '<ui name="Shop"><link href="shop.luss" /><text id="title">Shop</text></ui>',
		"src/ReplicatedStorage/UI/shop.luss": "#title { color: #ffffff; }",
	}, "ReplicatedStorage/Interface");

	try {
		const result = await resolveMochiProject(root);

		assert.deepEqual(result.diagnostics, []);
		assert.ok(result.snapshot);
		const module = result.snapshot.nodes.find((node) => node.path === "ReplicatedStorage/Interface/Shop");
		const runtime = result.snapshot.nodes.find((node) => node.path === "ReplicatedStorage/Interface/MochiRuntime");
		assert.equal(module?.className, "ModuleScript");
		assert.match(module?.source ?? "", /require\(script\.Parent\.MochiRuntime\)/);
		assert.equal(runtime?.className, "ModuleScript");
		assert.match(runtime?.source ?? "", /function Runtime\.createHandle/);
		assert.ok(result.snapshot.nodes.every((node, index, nodes) =>
			index === 0 || nodes[index - 1].path < node.path));
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("rejects unsupported files and source paths that escape the project", async () => {
	const unsupportedRoot = await createProject(serviceTree({
		ReplicatedStorage: { $path: "src/ReplicatedStorage" },
	}), {
		"src/ReplicatedStorage/icon.png": "not an image",
	});
	const escapedRoot = await createProject(serviceTree({
		ReplicatedStorage: { $path: "../outside" },
	}));

	try {
		const unsupported = await resolveMochiProject(unsupportedRoot);
		assert.equal(unsupported.snapshot, undefined);
		assert.equal(unsupported.diagnostics.length, 1);
		assert.match(unsupported.diagnostics[0].message, /unsupported/i);
		assert.ok(unsupported.diagnostics[0].suggestedFix);

		const escaped = await resolveMochiProject(escapedRoot);
		assert.equal(escaped.snapshot, undefined);
		assert.equal(escaped.diagnostics.length, 1);
		assert.match(escaped.diagnostics[0].message, /path/i);
		assert.ok(escaped.diagnostics[0].suggestedFix);
	} finally {
		await rm(unsupportedRoot, { recursive: true, force: true });
		await rm(escapedRoot, { recursive: true, force: true });
	}
});

test("rejects symlinked source directories", async () => {
	const root = await createProject(serviceTree({
		ReplicatedStorage: { $path: "src/ReplicatedStorage" },
	}));
	const externalRoot = await mkdtemp(path.join(os.tmpdir(), "mochi-outside-"));
	const linkPath = path.join(root, "src", "ReplicatedStorage", "External");

	try {
		await mkdir(path.dirname(linkPath), { recursive: true });
		await symlink(externalRoot, linkPath, process.platform === "win32" ? "junction" : "dir");

		const result = await resolveMochiProject(root);

		assert.equal(result.snapshot, undefined);
		assert.equal(result.diagnostics.length, 1);
		assert.match(result.diagnostics[0].message, /symbolic link/i);
		assert.ok(result.diagnostics[0].suggestedFix);
	} finally {
		await rm(root, { recursive: true, force: true });
		await rm(externalRoot, { recursive: true, force: true });
	}
});

test("rejects dot-segment instance names from manifests and Luau files", async () => {
	const manifestRoot = await createProject(serviceTree({
		ReplicatedStorage: {
			$path: "src/ReplicatedStorage",
			"..": {},
		},
	}), {
		"src/ReplicatedStorage/Valid.luau": "return true\n",
	});
	const sourceRoot = await createProject(serviceTree({
		ReplicatedStorage: { $path: "src/ReplicatedStorage" },
	}), {
		"src/ReplicatedStorage/..luau": "return true\n",
	});

	try {
		for (const root of [manifestRoot, sourceRoot]) {
			const result = await resolveMochiProject(root);

			assert.equal(result.snapshot, undefined);
			assert.equal(result.diagnostics.length, 1);
			assert.match(result.diagnostics[0].message, /invalid|dot|segment/i);
			assert.ok(result.diagnostics[0].suggestedFix);
		}
	} finally {
		await rm(manifestRoot, { recursive: true, force: true });
		await rm(sourceRoot, { recursive: true, force: true });
	}
});

test("rejects duplicate mappings and generated-output collisions", async () => {
	const duplicateRoot = await createProject(serviceTree({
		ReplicatedStorage: { $path: "src/shared" },
		ServerScriptService: { $path: "src/shared" },
	}));
	const collisionRoot = await createProject(serviceTree({
		ReplicatedStorage: { $path: "src/ReplicatedStorage" },
	}), {
		"src/ReplicatedStorage/MochiRuntime.luau": "return true\n",
		"src/ReplicatedStorage/Shop.luau": "return true\n",
		"src/ReplicatedStorage/Shop.luml": '<ui name="Shop"><text>Shop</text></ui>',
	}, "ReplicatedStorage");

	try {
		const duplicate = await resolveMochiProject(duplicateRoot);
		assert.equal(duplicate.snapshot, undefined);
		assert.match(duplicate.diagnostics[0].message, /duplicate/i);

		const collision = await resolveMochiProject(collisionRoot);
		assert.equal(collision.snapshot, undefined);
		assert.match(collision.diagnostics[0].message, /collision|duplicate/i);
		assert.ok(collision.diagnostics.some((diagnostic) => diagnostic.message.includes("MochiRuntime")));
		assert.ok(collision.diagnostics[0].suggestedFix);
	} finally {
		await rm(duplicateRoot, { recursive: true, force: true });
		await rm(collisionRoot, { recursive: true, force: true });
	}
});
