/**
 * @author Cosmic-fi
 * @file src/cli/commands.ts
 * @module Mochi Commands
 * @description Commands implementation for the Mochi Framework.
 * @license MIT
 */

import { randomUUID } from "node:crypto";
import { access, mkdir, readFile, rename, rm, watch, writeFile } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath } from "node:url";

import { compileProject, compileProjectForPreview, type CompileResult, type CompiledFile } from "../compiler.ts";
import { resolveMochiProject, resolveMochiProjectPreview, type ProjectResolution } from "../project-resolver.ts";
import { readMochiProject } from "../project-manifest.ts";
import type { PreviewNode, PreviewUi } from "../preview/model.ts";

export interface ProjectPaths {
	inputDir: string;
	outputDir: string;
	target: string;
}

export type ResolvedProject =
	| { kind: "mochi"; root: string }
	| { kind: "legacy"; paths: ProjectPaths };

export interface UiTypeField {
	name: string;
	type: string;
}

export interface UiTypeModule {
	name: string;
	sourceFile: string;
	fields: UiTypeField[];
	templates: string[];
}

export interface UiTypeCatalog {
	schemaVersion: 1;
	modules: UiTypeModule[];
}

interface UiTypeDiagnostic {
	file: string;
	position: { line: number; column: number };
	message: string;
	suggestedFix: string;
}

async function pathExists(filePath: string): Promise<boolean> {
	try {
		await access(filePath);
		return true;
	} catch (error) {
		if (error instanceof Error && "code" in error && error.code === "ENOENT") {
			return false;
		}
		throw error;
	}
}

export async function resolveProjectMode(root: string): Promise<ResolvedProject> {
	const absoluteRoot = path.resolve(root);
	const manifestPath = path.join(absoluteRoot, "mochi.project.json");
	const legacyConfigPath = path.join(absoluteRoot, "luml.toml");
	const hasManifest = await pathExists(manifestPath);
	const hasLegacyConfig = await pathExists(legacyConfigPath);
	if (hasManifest && hasLegacyConfig) {
		throw new Error('This directory contains both "mochi.project.json" and "luml.toml"; choose one project format.');
	}
	if (hasManifest) {
		return { kind: "mochi", root: absoluteRoot };
	}

	console.warn(
		'Using the legacy UI-only mode from "luml.toml"; migrate to "mochi.project.json" when ready.',
	);
	return { kind: "legacy", paths: await resolveProjectPaths(absoluteRoot) };
}

export async function resolveProjectPaths(root: string, output?: string): Promise<ProjectPaths> {
	const absoluteRoot = path.resolve(root);
	const configPath = path.join(absoluteRoot, "luml.toml");
	let input = "ui";
	let target = "ReplicatedStorage/LumlUI";
	let config: string;
	try {
		config = await readFile(configPath, "utf8");
	} catch (error) {
		if (!(error instanceof Error && "code" in error && error.code === "ENOENT")) {
			throw error;
		}
		config = "";
	}

	const seen = new Set<string>();
	for (const [index, sourceLine] of config.split(/\r?\n/).entries()) {
		const line = sourceLine.trim();
		if (!line || line.startsWith("#")) continue;
		const match = /^(input|target)\s*=\s*"([^"]+)"\s*$/.exec(line);
		if (!match) {
			throw new Error(`${configPath}:${index + 1}: expected input = "ui" or target = "ReplicatedStorage/LumlUI".`);
		}
		if (seen.has(match[1])) {
			throw new Error(`${configPath}:${index + 1}: duplicate "${match[1]}" setting.`);
		}
		seen.add(match[1]);
		if (match[1] === "input") input = match[2];
		if (match[1] === "target") target = match[2];
	}

	if (path.isAbsolute(input)) {
		throw new Error(`${configPath}: input must be a relative path inside the project directory.`);
	}
	const inputDir = path.resolve(absoluteRoot, input);
	const inputRelative = path.relative(absoluteRoot, inputDir);
	if (inputRelative === ".." || inputRelative.startsWith(`..${path.sep}`)) {
		throw new Error(`${configPath}: input must stay inside the project directory.`);
	}
	return {
		inputDir,
		outputDir: path.resolve(absoluteRoot, output ?? "out"),
		target,
	};
}

export async function getUiTypeCatalog(root: string): Promise<{
	catalog?: UiTypeCatalog;
	diagnostics: UiTypeDiagnostic[];
}> {
	const project = await resolveProjectMode(root);
	const legacySourcePrefix = project.kind === "legacy"
		? path.relative(path.resolve(root), project.paths.inputDir).split(path.sep).join("/")
		: undefined;
	const result = project.kind === "mochi"
		? await resolveMochiProjectPreview(project.root)
		: await compileProjectForPreview(project.paths.inputDir);
	if (result.diagnostics.length > 0) {
		return { diagnostics: result.diagnostics };
	}

	return {
		catalog: {
			schemaVersion: 1,
			modules: result.uis.map((ui) => uiTypeModule(ui, legacySourcePrefix)),
		},
		diagnostics: [],
	};
}

function uiTypeModule(ui: PreviewUi, sourcePrefix?: string): UiTypeModule {
	const fields: UiTypeField[] = [{ name: "screen", type: ui.root.className }];
	const collectFields = (node: PreviewNode): void => {
		if (node.id) fields.push({ name: node.id, type: node.className });
		node.children.forEach(collectFields);
	};
	collectFields(ui.root);
	return {
		name: ui.name,
		sourceFile: sourcePrefix ? path.posix.join(sourcePrefix, ui.sourceFile) : ui.sourceFile,
		fields,
		templates: ui.templates,
	};
}

export function formatDiagnostic(result: { diagnostics: readonly UiTypeDiagnostic[] }): string {
	return result.diagnostics
		.map((diagnostic) =>
			`${diagnostic.file}:${diagnostic.position.line}:${diagnostic.position.column} ${diagnostic.message}\n` +
			`  Suggested fix: ${diagnostic.suggestedFix}`,
		)
		.join("\n");
}

export async function checkMochiProject(root: string): Promise<ProjectResolution> {
	return resolveMochiProject(path.resolve(root));
}

export async function buildMochiProject(
	root: string,
	outputDir: string,
): Promise<ProjectResolution> {
	const result = await checkMochiProject(root);
	if (!result.snapshot) return result;

	const manifestResult = await readMochiProject(root);
	if (!manifestResult.manifest) {
		return { diagnostics: manifestResult.diagnostics };
	}
	const uiTargetPrefix = `${manifestResult.manifest.uiTarget}/`;
	const absoluteOutput = path.resolve(outputDir);
	const outputFiles: { path: string; source: string }[] = [
		{
			path: path.join(absoluteOutput, "mochi-sync.json"),
			source: `${JSON.stringify(result.snapshot, null, 2)}\n`,
		},
	];
	for (const node of result.snapshot.nodes) {
		if (node.source === undefined || !node.path.startsWith(uiTargetPrefix)) continue;
		outputFiles.push({
			path: path.resolve(absoluteOutput, ...node.path.split("/")) + ".luau",
			source: node.source,
		});
	}
	for (const file of outputFiles) {
		const relative = path.relative(absoluteOutput, file.path);
		if (relative === ".." || relative.startsWith(`..${path.sep}`) || path.isAbsolute(relative)) {
			throw new Error(`Generated project path "${file.path}" escapes the output directory.`);
		}
	}
	for (const file of outputFiles) {
		await writeGeneratedFile(file.path, file.source);
	}
	return result;
}

async function writeGeneratedFile(destination: string, source: string): Promise<void> {
	await mkdir(path.dirname(destination), { recursive: true });
	const temporary = `${destination}.${process.pid}.${randomUUID()}.tmp`;
	let temporaryExists = false;
	try {
		await writeFile(temporary, source, { encoding: "utf8", flag: "wx" });
		temporaryExists = true;
		await rename(temporary, destination);
		temporaryExists = false;
	} finally {
		if (temporaryExists) await rm(temporary, { force: true });
	}
}

export async function watchMochiProject(
	root: string,
	outputDir: string,
	onBuild: (result: ProjectResolution) => void,
	signal: AbortSignal,
): Promise<void> {
	const absoluteRoot = path.resolve(root);
	const absoluteOutput = path.resolve(outputDir);
	const outputRelative = path.relative(absoluteRoot, absoluteOutput);
	const outputIsNested = outputRelative !== ""
		&& outputRelative !== ".."
		&& !outputRelative.startsWith(`..${path.sep}`)
		&& !path.isAbsolute(outputRelative);
	const watcher = watch(absoluteRoot, { recursive: true, signal });
	const rebuild = async (): Promise<void> => {
		onBuild(await buildMochiProject(absoluteRoot, absoluteOutput));
	};
	try {
		await rebuild();
		for await (const event of watcher) {
			const filename = event.filename?.toString();
			if (filename) {
				const changedPath = path.resolve(absoluteRoot, filename);
				const relativeToOutput = path.relative(absoluteOutput, changedPath);
				const isBuildOutput = outputIsNested && (relativeToOutput === ""
					|| (relativeToOutput !== ".."
						&& !relativeToOutput.startsWith(`..${path.sep}`)
						&& !path.isAbsolute(relativeToOutput)));
				if (isBuildOutput) continue;
				if (filename !== "mochi.project.json" && !/\.(?:luml|luss|luau)$/i.test(filename)) {
					continue;
				}
			}
			await rebuild();
		}
	} catch (error) {
		if (!(signal.aborted && error instanceof Error && error.name === "AbortError")) {
			throw error;
		}
	}
}

export async function checkProject(inputDir: string): Promise<CompileResult> {
	return compileProject(inputDir);
}

export async function buildProject(inputDir: string, outputDir: string): Promise<CompileResult> {
	const result = await compileProject(inputDir);
	if (result.diagnostics.length > 0) return result;

	const runtimePath = fileURLToPath(new URL("../../runtime/MochiRuntime.luau", import.meta.url));
	const runtimeSource = await readFile(runtimePath, "utf8");
	const outputFiles: CompiledFile[] = [
		...result.files,
		{ path: "MochiRuntime", source: runtimeSource },
	];
	const absoluteOutput = path.resolve(outputDir);
	await mkdir(absoluteOutput, { recursive: true });
	for (const file of outputFiles) {
		const destination = path.resolve(absoluteOutput, `${file.path}.luau`);
		const relative = path.relative(absoluteOutput, destination);
		if (relative === ".." || relative.startsWith(`..${path.sep}`) || path.isAbsolute(relative)) {
			throw new Error(`Generated module path "${file.path}" escapes the output directory.`);
		}
		const temporary = `${destination}.${process.pid}.${randomUUID()}.tmp`;
		let temporaryExists = false;
		try {
			await writeFile(temporary, file.source, { encoding: "utf8", flag: "wx" });
			temporaryExists = true;
			await rename(temporary, destination);
			temporaryExists = false;
		} finally {
			if (temporaryExists) await rm(temporary, { force: true });
		}
	}
	return result;
}

export async function watchProject(
	inputDir: string,
	outputDir: string,
	onBuild: (result: CompileResult) => void,
	signal: AbortSignal,
): Promise<void> {
	const watcher = watch(inputDir, { recursive: true, signal });
	const rebuild = async (): Promise<void> => {
		const result = await buildProject(inputDir, outputDir);
		onBuild(result);
	};
	try {
		await rebuild();
		for await (const event of watcher) {
			const filename = event.filename?.toString();
			if (filename && !/\.(?:luml|luss)$/i.test(filename)) continue;
			await rebuild();
		}
	} catch (error) {
		if (!(signal.aborted && error instanceof Error && error.name === "AbortError")) {
			throw error;
		}
	}
}
