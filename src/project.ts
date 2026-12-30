/**
 * @author Cosmic-fi
 * @file src/project.ts
 * @module Mochi Project
 * @description Project implementation for the Mochi Framework.
 * @license MIT
 */

import { randomUUID } from "node:crypto";
import { access, mkdir, rmdir, unlink, writeFile } from "node:fs/promises";
import path from "node:path";

export interface InitProjectOptions {
	projectName?: string;
	uiName?: string;
	target?: string;
}

const DEFAULT_UI_NAME = "HelloWorld";
const DEFAULT_UI_TARGET = "ReplicatedStorage/MochiUI";

interface ScaffoldFile {
	relativePath: string;
	source: string;
}

export async function initProject(root: string, options: InitProjectOptions = {}): Promise<void> {
	const projectRoot = path.resolve(root);
	const projectName = options.projectName?.trim() ?? path.basename(projectRoot);
	const uiName = options.uiName ?? DEFAULT_UI_NAME;
	const uiTarget = options.target?.trim() ?? DEFAULT_UI_TARGET;
	if (!projectName) {
		throw new Error("The project name must not be empty.");
	}
	if (!/^[A-Za-z_][A-Za-z0-9_]*$/.test(uiName) || uiName === "MochiRuntime") {
		throw new Error('The UI name must be a valid Luau identifier other than "MochiRuntime".');
	}
	if (!uiTarget || /["\\\r\n]/.test(uiTarget) || /^[a-z]:/i.test(uiTarget)
		|| uiTarget.split("/").some((segment) => !segment || segment === "." || segment === "..")) {
		throw new Error("The UI target must be a non-empty Roblox path with no dot segments or backslashes.");
	}

	const manifest = {
		id: randomUUID(),
		name: projectName,
		uiTarget,
		tree: {
			$className: "DataModel",
			ReplicatedStorage: {
				Shared: { $path: "src/Shared" },
			},
			ServerScriptService: { $path: "src/Server" },
			StarterGui: { $path: "src/UI" },
			StarterPlayer: {
				StarterPlayerScripts: { $path: "src/Client" },
			},
		},
	};
	const uiTargetAccess = uiTarget.split("/").reduce((expression, segment, index) =>
		index === 0
			? `game:GetService(${JSON.stringify(segment)})`
			: `${expression}:WaitForChild(${JSON.stringify(segment)})`,
		"",
	);
	const files: ScaffoldFile[] = [
		{
			relativePath: "README.md",
			source: [
				`# ${projectName}`,
				"",
				"A Roblox project built with Mochi.",
				"",
				"## Getting started",
				"",
				"- Run `mochi check` to validate the project.",
				"- Run `mochi build` to generate project files in `out/`.",
				"- Install the Mochi Studio plugin, then run `mochi serve` and click **Connect** in Studio.",
				"- Press Play in Studio to see the sample UI; the starter client mounts it automatically.",
				"",
				"## Starter files",
				"",
				"- `mochi.project.json` defines the project and UI target.",
				"- `src/Shared/Config.luau` maps to `ReplicatedStorage/Shared`.",
				"- `src/Server/init.server.luau` starts the server entry point.",
				"- `src/Server/RoundManager.luau` is a reusable ModuleScript.",
				"- `src/Client/init.client.luau` mounts the selected UI module.",
				"- `src/UI/index.luml` contains the Hello World UI.",
				"- `src/UI/styl.luss` contains its styles.",
				"",
				"`Client` maps to `StarterPlayer/StarterPlayerScripts`, and `Server` maps to `ServerScriptService`.",
				"`UI` contains compiler inputs; generated modules are written under `uiTarget`.",
				"The `init.*.luau` files become Roblox scripts named `init`; the suffix selects the script type.",
				"Other root-level plain .luau modules in Client and Server are ModuleScript children of their respective init scripts; require them with require(script:WaitForChild(\"Name\")).",
				"",
				"Edit `.luml` markup and `.luss` styles for UI; keep game logic in `.luau` files.",
				"",
			].join("\n"),
		},
		{
			relativePath: "mochi.project.json",
			source: `${JSON.stringify(manifest, null, 2)}\n`,
		},
		{
			relativePath: "src/Shared/Config.luau",
			source: "return { Version = 1 }\n",
		},
		{
			relativePath: "src/Server/init.server.luau",
			source: [
				"local RoundManager = require(script:WaitForChild(\"RoundManager\"))",
				"",
				"RoundManager.start()",
				"",
			].join("\n"),
		},
		{
			relativePath: "src/Server/RoundManager.luau",
			source: [
				"local RoundManager = {}",
				"",
				"function RoundManager.start()",
				"\tprint(\"Round started\")",
				"end",
				"",
				"return RoundManager",
				"",
			].join("\n"),
		},
		{
			relativePath: "src/Client/init.client.luau",
			source: [
				`local uiModules = ${uiTargetAccess}`,
				`local ${uiName} = require(uiModules:WaitForChild(${JSON.stringify(uiName)}))`,
				`${uiName}.mount()`,
				"",
			].join("\n"),
		},
		{
			relativePath: "src/UI/index.luml",
			source: [
				`<ui name="${uiName}">`,
				'  <link href="styl.luss" />',
				'  <frame class="panel">',
				"    <text id=\"message\">Hello, world!</text>",
				"  </frame>",
				"</ui>",
				"",
			].join("\n"),
		},
		{
			relativePath: "src/UI/styl.luss",
			source: [
				".panel {",
				"  width: 320px;",
				"  height: 96px;",
				"  padding: 16px;",
				"  background: #1f2937;",
				"  display: flex;",
				"  flex-direction: column;",
				"}",
				"#message {",
				"  width: 288px;",
				"  height: 40px;",
				"  color: #ffffff;",
				"  font-size: 24px;",
				"}",
				"",
			].join("\n"),
		},
	];
	const directories = [
		"src",
		"src/UI",
		"src/Shared",
		"src/Client",
		"src/Server",
	].map((relativePath) => path.join(projectRoot, relativePath));
	const conflicts = [
		path.join(projectRoot, "luml.toml"),
		...directories,
		...files.map((file) => path.join(projectRoot, file.relativePath)),
	];
	for (const targetPath of conflicts) {
		try {
			await access(targetPath);
			throw new Error(`Cannot initialize Mochi project: "${targetPath}" already exists.`);
		} catch (error) {
			if (error instanceof Error && "code" in error && error.code === "ENOENT") {
				continue;
			}
			throw error;
		}
	}

	await mkdir(projectRoot, { recursive: true });
	const createdDirectories: string[] = [];
	const createdFiles: string[] = [];
	try {
		for (const directory of directories) {
			await mkdir(directory);
			createdDirectories.push(directory);
		}
		for (const file of files) {
			const absolutePath = path.join(projectRoot, file.relativePath);
			await writeFile(absolutePath, file.source, { encoding: "utf8", flag: "wx" });
			createdFiles.push(absolutePath);
		}
	} catch (error) {
		const cleanupErrors: unknown[] = [];
		for (const file of createdFiles.reverse()) {
			try {
				await unlink(file);
			} catch (cleanupError) {
				cleanupErrors.push(cleanupError);
			}
		}
		for (const directory of createdDirectories.reverse()) {
			try {
				await rmdir(directory);
			} catch (cleanupError) {
				cleanupErrors.push(cleanupError);
			}
		}
		if (cleanupErrors.length > 0) {
			throw new AggregateError(
				[error, ...cleanupErrors],
				`Mochi project initialization failed and could not fully clean up "${projectRoot}".`,
			);
		}
		throw error;
	}
}
