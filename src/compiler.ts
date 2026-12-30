import { readFile, readdir } from "node:fs/promises";
import path from "node:path";

import { checkStyles, checkUiTree, resolveRuleValues } from "./checker/index.ts";
import { emitLuau } from "./emitter/luau.ts";
import { createUiIR } from "./ir/index.ts";
import { emitAnimations, extractAnimations, type Animation } from "./animation.ts";
import { emitBackgrounds, extractBackgrounds, type Background } from "./background.ts";
import { expandComponents, scopeStyles } from "./components.ts";
import { parseMarkup, type LumlDiagnostic, type LumlElement } from "./parser/markup.ts";
import { parseStyles, type StyleDeclaration, type StyleRule } from "./parser/style.ts";
import { createPreviewUi, type PreviewCompileResult, type PreviewUi } from "./preview/model.ts";

export interface CompiledFile {
	path: string;
	source: string;
}

export interface CompileResult {
	files: CompiledFile[];
	diagnostics: LumlDiagnostic[];
}

export interface CompileArtifacts extends CompileResult {
	uis: PreviewUi[];
}

export async function compileProject(inputDir: string): Promise<CompileResult> {
	const { files, diagnostics } = await compileProjectArtifacts(inputDir);
	return { files, diagnostics };
}

export async function compileProjectForPreview(inputDir: string): Promise<PreviewCompileResult> {
	const { diagnostics, uis } = await compileProjectArtifacts(inputDir, true);
	return { diagnostics, uis };
}

export async function compileProjectArtifacts(inputDir: string, includePreview = false): Promise<CompileArtifacts> {
	const absoluteInput = path.resolve(inputDir);
	const markupFiles = (await listFiles(absoluteInput))
		.filter((file) => file.endsWith(".luml"))
		.sort((left, right) => left.localeCompare(right));
	const diagnostics: LumlDiagnostic[] = [];
	const files: CompiledFile[] = [];
	const uis: PreviewUi[] = [];
	if (markupFiles.length === 0) {
		return {
			files,
			uis,
			diagnostics: [{
				file: "<input>",
				position: { line: 1, column: 1 },
				message: "No .luml files found in the input directory.",
				suggestedFix: "Create a .luml file in the configured input directory.",
			}],
		};
	}
	const usedModuleNames = new Map<string, string>();

	for (const markupPath of markupFiles) {
		const diagnosticsBeforeFile = diagnostics.length;
		const relativeMarkupPath = path.relative(absoluteInput, markupPath).split(path.sep).join("/");
		const source = await readFile(markupPath, "utf8");
		const parsed = parseMarkup(source, relativeMarkupPath);
		diagnostics.push(...parsed.diagnostics);
		if (!parsed.document) continue;

		const root = parsed.document.root;
		// Component files are compiled where they are imported, not as UIs of their own.
		if (root.tag === "component") continue;
		const expansion = await expandComponents(root, relativeMarkupPath, absoluteInput);
		diagnostics.push(...expansion.diagnostics);
		diagnostics.push(...checkUiTree(root, relativeMarkupPath));
		const moduleName = root.attributes.name ?? "";
		const firstFile = usedModuleNames.get(moduleName);
		if (firstFile) {
			diagnostics.push({
				file: relativeMarkupPath,
				position: root.attributePositions.name ?? root.position,
				message: `Duplicate ui name "${moduleName}" (also declared in "${firstFile}").`,
				suggestedFix: "Give each ui a unique name.",
			});
		} else if (moduleName) {
			usedModuleNames.set(moduleName, relativeMarkupPath);
		}

		const styleRules: StyleRule[] = [];
		const animations: Animation[] = [];
		const backgrounds: Background[] = [];
		const variables: Record<string, StyleDeclaration> = {};
		const links = root.children.filter((child) => child.tag === "link");
		for (const link of links) {
			const href = link.attributes.href;
			if (!href) {
				diagnostics.push({
					file: relativeMarkupPath,
					position: link.position,
					message: "A link requires an href attribute.",
					suggestedFix: 'Add href="theme.luss".',
				});
				continue;
			}
			const linkedPath = path.resolve(absoluteInput, path.dirname(relativeMarkupPath), href);
			const linkRelative = path.relative(absoluteInput, linkedPath);
			if (path.isAbsolute(href) || linkRelative === ".." || linkRelative.startsWith(`..${path.sep}`)) {
				diagnostics.push({
					file: relativeMarkupPath,
					position: link.attributePositions.href ?? link.position,
					message: `Style link "${href}" escapes the configured input directory.`,
					suggestedFix: "Link to a .luss file within the input directory.",
				});
				continue;
			}
			if (!href.endsWith(".luss")) {
				diagnostics.push({
					file: relativeMarkupPath,
					position: link.attributePositions.href ?? link.position,
					message: `Linked style file "${href}" must use the .luss extension.`,
					suggestedFix: "Use a .luss stylesheet.",
				});
				continue;
			}

			const relativeStylePath = path.relative(absoluteInput, linkedPath).split(path.sep).join("/");
			let styleSource: string;
			try {
				styleSource = await readFile(linkedPath, "utf8");
			} catch (error) {
				if (error instanceof Error && "code" in error && error.code === "ENOENT") {
					diagnostics.push({
						file: relativeMarkupPath,
						position: link.attributePositions.href ?? link.position,
						message: `Linked style file "${href}" does not exist.`,
						suggestedFix: "Create the file or correct the href path.",
					});
					continue;
				}
				throw error;
			}
			const images = extractBackgrounds(styleSource, relativeStylePath);
			diagnostics.push(...images.diagnostics);
			backgrounds.push(...images.backgrounds);
			const extracted = extractAnimations(images.source, relativeStylePath);
			diagnostics.push(...extracted.diagnostics);
			animations.push(...extracted.animations);
			const styleParseResult = parseStyles(extracted.source, relativeStylePath);
			diagnostics.push(...styleParseResult.diagnostics);
			if (!styleParseResult.styleSheet) continue;
			Object.assign(variables, styleParseResult.styleSheet.variables);
			styleRules.push(...styleParseResult.styleSheet.rules);
		}

		for (const style of expansion.styles) {
			let styleSource: string;
			try {
				styleSource = await readFile(path.join(absoluteInput, style.file), "utf8");
			} catch {
				diagnostics.push({ file: style.file, position: { line: 1, column: 1 }, message: "Component stylesheet does not exist.", suggestedFix: "Create it or fix the href." });
				continue;
			}
			const images = extractBackgrounds(scopeStyles(styleSource, style.scope), style.file);
			diagnostics.push(...images.diagnostics);
			backgrounds.push(...images.backgrounds);
			const extracted = extractAnimations(images.source, style.file);
			diagnostics.push(...extracted.diagnostics);
			animations.push(...extracted.animations);
			const result = parseStyles(extracted.source, style.file);
			diagnostics.push(...result.diagnostics);
			if (!result.styleSheet) continue;
			Object.assign(variables, result.styleSheet.variables);
			styleRules.push(...result.styleSheet.rules);
		}

		const checkedStyles = { rules: styleRules, variables };
		const styleFile = links[0]?.attributes.href
			? path.relative(absoluteInput, path.resolve(absoluteInput, path.dirname(relativeMarkupPath), links[0].attributes.href)).split(path.sep).join("/")
			: relativeMarkupPath;
		diagnostics.push(...checkStyles(checkedStyles, styleFile, root));
		// The image is layered inside the element, which only works for these tags.
		const supported = ["frame", "canvas", "button", "text"];
		const checkBackgrounds = (element: LumlElement) => {
			const classes = (element.attributes.class ?? "").split(/\s+/);
			if (!supported.includes(element.tag) && backgrounds.some((item) => classes.includes(item.className))) {
				diagnostics.push({ file: relativeMarkupPath, position: element.position, message: `background-image is not supported on <${element.tag}>.`, suggestedFix: `Use it on ${supported.join(", ")}.` });
			}
			element.children.forEach(checkBackgrounds);
		};
		checkBackgrounds(root);
		if (diagnostics.length > diagnosticsBeforeFile) {
			continue;
		}

		const resolvedRules = styleRules.map((rule) => ({
			...rule,
			declarations: resolveRuleValues(rule, variables, styleFile).map(({ declaration, value }) => ({
				...declaration,
				value,
			})),
		}));
		const ir = createUiIR(moduleName, root, resolvedRules);
		const luau = emitLuau(ir).replace("\treturn handle\n", () => `${emitBackgrounds(backgrounds)}${emitAnimations(animations)}\treturn handle\n`);
		files.push({ path: moduleName, source: luau });
		if (includePreview) uis.push(createPreviewUi(ir, relativeMarkupPath, backgrounds));
	}

	return {
		files: diagnostics.length > 0 ? [] : files.sort((left, right) => left.path.localeCompare(right.path)),
		uis: diagnostics.length > 0 ? [] : uis.sort((left, right) => left.name.localeCompare(right.name)),
		diagnostics,
	};
}

async function listFiles(directory: string): Promise<string[]> {
	const entries = await readdir(directory, { withFileTypes: true });
	const results: string[] = [];
	for (const entry of entries) {
		const fullPath = path.join(directory, entry.name);
		if (entry.isDirectory()) {
			results.push(...await listFiles(fullPath));
		} else if (entry.isFile()) {
			results.push(fullPath);
		}
	}
	return results;
}
