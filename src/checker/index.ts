/**
 * @author Cosmic-fi
 * @file src/checker/index.ts
 * @module Mochi Index
 * @description Index implementation for the Mochi Framework.
 * @license MIT
 */

import type { LumlDiagnostic, LumlElement } from "../parser/markup.ts";
import type { StyleDeclaration, StyleSheet, StyleRule } from "../parser/style.ts";
import { parseLinearGradient, parseMochiColor } from "../color.ts";

const TAGS = new Set(["ui", "frame", "scroll", "text", "button", "input", "image", "canvas", "viewport", "video", "billboard", "surface", "grid", "table", "pages", "corner", "stroke", "gradient", "padding", "aspect-ratio", "size-constraint", "text-size-constraint", "flex-item", "property"]);
const STYLE_PROPERTIES = new Set([
	"width", "height", "min-width", "max-width", "min-height", "max-height",
	"display", "flex-direction", "flex-grow", "flex-shrink", "flex-basis",
	"align-self", "order", "gap", "justify-content", "align-items", "position",
	"left", "right", "top", "bottom", "margin", "margin-top", "margin-right",
	"margin-bottom", "margin-left", "padding", "padding-top", "padding-right",
	"padding-bottom", "padding-left", "border-radius", "border", "background",
	"color", "font-size", "font-family", "overflow", "place-content", "place-items", "place-self", "box-shadow",
]);

const FLEX_CONTAINER_PROPERTIES = new Set([
	"flex-direction", "gap", "justify-content", "align-items", "place-content", "place-items",
]);
const FLEX_ITEM_PROPERTIES = new Set([
	"order", "flex-grow", "flex-shrink", "flex-basis", "align-self",
	"margin", "margin-top", "margin-right", "margin-bottom", "margin-left", "place-self",
]);
const MARGIN_PROPERTIES = new Set([
	"margin", "margin-top", "margin-right", "margin-bottom", "margin-left",
]);
const GUI_OBJECT_ONLY_PROPERTIES = new Set([
	"width", "height", "min-width", "max-width", "min-height", "max-height",
	"position", "left", "right", "top", "bottom", "gap", "flex-direction",
	"justify-content", "align-items", "flex-grow", "flex-shrink", "flex-basis",
	"align-self", "order", "margin", "margin-top", "margin-right",
	"margin-bottom", "margin-left", "padding", "padding-top", "padding-right",
	"padding-bottom", "padding-left", "border-radius", "border", "background",
]);
const STRUCTURAL_PROPERTIES = new Set([
	"width", "height", "min-width", "max-width", "min-height", "max-height",
	"display", "flex-direction", "flex-grow", "flex-shrink", "flex-basis",
	"align-self", "order", "gap", "justify-content", "align-items", "position",
	"place-content", "place-items", "place-self",
	"left", "right", "top", "bottom", "margin", "margin-top", "margin-right",
	"margin-bottom", "margin-left", "padding", "padding-top", "padding-right",
	"padding-bottom", "padding-left",
]);

export interface CheckedStyles {
	rules: StyleRule[];
	variables: Record<string, StyleDeclaration>;
}

export function checkUiTree(root: LumlElement, file: string): LumlDiagnostic[] {
	const diagnostics: LumlDiagnostic[] = [];
	const moduleName = root.attributes.name;
	if (!moduleName || !/^[A-Za-z_][A-Za-z0-9_]*$/.test(moduleName)) {
		diagnostics.push({
			file,
			position: root.attributePositions.name ?? root.position,
			message: "The ui name must be a valid Luau module identifier.",
			suggestedFix: 'Use a name such as name="Shop".',
		});
	} else if (moduleName === "MochiRuntime") {
		diagnostics.push({
			file,
			position: root.attributePositions.name ?? root.position,
			message: 'The ui name "MochiRuntime" is reserved for the Mochi runtime.',
			suggestedFix: 'Use a different name such as name="Shop".',
		});
	}

	const templateNames = new Set<string>();
	const visit = (element: LumlElement, inTemplate: boolean): void => {
		if (element.tag === "property") {
			const name = element.attributes.name;
			const type = element.attributes.type;
			if (!name || !/^[A-Za-z_][A-Za-z0-9]*$/.test(name)) {
				diagnostics.push({
					file,
					position: element.attributePositions.name ?? element.position,
					message: "An advanced property requires a valid Roblox property name.",
					suggestedFix: "Use name=\"Enabled\" or another writable PascalCase Roblox property name.",
				});
			}
			if (!["boolean", "number", "string", "enum", "color", "instance"].includes(type ?? "")) {
				diagnostics.push({
					file,
					position: element.attributePositions.type ?? element.position,
					message: "An advanced property requires a supported type.",
					suggestedFix: "Use boolean, number, string, enum, color, or instance.",
				});
			}
		}
		if (element.tag === "link" && element !== root.children.find((child) => child === element)) {
			diagnostics.push({
				file,
				position: element.position,
				message: "A link must be a direct child of the ui element.",
				suggestedFix: "Move the link directly inside <ui>.",
			});
		}
		if (element.tag === "template") {
			const name = element.attributes.name;
			if (!name || !/^[A-Za-z_][A-Za-z0-9_]*$/.test(name)) {
				diagnostics.push({
					file,
					position: element.attributePositions.name ?? element.position,
					message: "A template name must be a valid Luau identifier.",
					suggestedFix: 'Use a name such as name="ItemCard".',
				});
			} else if (templateNames.has(name)) {
				diagnostics.push({
					file,
					position: element.attributePositions.name,
					message: `Duplicate template name "${name}".`,
					suggestedFix: "Rename this template.",
				});
			} else {
				templateNames.add(name);
			}
			if (element.children.length !== 1) {
				diagnostics.push({
					file,
					position: element.position,
					message: "A template must contain exactly one root element.",
					suggestedFix: "Wrap the template contents in one <frame> or other UI element.",
				});
			}
		}
		if (inTemplate && element.attributes.id) {
			diagnostics.push({
				file,
				position: element.attributePositions.id,
				message: "Elements inside a template cannot have ids.",
				suggestedFix: "Use a class to select template instances.",
			});
		}
		if (element.tag === "button" && element.text?.trim() && element.children.length > 0) {
			diagnostics.push({
				file,
				position: element.position,
				message: "A button cannot contain both text and child elements.",
				suggestedFix: "Use plain button text or move the text into a child element.",
			});
		}
		if ((element.tag === "image" || element.tag === "video") && !element.attributes.src) {
			diagnostics.push({
				file,
				position: element.position,
				message: `A ${element.tag} requires a src attribute.`,
				suggestedFix: 'Add src="rbxassetid://..." or the appropriate asset URI.',
			});
		}
		if ((element.tag === "billboard" || element.tag === "surface") && !element.attributes.adornee) {
			diagnostics.push({
				file,
				position: element.position,
				message: `A ${element.tag} requires an adornee binding.`,
				suggestedFix: 'Add adornee="workspace.InstanceName" or another Mochi-supported instance path.',
			});
		}
		for (const [attribute, value] of Object.entries(element.attributes)) {
			if (attribute === "id" && !/^[A-Za-z_][A-Za-z0-9_]*$/.test(value)) {
				diagnostics.push({
					file,
					position: element.attributePositions.id,
					message: `Id "${value}" is not a valid Luau identifier.`,
					suggestedFix: "Use only letters, numbers, and underscores; do not start with a number.",
				});
			}
			if (attribute === "class") {
				for (const className of value.trim().split(/\s+/).filter(Boolean)) {
					if (!/^[A-Za-z_][A-Za-z0-9_-]*$/.test(className)) {
						diagnostics.push({
							file,
							position: element.attributePositions.class,
							message: `Class "${className}" is not a valid Roblox style tag.`,
							suggestedFix: "Use letters, numbers, underscores, or hyphens.",
						});
					}
				}
			}
			const attributeError = validateMarkupAttribute(attribute, value);
			if (attributeError) {
				diagnostics.push({
					file,
					position: element.attributePositions[attribute] ?? element.position,
					message: `Invalid value "${value}" for "${attribute}".`,
					suggestedFix: attributeError,
				});
			}
			if (attribute === "src" || element.tag === "text" || element.tag === "button") {
				validatePlaceholders(value, inTemplate, file, element.position, diagnostics);
			}
		}
		if (element.text) {
			validatePlaceholders(element.text, inTemplate, file, element.position, diagnostics);
		}
		for (const child of element.children) {
			visit(child, inTemplate || element.tag === "template");
		}
	};
	visit(root, false);
	return diagnostics;
}

export function checkStyles(
	styles: CheckedStyles,
	file: string,
	root: LumlElement,
): LumlDiagnostic[] {
	const diagnostics: LumlDiagnostic[] = [];
	const resolvedValues = new Map<StyleDeclaration, string>();
	for (const rule of styles.rules) {
		if (!isSupportedSelector(rule.selector)) {
			diagnostics.push({
				file: rule.file || file,
				position: rule.position,
				message: `Unsupported selector "${rule.selector}".`,
				suggestedFix: "Use tag, .class, #id, descendant, child, :hover, or :active selectors.",
			});
		}
		for (const declaration of rule.declarations) {
			if (!STYLE_PROPERTIES.has(declaration.property)) {
				diagnostics.push({
					file: declaration.file || file,
					position: declaration.position,
					message: `'${declaration.property}' is not supported.`,
					suggestedFix: suggestedFixForUnsupportedProperty(declaration.property),
				});
				continue;
			}
			if (/:hover|:active/.test(rule.selector) && STRUCTURAL_PROPERTIES.has(declaration.property)) {
				diagnostics.push({
					file: declaration.file || file,
					position: declaration.position,
					message: `"${declaration.property}" cannot be used with a pseudo-state selector.`,
					suggestedFix: "Move layout and sizing declarations to a non-pseudo rule.",
				});
			}
			const value = resolveVariables(
				declaration.value,
				styles.variables,
				declaration.file || file,
				declaration.position,
				diagnostics,
			);
			if (value !== null) {
				resolvedValues.set(declaration, value);
				const valueError = validateValue(declaration.property, value);
				if (valueError) {
					diagnostics.push({
						file: declaration.file || file,
						position: declaration.position,
						message: `Invalid value "${value}" for "${declaration.property}".`,
						suggestedFix: valueError,
					});
				}
			}
		}
	}
	for (const variable of Object.values(styles.variables)) {
		resolveVariables(variable.value, styles.variables, variable.file || file, variable.position, diagnostics);
	}
	validateStyleUsage(styles, root, resolvedValues, file, diagnostics);
	return diagnostics;
}

export function resolveRuleValues(
	rule: StyleRule,
	variables: Record<string, StyleDeclaration>,
	file: string,
): { declaration: StyleDeclaration; value: string }[] {
	const diagnostics: LumlDiagnostic[] = [];
	const resolved = rule.declarations.flatMap((declaration) => {
		const value = resolveVariables(
			declaration.value,
			variables,
			declaration.file || file,
			declaration.position,
			diagnostics,
		);
		return value === null ? [] : [{ declaration, value }];
	});
	return resolved;
}

function validateMarkupAttribute(attribute: string, value: string): string | null {
	switch (attribute) {
		case "enabled":
		case "reset-on-spawn":
		case "ignore-inset":
		case "auto-localize":
		case "clips-descendants":
		case "visible":
		case "active":
		case "selectable":
		case "interactable":
		case "rich-text":
		case "text-wrapped":
		case "text-scaled":
		case "text-editable":
		case "clear-text-on-focus":
		case "multi-line":
		case "scrolling-enabled":
		case "looped":
		case "playing":
			return value === "true" || value === "false" ? null : "Use true or false.";
		case "always-on-top":
			return value === "true" || value === "false" ? null : "Use true or false.";
		case "display-order":
		case "z-index":
		case "rotation":
		case "scroll-bar-thickness":
			return /^-?\d+(?:\.\d+)?$/.test(value) && Number.isFinite(Number(value))
				? null
				: "Use a finite number.";
		case "z-index-behavior":
			return value === "Sibling" || value === "Global" ? null : "Use Sibling or Global.";
		case "text-truncate":
			return ["None", "AtEnd", "SplitWord"].includes(value) ? null : "Use None, AtEnd, or SplitWord.";
		case "automatic-canvas-size":
			return ["None", "X", "Y", "XY"].includes(value) ? null : "Use None, X, Y, or XY.";
		case "scroll-direction":
			return ["XY", "X", "Y"].includes(value) ? null : "Use XY, X, or Y.";
		case "elastic-behavior":
			return ["Never", "Always", "WhenScrollable"].includes(value) ? null : "Use Never, Always, or WhenScrollable.";
		case "scale-type":
			return ["Stretch", "Slice", "Tile", "Fit", "Crop"].includes(value) ? null : "Use Stretch, Slice, Tile, Fit, or Crop.";
		case "volume":
		case "opacity":
			return /^-?(?:\d+\.?\d*|\.\d+)$/.test(value) && Number(value) >= 0 && Number(value) <= 1
				? null
				: "Use a finite number from 0 to 1.";
		default:
			return null;
	}
}

function validatePlaceholders(
	value: string,
	inTemplate: boolean,
	file: string,
	position: LumlElement["position"],
	diagnostics: LumlDiagnostic[],
): void {
	const stripped = value.replace(/\{[A-Za-z_][A-Za-z0-9_]*\}/g, "");
	if (/[{}]/.test(stripped)) {
		diagnostics.push({
			file,
			position,
			message: "Malformed template placeholder.",
			suggestedFix: "Use a placeholder like {title} inside a template.",
		});
	} else if (!inTemplate && /\{[A-Za-z_][A-Za-z0-9_]*\}/.test(value)) {
		diagnostics.push({
			file,
			position,
			message: "Placeholders are only allowed inside a template.",
			suggestedFix: "Move this element inside a <template> or use plain text.",
		});
	}
}

function resolveVariables(
	value: string,
	variables: Record<string, StyleDeclaration>,
	file: string,
	position: StyleDeclaration["position"],
	diagnostics: LumlDiagnostic[],
	stack: string[] = [],
): string | null {
	const matches = [...value.matchAll(/var\((--[A-Za-z0-9_-]+)\)/g)];
	let resolved = value;
	for (const match of matches) {
		const name = match[1];
		const declaration = variables[name];
		if (!declaration) {
			diagnostics.push({
				file,
				position,
				message: `Unknown style variable "${name}".`,
				suggestedFix: `Declare ${name} inside a :root block.`,
			});
			return null;
		}
		if (stack.includes(name)) {
			diagnostics.push({
				file,
				position,
				message: `Circular style variable reference: ${[...stack, name].join(" -> ")}.`,
				suggestedFix: "Remove the circular variable reference.",
			});
			return null;
		}
		const replacement = resolveVariables(
			declaration.value,
			variables,
			declaration.file || file,
			declaration.position,
			diagnostics,
			[...stack, name],
		);
		if (replacement === null) {
			return null;
		}
		resolved = resolved.replace(match[0], replacement);
	}
	if (/\bvar\(/.test(resolved)) {
		diagnostics.push({
			file,
			position,
			message: "Malformed var() expression.",
			suggestedFix: "Use var(--token) with a declared token name.",
		});
		return null;
	}
	return resolved;
}

function validateValue(property: string, value: string): string | null {
	const nonNegativePx = /^(?:0|(?:\d+\.?\d*|\.\d+)px)$/;
	const nonNegativePxOrZero = (candidate: string): boolean =>
		nonNegativePx.test(candidate) &&
		(!candidate.endsWith("px") || Number.isFinite(Number.parseFloat(candidate)));
	const nonNegativeBoxValues = (candidate: string): boolean =>
		candidate.trim().split(/\s+/).length <= 4 &&
		candidate.trim().split(/\s+/).every(nonNegativePxOrZero);
	switch (property) {
		case "width":
		case "height":
			if (value === "auto") return null;
			return isNonNegativeDimension(value)
				? null
				: "Use a non-negative px, %, or calc() dimension.";
		case "min-width":
		case "max-width":
		case "min-height":
		case "max-height":
			return /^(?:\d+\.?\d*|\.\d+)px$/.test(value) &&
				Number.isFinite(Number.parseFloat(value))
				? null
				: "Use a non-negative px value for a size constraint.";
		case "left":
		case "right":
		case "top":
		case "bottom":
			return value === "0" || isFiniteDimension(value)
				? null
				: "Use px, %, or calc() with px and % values.";
		case "gap":
			return value === "0" || isNonNegativeDimension(value)
				? null
				: "Use a non-negative px, %, or calc() dimension, or unitless 0.";
		case "margin":
		case "margin-top":
		case "margin-right":
		case "margin-bottom":
		case "margin-left":
		case "padding":
		case "padding-top":
		case "padding-right":
		case "padding-bottom":
		case "padding-left":
			return nonNegativeBoxValues(value)
				? null
				: "Use non-negative px values or unitless 0.";
		case "border-radius":
			return nonNegativePxOrZero(value)
				? null
				: "Use a non-negative px value or 0.";
		case "border":
			{
				const border = value.match(/^((?:\d+\.?\d*|\.\d+)px) solid (.+)$/i);
				return border && Number.isFinite(Number.parseFloat(border[1]))
					&& parseMochiColor(border[2]) !== null
					? null
					: "Use <px> solid <color>, for example 1px solid #ffffff or 1px solid rgba(255, 140, 168, 0.5).";
			}
		case "box-shadow":
			return parseBoxShadow(value) ? null : "Use [inset] <x px> <y px> <blur px> [spread px] <color>, for example 4px 8px 12px #00000080.";
		case "flex-basis":
			return value === "auto" || isNonNegativeDimension(value)
				? null
				: "Use auto or a non-negative px, %, or calc() dimension.";
		case "display":
			return ["flex", "none"].includes(value) ? null : "Use flex or none.";
		case "flex-direction":
			return ["row", "column"].includes(value) ? null : "Use row or column.";
		case "justify-content":
			return ["start", "center", "end", "space-between"].includes(value)
				? null
				: "Use start, center, end, or space-between.";
		case "place-content":
			return ["start", "center", "end", "space-between", "stretch"].includes(value)
				? null
				: "Use start, center, end, space-between, or stretch.";
		case "place-items":
			return ["start", "center", "end", "stretch"].includes(value)
				? null
				: "Use start, center, end, or stretch.";
		case "place-self":
			return ["auto", "start", "center", "end", "stretch"].includes(value)
				? null
				: "Use auto, start, center, end, or stretch.";
		case "align-items":
			return ["start", "center", "end", "stretch"].includes(value)
				? null
				: "Use start, center, end, or stretch.";
		case "align-self":
			return ["auto", "start", "center", "end", "stretch"].includes(value)
				? null
				: "Use auto, start, center, end, or stretch.";
		case "position":
			return value === "absolute" ? null : "Use absolute or omit position.";
		case "background":
			return parseMochiColor(value) !== null || parseLinearGradient(value) !== null
				? null
				: "Use a supported color or linear-gradient(...).";
		case "color":
			return parseMochiColor(value) !== null
				? null
				: "Use transparent, a supported named/CSS color, or a Mochi hex color.";
		case "font-size":
			return /^(?:\d+\.?\d*|\.\d+)px$/.test(value) &&
				Number.isFinite(Number.parseFloat(value)) && Number.parseFloat(value) > 0
				? null
				: "Use a positive px value.";
		case "overflow":
			return value === "hidden" || value === "visible" ? null : "Use hidden or visible. For scrolling, use the <scroll> element.";
		case "font-family":
			return ["Gotham", "Arial", "SourceSansPro", "BuilderSans", "FredokaOne", "LuckiestGuy", "Bangers", "GothamBold", "GothamBlack", "Arcade", "Cartoon"].includes(value)
				? null
				: "Use a supported font, such as Gotham, BuilderSans, or FredokaOne.";
		case "flex-grow":
		case "flex-shrink":
			return /^(?:\d+\.?\d*|\.\d+)$/.test(value) &&
				Number.isFinite(Number.parseFloat(value)) && Number.parseFloat(value) >= 0
				? null
				: "Use a finite non-negative number.";
		case "order":
			return /^-?\d+$/.test(value) && Number.isSafeInteger(Number(value))
				? null
				: "Use a safe integer order value.";
		default:
			return null;
	}
}

function parseBoxShadow(value: string): { inset: boolean; x: number; y: number; blur: number; spread: number; color: string } | null {
	const tokens = value.trim().split(/\s+/);
	let inset = false;
	if (tokens[0]?.toLowerCase() === "inset") {
		inset = true;
		tokens.shift();
	}
	const color = tokens.pop();
	if (!color || parseMochiColor(color) === null) return null;
	if (tokens.length < 2 || tokens.length > 4) return null;
	const lengths = tokens.map((token) => {
		const match = token.match(/^(-?(?:\d+\.?\d*|\.\d+)px|0)$/);
		return match ? Number.parseFloat(token) : null;
	});
	if (lengths.some((length) => length === null || (length !== 0 && !Number.isFinite(length)))) return null;
	const [x, y, blur = 0, spread = 0] = lengths as number[];
	return { inset, x, y, blur, spread, color };
}

function isNonNegativeDimension(value: string): boolean {
	const simple = value.match(/^(-?(?:\d+\.?\d*|\.\d+))(px|%)$/);
	if (simple) {
		const amount = Number(simple[1]);
		return Number.isFinite(amount) && amount >= 0;
	}
	const calc = value.match(/^calc\(\s*(-?(?:\d+\.?\d*|\.\d+))(px|%)\s*([+-])\s*(\d+\.?\d*|\.\d+)(px|%)\s*\)$/);
	if (!calc) return false;
	const sign = calc[3] === "+" ? 1 : -1;
	const leftAmount = Number(calc[1]);
	const rightAmount = Number(calc[4]);
	if (!Number.isFinite(leftAmount) || !Number.isFinite(rightAmount)) return false;
	const scale = (calc[2] === "%" ? Number(calc[1]) : 0) +
		(calc[5] === "%" ? sign * rightAmount : 0);
	const offset = (calc[2] === "px" ? Number(calc[1]) : 0) +
		(calc[5] === "px" ? sign * rightAmount : 0);
	return scale >= 0 && offset >= 0;
}

function isFiniteDimension(value: string): boolean {
	const simple = value.match(/^(-?(?:\d+\.?\d*|\.\d+))(px|%)$/);
	if (simple) return Number.isFinite(Number(simple[1]));
	const calc = value.match(/^calc\(\s*(-?(?:\d+\.?\d*|\.\d+))(px|%)\s*[+-]\s*(\d+\.?\d*|\.\d+)(?:px|%)\s*\)$/);
	if (!calc) return false;
	return Number.isFinite(Number(calc[1])) && Number.isFinite(Number(calc[3]));
}

function suggestedFixForUnsupportedProperty(property: string): string {
	if (property.startsWith("--mochi-")) {
		return "No --mochi-* extensions are registered yet; use a documented LUSS property.";
	}
	switch (property) {
		case "anchor":
			return "Use position: absolute with left, right, top, or bottom instead of setting an anchor.";
		case "corner-radius":
			return "Use border-radius.";
		case "stroke":
			return "Use border: <px> solid <six-digit-hex-color>.";
		case "flex-wrap":
		case "flex":
			return "Use the supported non-wrapping flex properties; flex-wrap and the flex shorthand are not supported.";
		default:
			return "Use a documented LUSS property; unsupported properties are not passed through to Roblox.";
	}
}

interface StyledNode {
	element: LumlElement;
	parent: StyledNode | null;
}

interface ComputedDeclaration {
	declaration: StyleDeclaration;
	value: string;
}

function validateStyleUsage(
	styles: CheckedStyles,
	root: LumlElement,
	resolvedValues: Map<StyleDeclaration, string>,
	file: string,
	diagnostics: LumlDiagnostic[],
): void {
	const nodes = collectStyledNodes(root);
	const reported = new Set<string>();
	const report = (declaration: StyleDeclaration, message: string, suggestedFix: string): void => {
		const key = `${declaration.file || file}:${declaration.position.line}:${declaration.position.column}:${message}`;
		if (reported.has(key)) return;
		reported.add(key);
		diagnostics.push({
			file: declaration.file || file,
			position: declaration.position,
			message,
			suggestedFix,
		});
	};

	for (const node of nodes) {
		const computed = effectiveDeclarations(node, styles.rules, resolvedValues);
		const display = computed.get("display")?.value;
		const position = computed.get("position")?.value;
		if (node.element.tag === "ui") {
			for (const [property, item] of computed) {
				if (property === "display" && item.value === "flex") {
					report(item.declaration, "ui (ScreenGui) cannot be a flex container.", "Put display: flex on a frame inside <ui>.");
				} else if (GUI_OBJECT_ONLY_PROPERTIES.has(property)) {
					report(item.declaration, `"${property}" cannot be used on ui (ScreenGui).`, "Style a frame or another GuiObject inside <ui>.");
				}
			}
		}

		for (const property of FLEX_CONTAINER_PROPERTIES) {
			const item = computed.get(property);
			if (item && display !== "flex") {
				report(item.declaration, `"${property}" requires display: flex on the same element.`, "Add display: flex to this element.");
			}
		}

		for (const property of FLEX_ITEM_PROPERTIES) {
			const item = computed.get(property);
			if (!item) continue;
			if (position === "absolute") {
				report(
					item.declaration,
					`"${property}" cannot be used on an absolutely positioned element.`,
					"Remove position: absolute or move the flex-item property to a flow item.",
				);
				continue;
			}
			if (display === "none") {
				report(item.declaration, `"${property}" cannot be used on a display:none element.`, "Remove display: none or remove this flex-item property.");
				continue;
			}
			const parentDisplay = node.parent
				? effectiveDeclarations(node.parent, styles.rules, resolvedValues).get("display")?.value
				: undefined;
			if (parentDisplay !== "flex") {
				const requiredContext = MARGIN_PROPERTIES.has(property)
					? "a flex item in a flex container"
					: "a flex container parent";
				report(
					item.declaration,
					`"${property}" requires ${requiredContext}.`,
					"Add display: flex to the parent element.",
				);
			}
		}

		const left = computed.get("left");
		const right = computed.get("right");
		const top = computed.get("top");
		const bottom = computed.get("bottom");
		for (const [property, item] of [["left", left], ["right", right], ["top", top], ["bottom", bottom]] as const) {
			if (item && position !== "absolute") {
				report(item.declaration, `"${property}" requires position: absolute.`, "Add position: absolute to this element.");
			}
		}
		if (left && right) {
			report(right.declaration, "left and right cannot both position the same axis.", "Use either left or right, not both.");
		}
		if (top && bottom) {
			report(bottom.declaration, "top and bottom cannot both position the same axis.", "Use either top or bottom, not both.");
		}

		for (const [minProperty, maxProperty] of [
			["min-width", "max-width"],
			["min-height", "max-height"],
		] as const) {
			const min = computed.get(minProperty);
			const max = computed.get(maxProperty);
			if (min && max && Number.parseFloat(min.value) > Number.parseFloat(max.value)) {
				report(max.declaration, `"${minProperty}" cannot be greater than "${maxProperty}".`, "Increase the maximum or reduce the minimum.");
			}
		}
	}
}

function collectStyledNodes(root: LumlElement): StyledNode[] {
	const nodes: StyledNode[] = [];
	const visit = (element: LumlElement, parent: StyledNode | null): void => {
		if (element.tag === "link") return;
		if (element.tag === "template") {
			for (const child of element.children) visit(child, parent);
			return;
		}
		const node = { element, parent };
		nodes.push(node);
		for (const child of element.children) visit(child, node);
	};
	visit(root, null);
	return nodes;
}

function effectiveDeclarations(
	node: StyledNode,
	rules: StyleRule[],
	resolvedValues: Map<StyleDeclaration, string>,
): Map<string, ComputedDeclaration> {
	const matching = rules
		.map((rule, index) => ({ rule, index, specificity: selectorSpecificity(rule.selector) }))
		.filter(({ rule }) => !/:hover|:active/.test(rule.selector) && matchesSelector(node, rule.selector))
		.sort((left, right) => left.specificity - right.specificity || left.index - right.index);
	const computed = new Map<string, ComputedDeclaration>();
	for (const { rule } of matching) {
		for (const declaration of rule.declarations) {
			const value = resolvedValues.get(declaration);
			if (value !== undefined) computed.set(declaration.property, { declaration, value });
		}
	}
	return computed;
}

function matchesSelector(node: StyledNode, selector: string): boolean {
	const normalized = selector.replace(/:(?:hover|active)\b/g, "");
	const parts = normalized.trim().replace(/>/g, " > ").split(/\s+/).filter(Boolean);
	if (parts.length === 0) return false;
	let current: StyledNode | null = node;
	let index = parts.length - 1;
	if (!matchesSimpleSelector(current.element, parts[index])) return false;
	index -= 1;
	while (index >= 0) {
		if (parts[index] === ">") {
			const compound = parts[index - 1];
			current = current.parent;
			if (!current || !compound || !matchesSimpleSelector(current.element, compound)) return false;
			index -= 2;
		} else {
			const compound = parts[index];
			current = current.parent;
			while (current && !matchesSimpleSelector(current.element, compound)) current = current.parent;
			if (!current) return false;
			index -= 1;
		}
	}
	return true;
}

function matchesSimpleSelector(element: LumlElement, selector: string): boolean {
	const tokens = selector.match(/#[A-Za-z_][A-Za-z0-9_-]*|\.[A-Za-z_][A-Za-z0-9_-]*|[A-Za-z][A-Za-z0-9_-]*/g) ?? [];
	const stripped = selector.replace(/#[A-Za-z_][A-Za-z0-9_-]*|\.[A-Za-z_][A-Za-z0-9_-]*|[A-Za-z][A-Za-z0-9_-]*/g, "");
	if (stripped.length > 0 || tokens.length === 0) return false;
	return tokens.every((token) => {
		if (token.startsWith("#")) return element.attributes.id === token.slice(1);
		if (token.startsWith(".")) return (element.attributes.class ?? "").split(/\s+/).includes(token.slice(1));
		return element.tag === token;
	});
}

function selectorSpecificity(selector: string): number {
	const ids = (selector.match(/#[A-Za-z_][A-Za-z0-9_-]*/g) ?? []).length;
	const classes = (selector.match(/\.[A-Za-z_][A-Za-z0-9_-]*/g) ?? []).length +
		(selector.match(/:(?:hover|active)\b/g) ?? []).length;
	const tags = selector.replace(/:(?:hover|active)\b/g, "").split(/\s+|>/).filter((part) => /^[A-Za-z]/.test(part)).length;
	return ids * 1_000_000 + classes * 1_000 + tags;
}

function isSupportedSelector(selector: string): boolean {
	if (selector.includes(",")) return false;
	const normalized = selector.replace(/:hover|:active/g, "");
	if (!normalized.trim()) return false;
	const tokens = normalized.match(/#[A-Za-z_][A-Za-z0-9_-]*|\.[A-Za-z_][A-Za-z0-9_-]*|[A-Za-z][A-Za-z0-9_-]*|>|\s+/g);
	if (!tokens || tokens.join("") !== normalized) return false;
	const significant = tokens.map((token) => token.trim()).filter(Boolean);
	if (significant.length === 0 || significant[0] === ">" || significant.at(-1) === ">") return false;
	for (let index = 0; index < significant.length; index += 1) {
		const token = significant[index];
		if (token === ">" && (significant[index - 1] === ">" || significant[index + 1] === ">")) return false;
		if (!["ui", "frame", "scroll", "text", "button", "input", "image", "canvas", "viewport", "video", "billboard", "surface", "grid", "table", "pages", "corner", "stroke", "gradient", "padding", "aspect-ratio", "size-constraint", "text-size-constraint", "flex-item", "property"].includes(token) &&
			!token.startsWith(".") && !token.startsWith("#") && token !== ">") return false;
	}
	return true;
}
