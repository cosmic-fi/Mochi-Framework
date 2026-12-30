/**
 * @author Cosmic-fi
 * @file src/preview/model.ts
 * @module Mochi Model
 * @description Model implementation for the Mochi Framework.
 * @license MIT
 */

import type { Background } from "../background.ts";
import type { UiIR } from "../ir/index.ts";
import { parseLinearGradient, parseMochiColor } from "../color.ts";
import { resolvedStyleDeclarationsForUi, robloxClassForTag, robloxSelectorForPreview } from "../emitter/luau.ts";
import type { LumlElement } from "../parser/markup.ts";
import type { LumlDiagnostic } from "../parser/markup.ts";

export type PreviewValue =
	| string
	| number
	| boolean
	| { "$type": "Color3"; r: number; g: number; b: number }
	| { "$type": "UDim"; scale: number; offset: number }
	| { "$type": "Vector2"; x: number; y: number }
	| { "$type": "UDim2"; x: { scale: number; offset: number }; y: { scale: number; offset: number } }
	| { "$type": "EnumItem"; enumType: string; name: string };

export interface PreviewNode {
	className: string;
	name: string;
	id?: string;
	classes: string[];
	properties: Record<string, PreviewValue>;
	layout?: PreviewLayout;
	/** Placed by left/right/top/bottom, outside any flex flow. */
	absolute?: boolean;
	children: PreviewNode[];
}

export interface PreviewLayout {
	direction?: "row" | "column";
	gap?: { scale: number; offset: number };
	justify?: "start" | "center" | "end" | "space-between";
	align?: "start" | "center" | "end" | "stretch";
	padding?: {
		top: { scale: number; offset: number };
		right: { scale: number; offset: number };
		bottom: { scale: number; offset: number };
		left: { scale: number; offset: number };
	};
	grow?: number;
	shrink?: number;
	order?: number;
}

export interface PreviewStyleRule {
	selector: string;
	properties: Record<string, PreviewValue>;
}

export interface PreviewUi {
	name: string;
	sourceFile: string;
	root: PreviewNode;
	templates: string[];
	styleRules: PreviewStyleRule[];
}

export interface PreviewCompileResult {
	uis: PreviewUi[];
	diagnostics: LumlDiagnostic[];
}

const BOOLEAN_ATTRIBUTES: Record<string, string> = {
	enabled: "Enabled",
	"reset-on-spawn": "ResetOnSpawn",
	"ignore-inset": "IgnoreGuiInset",
	"auto-localize": "AutoLocalize",
	"clips-descendants": "ClipsDescendants",
	visible: "Visible",
	active: "Active",
	selectable: "Selectable",
	interactable: "Interactable",
	"rich-text": "RichText",
	"text-wrapped": "TextWrapped",
	"text-scaled": "TextScaled",
	"text-editable": "TextEditable",
	"clear-text-on-focus": "ClearTextOnFocus",
	"multi-line": "MultiLine",
	"scrolling-enabled": "ScrollingEnabled",
	looped: "Looped",
	playing: "Playing",
	"always-on-top": "AlwaysOnTop",
};

const NUMBER_ATTRIBUTES: Record<string, string> = {
	"display-order": "DisplayOrder",
	"z-index": "ZIndex",
	rotation: "Rotation",
	"scroll-bar-thickness": "ScrollBarThickness",
	volume: "Volume",
	brightness: "Brightness",
	"max-distance": "MaxDistance",
	"light-influence": "LightInfluence",
	"pixels-per-stud": "PixelsPerStud",
	"tool-punch-through-distance": "ToolPunchThroughDistance",
	"z-offset": "ZOffset",
	ratio: "AspectRatio",
	thickness: "Thickness",
	"min-text-size": "MinTextSize",
	"max-text-size": "MaxTextSize",
};

const ENUM_ATTRIBUTES: Record<string, string> = {
	"z-index-behavior": "ZIndexBehavior",
	"text-truncate": "TextTruncate",
	"automatic-canvas-size": "AutomaticSize",
	"scroll-direction": "ScrollingDirection",
	"elastic-behavior": "ElasticBehavior",
	"scale-type": "ScaleType",
	"sizing-mode": "SurfaceGuiSizingMode",
	"fill-direction": "FillDirection",
	"horizontal-alignment": "HorizontalAlignment",
	"vertical-alignment": "VerticalAlignment",
	"sort-order": "SortOrder",
};

export function createPreviewUi(ir: UiIR, sourceFile: string, backgrounds: Background[] = []): PreviewUi {
	const resolvedStyles = resolvedStyleDeclarationsForUi(ir);
	const ui: PreviewUi = {
		name: ir.moduleName,
		sourceFile,
		root: createPreviewNode(ir.root, resolvedStyles),
		templates: collectTemplateNames(ir.root),
		styleRules: ir.rules.map((rule) => ({
			selector: robloxSelectorForPreview(rule.selector),
			properties: previewStyleProperties(rule.selector === "ui", rule.declarations),
		})).filter((rule) => Object.keys(rule.properties).length > 0),
	};
	applyBackgrounds(ui.root, backgrounds);
	return ui;
}

/**
 * Applies extracted background image metadata to matching preview nodes.
 *
 * @param node - Preview node currently being processed.
 * @param backgrounds - Extracted background definitions keyed by UI class.
 */
function applyBackgrounds(node: PreviewNode, backgrounds: Background[]): void {
	for (const background of backgrounds) {
		if (!node.classes.includes(background.className)) continue;
		node.properties.BackgroundImage = background.image;
		node.properties.BackgroundImageFit = background.size;
	}
	for (const child of node.children) applyBackgrounds(child, backgrounds);
}

function collectTemplateNames(element: LumlElement, names: string[] = []): string[] {
	for (const child of element.children) {
		if (child.tag === "template") {
			const name = child.attributes.name;
			if (name) names.push(name);
		} else {
			collectTemplateNames(child, names);
		}
	}
	return names;
}

function createPreviewNode(element: LumlElement, resolvedStyles: Map<LumlElement, Record<string, string>>): PreviewNode {
	const className = robloxClassForTag(element.tag);
	if (!className) {
		throw new Error(`Cannot create a preview node for ${element.tag}.`);
	}
	const declarations = resolvedStyles.get(element) ?? {};
	const id = element.attributes.id;
	const isTextElement = ["text", "button", "input"].includes(element.tag);
	const styleProperties = previewStyleProperties(
		element.tag === "ui",
		Object.entries(declarations)
			.filter(([property]) => isTextElement || !["color", "font-size", "font-family"].includes(property))
			.map(([property, value]) => ({ property, value })),
	);
	const node: PreviewNode = {
		className,
		name: id ?? element.tag,
		classes: (element.attributes.class ?? "").trim().split(/\s+/).filter(Boolean),
		properties: { ...styleProperties, ...attributesToProperties(element) },
		children: [],
	};
	if (declarations.position === "absolute") {
		node.absolute = true;
		Object.assign(node.properties, previewPosition(declarations));
	}
	const layout = previewLayout(declarations);
	if (layout) node.layout = layout;
	if (id) node.id = id;
	for (const child of element.children) {
		if (child.tag === "property") {
			const property = typedProperty(child);
			if (property) node.properties[property.name] = property.value;
		} else if (child.tag !== "link" && child.tag !== "template") {
			node.children.push(createPreviewNode(child, resolvedStyles));
		}
	}
	node.children.push(...previewStyleComponents(declarations));
	return node;
}

function attributesToProperties(element: LumlElement): Record<string, PreviewValue> {
	const properties: Record<string, PreviewValue> = {};
	for (const [attribute, property] of Object.entries(BOOLEAN_ATTRIBUTES)) {
		if (element.attributes[attribute] !== undefined) {
			properties[property] = element.attributes[attribute] === "true";
		}
	}
	for (const [attribute, property] of Object.entries(NUMBER_ATTRIBUTES)) {
		const value = element.attributes[attribute];
		if (value !== undefined && Number.isFinite(Number(value))) properties[property] = Number(value);
	}
	for (const [attribute, enumType] of Object.entries(ENUM_ATTRIBUTES)) {
		const value = element.attributes[attribute];
		if (value !== undefined) properties[enumPropertyName(attribute)] = { "$type": "EnumItem", enumType, name: value };
	}
	if (element.tag === "ui") {
		properties.ResetOnSpawn ??= true;
		properties.IgnoreGuiInset ??= true;
	}
	if (["text", "button"].includes(element.tag)) {
		properties.Text = element.tag === "button" && element.children.length > 0 ? "" : element.text ?? "";
	}
	if (element.tag === "image") {
		properties.Image = element.attributes.src ?? "";
	}
	if (element.tag === "video") properties.Video = element.attributes.src ?? "";
	return properties;
}

function enumPropertyName(attribute: string): string {
	if (attribute === "scroll-direction") return "ScrollingDirection";
	if (attribute === "text-truncate") return "TextTruncate";
	if (attribute === "automatic-canvas-size") return "AutomaticCanvasSize";
	if (attribute === "sizing-mode") return "SizingMode";
	return attribute.replace(/-([a-z])/g, (_, letter: string) => letter.toUpperCase())
		.replace(/^./, (letter) => letter.toUpperCase());
}

function typedProperty(element: LumlElement): { name: string; value: PreviewValue } | undefined {
	const name = element.attributes.name;
	const value = element.attributes.value;
	if (!name || value === undefined) return undefined;
	switch (element.attributes.type ?? "string") {
		case "boolean":
			return { name, value: value === "true" };
		case "number": {
			const number = Number(value);
			return Number.isFinite(number) ? { name, value: number } : undefined;
		}
		case "enum":
			return element.attributes.enum
				? { name, value: { "$type": "EnumItem", enumType: element.attributes.enum, name: value } }
				: undefined;
		case "color": {
			const color = parseMochiColor(value);
			return color ? { name, value: { "$type": "Color3", r: color.r, g: color.g, b: color.b } } : undefined;
		}
		default:
			return { name, value };
	}
}

function previewStyleProperties(
	isUiRoot: boolean,
	declarations: ReadonlyArray<{ property: string; value: string }>,
): Record<string, PreviewValue> {
	const properties: Record<string, PreviewValue> = {};
	let width: { scale: number; offset: number } | undefined;
	let height: { scale: number; offset: number } | undefined;
	for (const declaration of declarations) {
		if (declaration.property === "width") width = dimension(declaration.value);
		else if (declaration.property === "height") height = dimension(declaration.value);
		else if (declaration.property === "background") {
			const color = parseMochiColor(declaration.value);
			if (parseLinearGradient(declaration.value)) {
				properties.BackgroundGradient = declaration.value;
			} else if (color) {
				properties.BackgroundColor3 = { "$type": "Color3", r: color.r, g: color.g, b: color.b };
				properties.BackgroundTransparency = 1 - color.a;
			}
		} else if (declaration.property === "color") {
			const color = parseMochiColor(declaration.value);
			if (color) {
				properties.TextColor3 = { "$type": "Color3", r: color.r, g: color.g, b: color.b };
				properties.TextTransparency = 1 - color.a;
			}
		} else if (declaration.property === "font-size") {
			properties.TextSize = Number.parseFloat(declaration.value);
		} else if (declaration.property === "font-family") {
			properties.Font = {
				"$type": "EnumItem",
				enumType: "Font",
				name: declaration.value === "SourceSansPro" ? "SourceSans" : declaration.value,
			};
		} else if (declaration.property === "display" && declaration.value === "none") {
			properties[isUiRoot ? "Enabled" : "Visible"] = false;
		}
	}
	if (width || height) {
		properties.Size = {
			"$type": "UDim2",
			x: { scale: width?.scale ?? 0, offset: width?.offset ?? 100 },
			y: { scale: height?.scale ?? 0, offset: height?.offset ?? 100 },
		};
	}
	return properties;
}

/**
 * Converts CSS position declarations to preview position values.
 *
 * @param declarations - CSS-style position declarations from a preview rule.
 * @returns Preview-compatible position values.
 */
function previewPosition(declarations: Record<string, string>): Record<string, PreviewValue> {
	const [left, right, top, bottom] = ["left", "right", "top", "bottom"].map((side) => {
		const value = declarations[side];
		if (value === undefined) return undefined;
		return dimension(value) ?? { scale: 0, offset: 0 };
	});
	const x = right ? { scale: 1 - right.scale, offset: -right.offset } : left ?? { scale: 0, offset: 0 };
	const y = bottom ? { scale: 1 - bottom.scale, offset: -bottom.offset } : top ?? { scale: 0, offset: 0 };
	return {
		Position: { "$type": "UDim2", x, y },
		AnchorPoint: { "$type": "Vector2", x: right ? 1 : 0, y: bottom ? 1 : 0 },
	};
}

function previewLayout(declarations: Record<string, string>): PreviewLayout | undefined {
	const layout: PreviewLayout = {};
	if (declarations.display === "flex") {
		layout.direction = declarations["flex-direction"] === "column" ? "column" : "row";
		layout.gap = declarations.gap === undefined || declarations.gap === "0"
			? { scale: 0, offset: 0 }
			: dimension(declarations.gap) ?? { scale: 0, offset: 0 };
		const justify = declarations["justify-content"];
		layout.justify = justify === "center" || justify === "end" || justify === "space-between"
			? justify
			: "start";
		const align = declarations["align-items"];
		layout.align = align === "center" || align === "end" || align === "start"
			? align
			: "stretch";
	}
	const padding = ["top", "right", "bottom", "left"] as const;
	if (padding.some((side) => declarations[`padding-${side}`] !== undefined)) {
		layout.padding = {
			top: dimension(declarations["padding-top"] ?? "0") ?? { scale: 0, offset: 0 },
			right: dimension(declarations["padding-right"] ?? "0") ?? { scale: 0, offset: 0 },
			bottom: dimension(declarations["padding-bottom"] ?? "0") ?? { scale: 0, offset: 0 },
			left: dimension(declarations["padding-left"] ?? "0") ?? { scale: 0, offset: 0 },
		};
	}
	for (const [declaration, property] of [
		["flex-grow", "grow"],
		["flex-shrink", "shrink"],
		["order", "order"],
	] as const) {
		const value = declarations[declaration];
		if (value !== undefined && Number.isFinite(Number(value))) {
			layout[property] = Number(value);
		}
	}
	return Object.keys(layout).length > 0 ? layout : undefined;
}

function previewStyleComponents(declarations: Record<string, string>): PreviewNode[] {
	const components: PreviewNode[] = [];
	const radius = declarations["border-radius"];
	if (radius !== undefined) {
		const value = dimension(radius);
		if (value) {
			components.push({
				className: "UICorner",
				name: "MochiPreviewCorner",
				classes: [],
				properties: { CornerRadius: { "$type": "UDim", ...value } },
				children: [],
			});
		}
	}
	const border = declarations.border?.match(/^((?:\d+\.?\d*|\.\d+)px) solid (.+)$/i);
	if (border) {
		const color = parseMochiColor(border[2]);
		if (color) {
			components.push({
				className: "UIStroke",
				name: "MochiPreviewStroke",
				classes: [],
				properties: {
					Thickness: Number.parseFloat(border[1]),
					Color: { "$type": "Color3", r: color.r, g: color.g, b: color.b },
					Transparency: 1 - color.a,
				},
				children: [],
			});
		}
	}
	return components;
}

function dimension(value: string): { scale: number; offset: number } | undefined {
	const simple = value.match(/^(-?(?:\d+\.?\d*|\.\d+))(px|%)$/);
	if (simple) {
		const amount = Number(simple[1]);
		return simple[2] === "%" ? { scale: amount / 100, offset: 0 } : { scale: 0, offset: amount };
	}
	const calc = value.match(/^calc\(\s*(-?(?:\d+\.?\d*|\.\d+))(px|%)\s*([+-])\s*(\d+\.?\d*|\.\d+)(px|%)\s*\)$/);
	if (!calc) return undefined;
	const left = Number(calc[1]) * (calc[2] === "%" ? 0.01 : 1);
	const right = Number(calc[4]) * (calc[5] === "%" ? 0.01 : 1) * (calc[3] === "+" ? 1 : -1);
	return {
		scale: (calc[2] === "%" ? left : 0) + (calc[5] === "%" ? right : 0),
		offset: (calc[2] === "px" ? left : 0) + (calc[5] === "px" ? right : 0),
	};
}
