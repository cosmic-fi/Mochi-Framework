/**
 * @author Cosmic-fi
 * @file src/index.ts
 * @module Mochi Index
 * @description Index implementation for the Mochi Framework.
 * @license MIT
 */

export { initProject, type InitProjectOptions } from "./project.ts";
export {
	buildMochiProject,
	checkMochiProject,
	resolveProjectMode,
	watchMochiProject,
	type ProjectPaths,
	type ResolvedProject,
} from "./cli/commands.ts";
export {
	readMochiProject,
	type ManifestResult,
	type MochiProjectManifest,
	type ProjectDiagnostic,
	type ProjectNodeDefinition,
	type RobloxPropertyValue,
} from "./project-manifest.ts";
export {
	resolveMochiProject,
	type ProjectResolution,
	type ProjectSnapshot,
	type ProjectSyncNode,
} from "./project-resolver.ts";
export {
	parseMarkup,
	type LumlTag,
	type LumlDiagnostic,
	type LumlDocument,
	type LumlElement,
	type LumlPosition,
	type ParseResult,
} from "./parser/markup.ts";
export { parseStyles, type StyleDeclaration, type StyleRule, type StyleSheet } from "./parser/style.ts";
export { compileProject, type CompileResult, type CompiledFile } from "./compiler.ts";
export { createSyncServer, type SyncServerOptions } from "./server/server.ts";
export {
	createProjectSyncServer,
	type ProjectSyncServerOptions,
} from "./server/project-server.ts";
