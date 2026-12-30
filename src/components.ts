/**
 * @author Cosmic-fi
 * @file src/components.ts
 * @module Mochi Components
 * @description Components implementation for the Mochi Framework.
 * @license MIT
 */

import { readFile } from "node:fs/promises";
import path from "node:path";
import { parseMarkup, type LumlDiagnostic, type LumlElement } from "./parser/markup.ts";

export interface ComponentStyle {
	file: string;
	scope: string;
}

interface Definition {
	name: string;
	file: string;
	root: LumlElement;
}

type PropType = "string" | "number" | "boolean";
interface Prop {
	type: PropType;
	fallback?: string;
}

/**
 * Parses a component prop declaration list.
 *
 * @param source - Comma-separated declarations such as `title: string`.
 * @param fail - Callback used to report malformed declarations.
 * @returns Parsed prop names, types, and optional fallback values.
 */
function parseProps(source: string, fail: (message: string) => void): Map<string, Prop> {
	const props = new Map<string, Prop>();
	for (const part of source.split(",").map((item) => item.trim()).filter(Boolean)) {
		const match = part.match(/^([A-Za-z_]\w*)\s*:\s*(string|number|boolean)\s*(?:=\s*(.*))?$/);
		if (!match) {
			fail(`Invalid prop "${part}". Write name: string, number or boolean, with an optional = default.`);
			continue;
		}
		props.set(match[1], { type: match[2] as PropType, fallback: match[3]?.replace(/^(['"])(.*)\1$/, "$2") });
	}
	return props;
}

/**
 * Expands component usages into ordinary UI elements.
 *
 * @param root - UI tree that may contain component usages.
 * @param file - Source file containing the UI tree.
 * @param inputDir - Project input directory used to resolve component imports.
 * @returns Expanded styles and diagnostics from component resolution.
 * @remarks Expansion runs before later compiler stages so they operate on
 * concrete UI elements only.
 */
export async function expandComponents(
	root: LumlElement,
	file: string,
	inputDir: string,
): Promise<{ styles: ComponentStyle[]; diagnostics: LumlDiagnostic[] }> {
	const diagnostics: LumlDiagnostic[] = [];
	const styles = new Map<string, ComponentStyle>();

	const report = (at: string, element: LumlElement, message: string) => {
		diagnostics.push({ file: at, position: element.position, message, suggestedFix: "Check the component and its usage." });
	};
	const resolve = (from: string, target: string) => {
		const relative = path.relative(inputDir, path.resolve(inputDir, path.dirname(from), target));
		return relative.startsWith("..") || path.isAbsolute(relative) ? null : relative.split(path.sep).join("/");
	};

	async function imports(element: LumlElement, from: string, stack: string[]): Promise<Map<string, Definition>> {
		const found = new Map<string, Definition>();
		for (const child of element.children.filter((item) => item.tag === "import")) {
			const { name, from: target } = child.attributes;
			const resolved = target ? resolve(from, target) : null;
			if (!name || !/^[A-Z]\w*$/.test(name) || !resolved) {
				report(from, child, 'An import needs a capitalized name and a from="./File.luml" inside the input directory.');
				continue;
			}
			let source: string;
			try {
				source = await readFile(path.join(inputDir, resolved), "utf8");
			} catch {
				report(from, child, `Imported component file "${target}" could not be read.`);
				continue;
			}
			const parsed = parseMarkup(source, resolved);
			diagnostics.push(...parsed.diagnostics);
			if (!parsed.document) continue;
			const definition = parsed.document.root;
			if (definition.tag !== "component" || definition.attributes.name !== name) {
				report(from, child, `"${target}" must have <component name="${name}"> as its root.`);
				continue;
			}
			found.set(name, { name, file: resolved, root: definition });
		}
		return found;
	}

	async function expand(element: LumlElement, at: string, scope: Map<string, Definition>, stack: string[]): Promise<LumlElement[]> {
		const children: LumlElement[] = [];
		for (const child of element.children) {
			if (child.tag === "import") continue;
			children.push(...await expand(child, at, scope, stack));
		}
		if (!element.component) return [{ ...element, children }];

		const definition = scope.get(element.component);
		if (!definition) {
			report(at, element, `Unknown component "${element.component}". Add an <import> for it.`);
			return [];
		}
		if (stack.includes(definition.file)) {
			report(at, element, `Component "${definition.name}" includes itself.`);
			return [];
		}

		const fail = (message: string) => report(definition.file, definition.root, message);
		const props = parseProps(definition.root.attributes.props ?? "", fail);
		const { id, class: extraClass, ...given } = element.attributes;
		const values = new Map<string, string>();
		for (const key of Object.keys(given)) {
			if (!props.has(key)) report(at, element, `"${definition.name}" has no prop named "${key}".`);
		}
		for (const [key, prop] of props) {
			const value = given[key] ?? prop.fallback;
			if (value === undefined) {
				report(at, element, `"${definition.name}" requires the prop "${key}".`);
				continue;
			}
			const dynamic = value.includes("{");
			if (!dynamic && ((prop.type === "number" && !Number.isFinite(Number(value || "x"))) || (prop.type === "boolean" && !["true", "false"].includes(value)))) {
				report(at, element, `Prop "${key}" of "${definition.name}" must be a ${prop.type}.`);
			}
			values.set(key, value);
		}

		for (const link of definition.root.children.filter((item) => item.tag === "link")) {
			const resolved = link.attributes.href ? resolve(definition.file, link.attributes.href) : null;
			if (!resolved?.endsWith(".luss")) fail("A component link needs a .luss href inside the input directory.");
			else styles.set(`${definition.name}:${resolved}`, { file: resolved, scope: definition.name });
		}
		const bodies = definition.root.children.filter((item) => item.tag !== "link" && item.tag !== "import");
		if (bodies.length !== 1 || bodies[0].tag === "slot") {
			fail(`Component "${definition.name}" must contain exactly one root element.`);
			return [];
		}

		const fill = (text: string) => text.replace(/\{([A-Za-z_]\w*)\}/g, (all, key) => values.get(key) ?? all);
		const instantiate = (node: LumlElement, isRoot: boolean): LumlElement => {
			const attributes = Object.fromEntries(Object.entries(node.attributes).map(([key, value]) => [key, fill(value)]));
			if (attributes.class) {
				attributes.class = attributes.class.split(/\s+/).map((name) => `${definition.name}-${name}`).join(" ");
			}
			if (isRoot) {
				if (extraClass) attributes.class = [attributes.class, extraClass].filter(Boolean).join(" ");
				if (id) attributes.id = id;
				else delete attributes.id;
			} else if (attributes.id) {
				if (id) attributes.id = `${id}_${attributes.id}`;
				else delete attributes.id;
			}
			return {
				...node,
				attributes,
				text: node.text === null ? null : fill(node.text),
				children: node.children.map((item) => instantiate(item, false)),
			};
		};

		const inner = await imports(definition.root, definition.file, stack);
		const [body] = await expand(instantiate(bodies[0], true), definition.file, inner, [...stack, definition.file]);
		if (!body) return [];
		const insert = (node: LumlElement): LumlElement => ({
			...node,
			children: node.children.flatMap((item) => (item.tag === "slot" ? children : [insert(item)])),
		});
		return [insert(body)];
	}

	const scope = await imports(root, file, []);
	const [expanded] = await expand(root, file, scope, []);
	root.children = expanded.children;
	return { styles: [...styles.values()], diagnostics };
}

/**
 * Scopes component class selectors to prevent style leakage.
 *
 * @param source - Component stylesheet source.
 * @param scope - Unique component scope prefix.
 * @returns A stylesheet whose class selectors are scoped to the component.
 */
export function scopeStyles(source: string, scope: string): string {
	return source.replace(/(^|\})([^{}]*)\{/g, (_all, end: string, selector: string) =>
		`${end}${selector.replace(/(?<![\w-])\.([A-Za-z_][\w-]*)|(?<=[\w-])\.([A-Za-z_][\w-]*)/g, (_m, a, b) => `.${scope}-${a ?? b}`)}{`);
}
