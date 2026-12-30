/**
 * @author Cosmic-fi
 * @file src/project-resolver.ts
 * @module Mochi Project Resolver
 * @description Project Resolver implementation for the Mochi Framework.
 * @license MIT
 */

import { lstat, readFile, readdir } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath } from "node:url";

import { compileProjectArtifacts } from "./compiler.ts";
import { isRobloxServiceName, readMochiProject } from "./project-manifest.ts";
import type { PreviewUi } from "./preview/model.ts";
import type {
	ProjectDiagnostic,
	ProjectNodeDefinition,
	RobloxPropertyValue,
} from "./project-manifest.ts";

export interface ProjectSyncNode {
	path: string;
	className: string;
	properties: Record<string, RobloxPropertyValue>;
	source?: string;
}

export interface ProjectSnapshot {
	projectId: string;
	projectName: string;
	nodes: ProjectSyncNode[];
}

export interface ProjectResolution {
	snapshot?: ProjectSnapshot;
	diagnostics: ProjectDiagnostic[];
}

export interface MochiPreviewResolution extends ProjectResolution {
	uis: PreviewUi[];
}

function isErrorCode(error: unknown, code: string): boolean {
	return typeof error === "object"
		&& error !== null
		&& "code" in error
		&& error.code === code;
}

function isWithinRoot(root: string, target: string): boolean {
	const relative = path.relative(root, target);
	return relative !== ".."
		&& !relative.startsWith(`..${path.sep}`)
		&& !path.isAbsolute(relative);
}

function toSourcePath(root: string, absolutePath: string): string {
	return path.relative(root, absolutePath).split(path.sep).join("/");
}

function joinRobloxPath(parent: string, child: string): string {
	return parent ? `${parent}/${child}` : child;
}

function comparePath(left: string, right: string): number {
	return left < right ? -1 : left > right ? 1 : 0;
}

function makeDiagnostic(file: string, message: string, suggestedFix: string): ProjectDiagnostic {
	return {
		file,
		position: { line: 1, column: 1 },
		message,
		suggestedFix,
	};
}

function getScriptDetails(fileName: string): { name: string; className: string } | undefined {
	if (fileName.endsWith(".server.luau")) {
		return { name: fileName.slice(0, -".server.luau".length), className: "Script" };
	}
	if (fileName.endsWith(".client.luau")) {
		return { name: fileName.slice(0, -".client.luau".length), className: "LocalScript" };
	}
	if (fileName.endsWith(".luau")) {
		return { name: fileName.slice(0, -".luau".length), className: "ModuleScript" };
	}
	return undefined;
}

function isDescendantSourcePath(parent: string, child: string): boolean {
	return child.startsWith(`${parent}/`);
}

const NATIVE_STARTER_PLAYER_CONTAINERS = new Set([
	"StarterPlayer/StarterPlayerScripts",
	"StarterPlayer/StarterCharacterScripts",
]);

export async function resolveMochiProject(root: string): Promise<ProjectResolution> {
	const { uis: _uis, ...resolution } = await resolveMochiProjectInternal(root, false);
	return resolution;
}

export async function resolveMochiProjectPreview(root: string): Promise<MochiPreviewResolution> {
	const resolution = await resolveMochiProjectInternal(root, true);
	return { ...resolution, uis: resolution.uis ?? [] };
}

async function resolveMochiProjectInternal(
	root: string,
	includePreview: boolean,
): Promise<ProjectResolution & { uis?: PreviewUi[] }> {
	const manifestResult = await readMochiProject(root);
	if (!manifestResult.manifest) {
		return { diagnostics: manifestResult.diagnostics };
	}

	const projectRoot = path.resolve(root);
	const manifest = manifestResult.manifest;
	const nodes = new Map<string, ProjectSyncNode>();
	const diagnostics: ProjectDiagnostic[] = [];
	const uiInputRoots = new Set<string>();
	const visitedSourcePaths = new Set<string>();
	if (Object.keys(manifest.tree.properties).length > 0) {
		return {
			diagnostics: [makeDiagnostic(
				"mochi.project.json",
				"DataModel root properties cannot be represented in a project snapshot.",
				"Move supported properties onto a service or another mapped instance.",
			)],
		};
	}

	function addNode(node: ProjectSyncNode, sourceFile = "mochi.project.json"): void {
		if (nodes.has(node.path)) {
			diagnostics.push(makeDiagnostic(
				sourceFile,
				`Roblox path collision: multiple project sources resolve to "${node.path}".`,
				"Rename one source or choose a different project mapping or uiTarget.",
			));
			return;
		}
		nodes.set(node.path, node);
	}

	async function findDirectory(
		sourcePath: string,
		required: boolean,
	): Promise<string | undefined> {
		const absolutePath = path.resolve(projectRoot, ...sourcePath.split("/"));
		if (!isWithinRoot(projectRoot, absolutePath)) {
			diagnostics.push(makeDiagnostic(
				"mochi.project.json",
				`Mapped source path "${sourcePath}" escapes the project root.`,
				"Use a project-relative path that stays inside the project root.",
			));
			return undefined;
		}

		let currentPath = projectRoot;
		for (const segment of sourcePath.split("/")) {
			currentPath = path.join(currentPath, segment);
			let info: Awaited<ReturnType<typeof lstat>>;
			try {
				info = await lstat(currentPath);
			} catch (error) {
				if (isErrorCode(error, "ENOENT")) {
					if (required) {
						diagnostics.push(makeDiagnostic(
							sourcePath,
							`Mapped source directory "${sourcePath}" does not exist.`,
							"Create the directory or correct the $path in mochi.project.json.",
						));
					}
					return undefined;
				}
				throw error;
			}
			if (info.isSymbolicLink()) {
				diagnostics.push(makeDiagnostic(
					toSourcePath(projectRoot, currentPath),
					"Mapped source paths cannot contain symbolic links.",
					"Replace the symbolic link with a directory inside the project.",
				));
				return undefined;
			}
			if (!info.isDirectory()) {
				diagnostics.push(makeDiagnostic(
					sourcePath,
					`Mapped source path "${sourcePath}" is not a directory.`,
					"Map a directory with $path or correct the source path.",
				));
				return undefined;
			}
		}
		return absolutePath;
	}

	async function mapDirectoryContents(
		absoluteDirectory: string,
		sourceRelative: string,
		robloxPath: string,
		explicitChildren: Map<string, ProjectNodeDefinition>,
	): Promise<void> {
		if (visitedSourcePaths.has(sourceRelative)) {
			diagnostics.push(makeDiagnostic(
				sourceRelative,
				`Source directory "${sourceRelative}" is mapped more than once.`,
				"Give each source directory a single project mapping.",
			));
			return;
		}
		visitedSourcePaths.add(sourceRelative);

		const entries = await readdir(absoluteDirectory, { withFileTypes: true });
		entries.sort((left, right) => comparePath(left.name, right.name));
		const entrypointName = robloxPath === "StarterPlayer/StarterPlayerScripts"
			? "init.client.luau"
			: robloxPath === "ServerScriptService"
				? "init.server.luau"
				: undefined;
		const hasInitEntrypoint = entrypointName !== undefined
			&& entries.some((entry) => entry.isFile() && entry.name === entrypointName);
		for (const entry of entries) {
			const entryRelative = `${sourceRelative}/${entry.name}`;
			const entryAbsolute = path.join(absoluteDirectory, entry.name);
			if (entry.isSymbolicLink()) {
				diagnostics.push(makeDiagnostic(
					entryRelative,
					"Symbolic links are not supported in mapped source directories.",
					"Replace the symbolic link with a source file or directory inside the project.",
				));
				continue;
			}

			const declaredChild = explicitChildren.get(entry.name);
			if (entry.isDirectory() && declaredChild) {
				const expectedPath = `${sourceRelative}/${entry.name}`;
				if (declaredChild.sourcePath && declaredChild.sourcePath !== expectedPath) {
					diagnostics.push(makeDiagnostic(
						entryRelative,
						`Directory "${entryRelative}" conflicts with the declared source path "${declaredChild.sourcePath}".`,
						"Use the matching directory path or remove the conflicting source directory.",
					));
				}
				continue;
			}

			if (entry.isDirectory()) {
				const childPath = joinRobloxPath(robloxPath, entry.name);
				if (!NATIVE_STARTER_PLAYER_CONTAINERS.has(childPath)) {
					addNode({ path: childPath, className: "Folder", properties: {} }, entryRelative);
				}
				await mapDirectoryContents(entryAbsolute, entryRelative, childPath, new Map());
				continue;
			}

			if (!entry.isFile()) {
				diagnostics.push(makeDiagnostic(
					entryRelative,
					`Unsupported filesystem entry "${entry.name}".`,
					"Use a directory, .luau script, .luml markup file, or .luss stylesheet.",
				));
				continue;
			}

			if (entry.name.endsWith(".luml")) {
				uiInputRoots.add(sourceRelative);
				continue;
			}
			if (entry.name.endsWith(".luss")) {
				continue;
			}

			const script = getScriptDetails(entry.name);
			if (!script || !script.name || script.name === "." || script.name === "..") {
				const invalidSegment = script?.name === "." || script?.name === "..";
				diagnostics.push(makeDiagnostic(
					entryRelative,
					invalidSegment
						? `Luau source file "${entry.name}" resolves to invalid path segment "${script.name}".`
						: `Unsupported source file "${entry.name}".`,
					invalidSegment
						? "Rename the file so its Luau instance name is not a dot segment."
						: "Use .server.luau, .client.luau, .luau, .luml, or .luss.",
				));
				continue;
			}

			const source = await readFile(entryAbsolute, "utf8");
			const scriptParentPath = hasInitEntrypoint && script.className === "ModuleScript"
				? joinRobloxPath(robloxPath, "init")
				: robloxPath;
			addNode({
				path: joinRobloxPath(scriptParentPath, script.name),
				className: script.className,
				properties: {},
				source,
			}, entryRelative);
		}
	}

	async function resolveDeclaredNode(
		node: ProjectNodeDefinition,
		parentRobloxPath: string,
		parentSourcePath?: string,
	): Promise<void> {
		if (parentRobloxPath === "" && Object.keys(node.properties).length > 0) {
			diagnostics.push(makeDiagnostic(
				"mochi.project.json",
				`Service root "${node.name}" cannot have properties in a project snapshot.`,
				"Move supported properties onto a child instance beneath the service.",
			));
			return;
		}

		const robloxPath = joinRobloxPath(parentRobloxPath, node.name);
		const isNativeContainer = NATIVE_STARTER_PLAYER_CONTAINERS.has(robloxPath);
		if (isNativeContainer) {
			if (node.className !== "Folder" || Object.keys(node.properties).length > 0) {
				diagnostics.push(makeDiagnostic(
					"mochi.project.json",
					`Native container "${robloxPath}" cannot have a class override or properties.`,
					"Map source files beneath the native container without changing the container itself.",
				));
				return;
			}
		} else {
			addNode({
				path: robloxPath,
				className: node.className,
				properties: node.properties,
			});
		}

		const sourcePath = node.sourcePath
			?? (parentSourcePath ? `${parentSourcePath}/${node.name}` : undefined);
		let absoluteDirectory: string | undefined;
		if (node.sourcePath && sourcePath) {
			absoluteDirectory = await findDirectory(sourcePath, true);
		} else if (sourcePath) {
			absoluteDirectory = await findDirectory(sourcePath, false);
		}

		if (absoluteDirectory && sourcePath) {
			await mapDirectoryContents(
				absoluteDirectory,
				sourcePath,
				robloxPath,
				new Map(node.children.map((child) => [child.name, child])),
			);
		}

		for (const child of node.children) {
			await resolveDeclaredNode(child, robloxPath, absoluteDirectory ? sourcePath : undefined);
		}
	}

	for (const child of manifest.tree.children) {
		if (!isRobloxServiceName(child.name) || child.className !== child.name) {
			diagnostics.push(makeDiagnostic(
				"mochi.project.json",
				`Root node "${child.name}" must name a Roblox service and use its service class.`,
				"Place folders beneath a service such as ReplicatedStorage or ServerScriptService.",
			));
			continue;
		}
		await resolveDeclaredNode(child, "");
	}

	if (diagnostics.length > 0) {
		return { diagnostics };
	}

	const targetSegments = manifest.uiTarget.split("/");
	if (!isRobloxServiceName(targetSegments[0])) {
		return {
			diagnostics: [makeDiagnostic(
				"mochi.project.json",
				`uiTarget "${manifest.uiTarget}" must begin with a Roblox service name.`,
				"Use a target such as ReplicatedStorage/MochiUI.",
			)],
		};
	}

	if (uiInputRoots.size > 0) {
		let targetPath = "";
		for (const [index, segment] of targetSegments.entries()) {
			targetPath = joinRobloxPath(targetPath, segment);
			if (!nodes.has(targetPath)) {
				addNode({
					path: targetPath,
					className: index === 0 ? segment : "Folder",
					properties: {},
				});
			}
		}
	}
	if (diagnostics.length > 0) {
		return { diagnostics };
	}

	const compileRoots = [...uiInputRoots]
		.filter((candidate) => ![...uiInputRoots].some((other) =>
			other !== candidate && isDescendantSourcePath(other, candidate)))
		.sort(comparePath);
	const compiledFiles: { path: string; source: string }[] = [];
	const previewUis: PreviewUi[] = [];
	for (const sourceRoot of compileRoots) {
		const inputDirectory = path.resolve(projectRoot, ...sourceRoot.split("/"));
		const compilation = await compileProjectArtifacts(inputDirectory, includePreview);
		for (const item of compilation.diagnostics) {
			const file = item.file === "<input>" ? sourceRoot : `${sourceRoot}/${item.file}`;
			diagnostics.push({ ...item, file });
		}
		compiledFiles.push(...compilation.files);
		previewUis.push(...compilation.uis.map((ui) => ({
			...ui,
			sourceFile: `${sourceRoot}/${ui.sourceFile}`,
		})));
	}
	if (diagnostics.length > 0) {
		return { diagnostics };
	}

	if (uiInputRoots.size > 0) {
		const runtimePath = fileURLToPath(new URL("../runtime/MochiRuntime.luau", import.meta.url));
		const runtimeSource = await readFile(runtimePath, "utf8");
		compiledFiles.push({ path: "MochiRuntime", source: runtimeSource });

		for (const file of compiledFiles) {
			addNode({
				path: joinRobloxPath(manifest.uiTarget, file.path),
				className: "ModuleScript",
				properties: {},
				source: file.source,
			});
		}
	}
	if (diagnostics.length > 0) {
		return { diagnostics };
	}

	const resolution: ProjectResolution = {
		snapshot: {
			projectId: manifest.id,
			projectName: manifest.name,
			nodes: [...nodes.values()].sort((left, right) => comparePath(left.path, right.path)),
		},
		diagnostics: [],
	};
	return includePreview ? { ...resolution, uis: previewUis.sort((left, right) => left.name.localeCompare(right.name)) } : resolution;
}
