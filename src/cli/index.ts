#!/usr/bin/env node
/**
 * @author Cosmic-fi
 * @file src/cli/index.ts
 * @module Mochi Index
 * @description Index implementation for the Mochi Framework.
 * @license MIT
 */


import { readFile } from "node:fs/promises";
import { createInterface } from "node:readline/promises";
import path from "node:path";

import { initProject } from "../project.ts";
import { createProjectSyncServer } from "../server/project-server.ts";
import { createSyncServer } from "../server/server.ts";
import { BROWSER_PREVIEW_URL, openBrowser } from "./open-browser.ts";
import { parseServeOptions } from "./serve-options.ts";
import {
	buildMochiProject,
	buildProject,
	checkMochiProject,
	checkProject,
	formatDiagnostic,
	getUiTypeCatalog,
	resolveProjectMode,
	resolveProjectPaths,
	watchMochiProject,
	watchProject,
} from "./commands.ts";
import { accent, bold, error as errorText, muted, statusLine, useColor } from "./theme.ts";

async function main(): Promise<number> {
	const [command = "--help", ...args] = process.argv.slice(2);
	try {
		switch (command) {
			case "init": {
				const options = await readInitOptions(args);
				const root = path.resolve(options.directory);
				await initProject(root, options);
				console.log(statusLine("✓", "Initialized Mochi project", root));
				return 0;
			}
			case "check": {
				const root = path.resolve(args[0] ?? ".");
				const project = await resolveProjectMode(root);
				if (project.kind === "mochi") {
					const result = await checkMochiProject(project.root);
					if (result.diagnostics.length > 0) {
						console.error(errorText("!"), formatDiagnostic(result));
						return 1;
					}
					console.log(statusLine("✓", "Project checked", `${result.snapshot?.nodes.length ?? 0} node(s)`));
				} else {
					const result = await checkProject(project.paths.inputDir);
					if (result.diagnostics.length > 0) {
						console.error(errorText("!"), formatDiagnostic(result));
						return 1;
					}
					console.log(statusLine("✓", "Project checked", `${result.files.length} UI module(s)`));
				}
				return 0;
			}
			case "ui-types": {
				if (args[0] !== "--json" || args.length > 2) {
					throw new Error('Usage: mochi ui-types --json [project-directory]');
				}
				const root = path.resolve(args[1] ?? ".");
				const result = await getUiTypeCatalog(root);
				if (result.diagnostics.length > 0) {
					console.error(errorText("!"), formatDiagnostic(result));
					return 1;
				}
				if (!result.catalog) {
					throw new Error("UI handle metadata could not be produced.");
				}
				process.stdout.write(`${JSON.stringify(result.catalog)}\n`);
				return 0;
			}
			case "build": {
				const root = path.resolve(args[0] ?? ".");
				const project = await resolveProjectMode(root);
				if (project.kind === "mochi") {
					const output = path.resolve(root, args[1] ?? "out");
					const result = await buildMochiProject(project.root, output);
					if (result.diagnostics.length > 0) {
						console.error(errorText("!"), formatDiagnostic(result));
						return 1;
					}
					console.log(statusLine("✓", "Built", `${result.snapshot?.nodes.length ?? 0} project node(s) -> ${output}`));
				} else {
					const paths = await resolveProjectPaths(root, args[1]);
					const result = await buildProject(paths.inputDir, paths.outputDir);
					if (result.diagnostics.length > 0) {
						console.error(errorText("!"), formatDiagnostic(result));
						return 1;
					}
					console.log(statusLine("✓", "Built", `${result.files.length} UI module(s) -> ${paths.outputDir}`));
				}
				return 0;
			}
			case "watch": {
				const root = path.resolve(args[0] ?? ".");
				const project = await resolveProjectMode(root);
				const controller = new AbortController();
				const stop = (): void => controller.abort();
				process.once("SIGINT", stop);
				process.once("SIGTERM", stop);
				try {
					const onLegacyBuild = (result: Awaited<ReturnType<typeof checkProject>>): void => {
						if (result.diagnostics.length > 0) {
							console.error(errorText("!"), formatDiagnostic(result));
						} else {
							console.log(statusLine("✓", "Rebuilt", `${result.files.length} UI module(s)`));
						}
					};
					if (project.kind === "mochi") {
						const output = path.resolve(root, args[1] ?? "out");
						await watchMochiProject(project.root, output, (result) => {
							if (result.diagnostics.length > 0) {
								console.error(errorText("!"), formatDiagnostic(result));
							} else {
								console.log(statusLine("✓", "Rebuilt", `${result.snapshot?.nodes.length ?? 0} node(s)`));
							}
						}, controller.signal);
					} else {
						const paths = await resolveProjectPaths(root, args[1]);
						await watchProject(paths.inputDir, paths.outputDir, onLegacyBuild, controller.signal);
					}
				} finally {
					process.off("SIGINT", stop);
					process.off("SIGTERM", stop);
				}
				return 0;
			}
			case "serve": {
				const options = parseServeOptions(args);
				const root = path.resolve(options.projectDirectory ?? ".");
				const project = await resolveProjectMode(root);
				if (options.live && project.kind !== "mochi") {
					throw new Error("--live requires a manifest-based project; the legacy UI-only server does not provide live preview. Use mochi serve for legacy sync.");
				}
				const watchController = new AbortController();
				const server = project.kind === "mochi"
					? createProjectSyncServer({
						projectRoot: project.root,
						enableBrowserPreview: options.live,
					})
					: createSyncServer({
						inputDir: project.paths.inputDir,
						target: project.paths.target,
					});
				if (project.kind === "mochi") {
					void watchMochiProject(
						project.root,
						path.join(project.root, "out"),
						(result) => {
							if (result.diagnostics.length > 0) {
								console.error(errorText("!"), formatDiagnostic(result));
							} else {
								console.log(statusLine("✓", "Mochi watch:", `${result.snapshot?.nodes.length ?? 0} project node(s) checked`));
							}
						},
						watchController.signal,
					).catch((error: unknown) => {
						if (!watchController.signal.aborted) console.error(`Mochi watch error: ${error instanceof Error ? error.message : String(error)}`);
					});
				} else {
					const paths = await resolveProjectPaths(root);
					void watchProject(
						paths.inputDir,
						paths.outputDir,
						(result) => {
							if (result.diagnostics.length > 0) {
								console.error(errorText("!"), formatDiagnostic(result));
							} else {
								console.log(statusLine("✓", "Mochi watch:", `${result.files.length} UI module(s) checked`));
							}
						},
						watchController.signal,
					).catch((error: unknown) => {
						if (!watchController.signal.aborted) console.error(`Mochi watch error: ${error instanceof Error ? error.message : String(error)}`);
					});
				}
				await new Promise<void>((resolve, reject) => {
					const onError = (error: Error): void => reject(error);
					server.once("error", onError);
					server.listen(34900, "127.0.0.1", () => {
						server.off("error", onError);
						resolve();
					});
				});
				console.log(project.kind === "mochi"
					? statusLine("●", "Mochi project sync server", "protocol v2 · http://127.0.0.1:34900")
					: statusLine("●", "Mochi legacy UI sync server", "protocol v1 · http://127.0.0.1:34900"));
				if (options.live) {
					console.log(statusLine("✓", "Live browser preview ready", BROWSER_PREVIEW_URL));
					openBrowser(BROWSER_PREVIEW_URL);
				}
				const stop = (): void => { watchController.abort(); server.close(); };
				process.once("SIGINT", stop);
				process.once("SIGTERM", stop);
				try {
					await new Promise<void>((resolve, reject) => {
						server.once("close", resolve);
						server.once("error", reject);
					});
				} finally {
					process.off("SIGINT", stop);
					process.off("SIGTERM", stop);
					watchController.abort();
				}
				return 0;
			}
			case "--help":
			case "-h":
			case "help":
				await printHelp();
				return 0;
			default:
				console.error(errorText("!"), `Unknown command "${command}".`);
				await printHelp();
				return 1;
		}
	} catch (error) {
		console.error(errorText("!"), `Error: ${error instanceof Error ? error.message : String(error)}`);
		return 1;
	}
}

async function printHelp(): Promise<void> {
	const color = useColor();
	const packageMetadata = JSON.parse(
		await readFile(new URL("../../package.json", import.meta.url), "utf8"),
	) as { version: string };
	console.log("  __  __            _     _");
	console.log(" |  \\/  | ___   ___| |__ (_)");
	console.log(" | |\\/| |/ _ \\/ __| '_ \\| |");
	console.log(" | |  | | (_) | (__| | | | |");
	console.log(" |_|  |_|\\___/ \\___|_| |_|_|");
	console.log("");
	console.log(accent(`Mochi CLI v${packageMetadata.version}`, color));
	console.log("Roblox UI project tooling for .luml and .luss.");
	console.log("");
	console.log(bold("Usage:", color));
	console.log("  mochi [command] [options]");
	console.log("");
	console.log(bold("Quick start:", color));
	console.log("  mochi init my-game");
	console.log("  cd my-game");
	console.log("  mochi serve");
	console.log("");
	console.log(bold("Commands:", color));
	console.log("  mochi init [directory] [-y|--yes] [--project-name <name>] [--ui-name <name>] [--target <roblox-path>]");
	console.log("  mochi check [project-directory]");
	console.log("  mochi ui-types --json [project-directory]");
	console.log("  mochi build [project-directory] [output-directory]");
	console.log("  mochi watch [project-directory] [output-directory]");
	console.log("  mochi serve [project-directory] [--live]  (opens browser preview for manifest projects)");
	console.log("");
	console.log(muted("Run from a project directory or pass its path. Manifest projects and legacy luml.toml projects are detected automatically.", color));
}

interface InitArguments {
	directory?: string;
	yes: boolean;
	projectName?: string;
	uiName?: string;
	target?: string;
}

interface ResolvedInitOptions {
	directory: string;
	projectName: string;
	uiName: string;
	target: string;
}

function parseInitArguments(args: string[]): InitArguments {
	const parsed: InitArguments = { yes: false };
	for (let index = 0; index < args.length; index += 1) {
		const argument = args[index];
		switch (argument) {
			case "-y":
			case "--yes":
				parsed.yes = true;
				break;
			case "--project-name":
			case "--ui-name":
			case "--target": {
				const value = args[index + 1];
				if (!value || value.startsWith("-")) {
					throw new Error(`Option "${argument}" requires a value.`);
				}
				if (argument === "--project-name") parsed.projectName = value;
				else if (argument === "--ui-name") parsed.uiName = value;
				else parsed.target = value;
				index += 1;
				break;
			}
			default:
				if (argument.startsWith("-")) {
					throw new Error(`Unknown init option "${argument}".`);
				}
				if (parsed.directory) {
					throw new Error("Only one project directory may be provided.");
				}
				parsed.directory = argument;
		}
	}
	return parsed;
}

async function readInitOptions(args: string[]): Promise<ResolvedInitOptions> {
	const parsed = parseInitArguments(args);
	const defaults = {
		directory: parsed.directory ?? ".",
		projectName: parsed.projectName ?? path.basename(path.resolve(parsed.directory ?? ".")),
		uiName: parsed.uiName ?? "HelloWorld",
		target: parsed.target ?? "ReplicatedStorage/MochiUI",
	};
	if (parsed.yes) return defaults;

	if (!process.stdin.isTTY || !process.stdout.isTTY) {
		if (!parsed.directory || !parsed.uiName || !parsed.target) {
			throw new Error('Interactive init requires a terminal. Use "mochi init --yes" for defaults or provide all options.');
		}
		return defaults;
	}

	const prompts = createInterface({ input: process.stdin, output: process.stdout });
	try {
		const directory = parsed.directory ?? ((await prompts.question(`Project directory (${defaults.directory}): `)).trim() || defaults.directory);
		const projectName = parsed.projectName ?? ((await prompts.question(`Project name (${defaults.projectName}): `)).trim() || defaults.projectName);
		const uiName = parsed.uiName ?? ((await prompts.question(`First UI module name (${defaults.uiName}): `)).trim() || defaults.uiName);
		const target = parsed.target ?? ((await prompts.question(`Roblox target (${defaults.target}): `)).trim() || defaults.target);
		return { directory, projectName, uiName, target };
	} finally {
		prompts.close();
	}
}

main().then((exitCode) => {
	process.exitCode = exitCode;
});
