/**
 * @author Cosmic-fi
 * @file src/emitter/luau.ts
 * @module Mochi Luau
 * @description Luau implementation for the Mochi Framework.
 * @license MIT
 */

import type { LumlElement } from "../parser/markup.ts";
import type { StyleDeclaration } from "../parser/style.ts";
import type { UiIR } from "../ir/index.ts";
import { parseLinearGradient, parseMochiColor, type MochiColor } from "../color.ts";

const ROBLOX_CLASSES: Record<string, string> = {
	ui: "ScreenGui",
	frame: "Frame",
	scroll: "ScrollingFrame",
	text: "TextLabel",
	button: "TextButton",
	input: "TextBox",
	image: "ImageLabel",
	canvas: "CanvasGroup",
	viewport: "ViewportFrame",
	video: "VideoFrame",
	billboard: "BillboardGui",
	surface: "SurfaceGui",
	grid: "UIGridLayout",
	table: "UITableLayout",
	pages: "UIPageLayout",
	corner: "UICorner",
	stroke: "UIStroke",
	gradient: "UIGradient",
	padding: "UIPadding",
	"aspect-ratio": "UIAspectRatioConstraint",
	"size-constraint": "UISizeConstraint",
	"text-size-constraint": "UITextSizeConstraint",
	"flex-item": "UIFlexItem",
};

export function robloxClassForTag(tag: string): string | undefined {
	return ROBLOX_CLASSES[tag];
}

export function resolvedStyleDeclarationsForUi(ir: UiIR): Map<LumlElement, Record<string, string>> {
	const resolved = new Map<LumlElement, Record<string, string>>();
	const infos: NodeInfo[] = [];
	let variableIndex = 0;
	const collect = (element: LumlElement, parent: NodeInfo | null, sourceOrder: number): void => {
		if (element.tag === "link" || element.tag === "template" || element.tag === "property") return;
		const info: NodeInfo = {
			element,
			variable: `previewNode${++variableIndex}`,
			parent,
			sourceOrder,
			rules: ir.rules,
			isTemplate: false,
		};
		infos.push(info);
		const declarations = effectiveDeclarations(info);
		resolved.set(element, Object.fromEntries(
			Object.entries(declarations).map(([property, declaration]) => [property, declaration.value]),
		));
		for (const [childOrder, child] of element.children.entries()) {
			collect(child, info, childOrder);
		}
	};
	collect(ir.root, null, 0);
	for (const info of infos) {
		if (!["text", "button", "input"].includes(info.element.tag)) continue;
		const chain: NodeInfo[] = [];
		for (let ancestor = info.parent; ancestor; ancestor = ancestor.parent) chain.unshift(ancestor);
		chain.push(info);
		const inherited: Record<string, string> = {};
		for (const node of chain) {
			const declarations = effectiveDeclarations(node);
			for (const property of ["color", "font-size", "overflow", "font-family"]) {
				if (declarations[property]) inherited[property] = declarations[property].value;
			}
		}
		const own = resolved.get(info.element);
		if (!own) continue;
		for (const property of ["color", "font-size", "overflow", "font-family"]) {
			if (own[property] === undefined && inherited[property] !== undefined) own[property] = inherited[property];
		}
	}
	return resolved;
}

interface NodeInfo {
	element: LumlElement;
	variable: string;
	parent: NodeInfo | null;
	sourceOrder: number;
	rules: UiIR["rules"];
	isTemplate: boolean;
}

interface TemplateInfo {
	element: LumlElement;
	parent: NodeInfo | null;
	variable: string;
	sourceOrder: number;
}

interface Dimension {
	scale: number;
	offset: number;
}

export function emitLuau(ir: UiIR): string {
	const lines: string[] = [];
	const nodes: NodeInfo[] = [];
	const templateNodes: NodeInfo[] = [];
	const ids: Array<{ id: string; variable: string }> = [];
	const templates: TemplateInfo[] = [];
	let variableIndex = 0;

	const nextVariable = (): string => `node${++variableIndex}`;
	const collect = (element: LumlElement, parent: NodeInfo | null, sourceOrder = 0): NodeInfo | null => {
		if (element.tag === "template") {
			templates.push({ element, parent, variable: "", sourceOrder });
			return parent;
		}
		if (element.tag === "property") return parent;
		const info = {
			element,
			variable: parent === null ? "screen" : nextVariable(),
			parent,
			sourceOrder,
			rules: ir.rules,
			isTemplate: false,
		};
		if (parent !== null) nodes.push(info);
		if (element.attributes.id) {
			ids.push({ id: element.attributes.id, variable: info.variable });
		}
		for (const [sourceOrder, child] of element.children.entries()) {
			if (child.tag === "link") {
				continue;
			}
			if (child.tag === "template") {
				templates.push({ element: child, parent: info, variable: "", sourceOrder });
				continue;
			}
			collect(child, info, sourceOrder);
		}
		return info;
	};
	collect(ir.root, null);
	const collectTemplateNodes = (
		element: LumlElement,
		variable: string,
		parent: NodeInfo | null,
		sourceOrder: number,
	): void => {
		const info: NodeInfo = { element, variable, parent, sourceOrder, rules: ir.rules, isTemplate: true };
		templateNodes.push(info);
		for (const [childOrder, child] of element.children.entries()) {
			if (child.tag === "link" || child.tag === "template") continue;
			collectTemplateNodes(
				child,
				`template_${variable}_${child.tag}_${child.position.line}_${child.position.column}`,
				info,
				childOrder,
			);
		}
	};
	for (const template of templates) {
		template.variable = nextVariable();
		const root = template.element.children[0];
		if (root) collectTemplateNodes(root, template.variable, template.parent, template.sourceOrder);
	}
	const layoutOrders = computeLayoutOrders([...nodes, ...templateNodes]);

	lines.push(`local CollectionService = game:GetService("CollectionService")`);
	lines.push(`local Runtime = require(script.Parent.MochiRuntime)`);
	lines.push("");
	lines.push(`local ${ir.moduleName} = {}`);
	lines.push("");
	lines.push(`function ${ir.moduleName}.mount(parent)`);
	lines.push(`\tif parent == nil then`);
	lines.push(`\t\tlocal player = game:GetService("Players").LocalPlayer`);
	lines.push(`\t\tif not player then`);
	lines.push(`\t\t\terror("UI modules must be mounted on a client or given an explicit parent.")`);
	lines.push(`\t\tend`);
	lines.push(`\t\tparent = player:WaitForChild("PlayerGui")`);
	lines.push(`\tend`);
	lines.push(`\tlocal screen = Runtime.managed(Instance.new("ScreenGui"))`);
	lines.push(`\tscreen.Name = ${luaString(ir.moduleName)}`);
	lines.push(`\tscreen.ResetOnSpawn = false`);
	lines.push(`\tscreen.IgnoreGuiInset = true`);
	emitMarkupAttributes(lines, ir.root.attributes, "screen", "\t");
	lines.push("");
	lines.push(`\tlocal styleSheet = Runtime.managed(Instance.new("StyleSheet"))`);
	lines.push(`\tstyleSheet.Name = ${luaString(`${ir.moduleName}Styles`)}`);
	lines.push(`\tstyleSheet.Parent = screen`);
	lines.push(`\tlocal styleLink = Runtime.managed(Instance.new("StyleLink"))`);
	lines.push(`\tstyleLink.Name = ${luaString(`${ir.moduleName}StyleLink`)}`);
	lines.push(`\tstyleLink.StyleSheet = styleSheet`);
	lines.push(`\tstyleLink.Parent = screen`);
	lines.push("");

	lines.push(`\tlocal responsiveBindings = {}`);
	if (templateNodes.some((info) => responsiveShadowRules(info).length > 0)) {
		lines.push(`\tlocal responsiveShadowTagCounter = 0`);
	}
	lines.push(`\tlocal refreshResponsive`);
	lines.push(`\tlocal disconnectResponsive`);
	lines.push("");

	addRule(lines, ".LumlBase", 0, {
		BackgroundTransparency: "1",
		BorderSizePixel: "0",
	});
	addRule(lines, "ScrollingFrame", 0, {
		AutomaticCanvasSize: "Enum.AutomaticSize.Y",
		CanvasSize: "UDim2.new(0, 0, 0, 0)",
		ScrollBarThickness: "6",
	});
	const rankedRules = [...ir.rules]
		.map((rule, index) => ({ rule, index, specificity: selectorSpecificity(rule.selector) }))
		.sort((left, right) => left.specificity - right.specificity || left.index - right.index);
	const styledNodes = [...nodes, ...templateNodes];
	const textNodes = styledNodes.filter((info) => ["text", "button", "input"].includes(info.element.tag));
	const staticTextPriority = (rankedRules.length + 1) * 10;
	for (let index = 0; index < rankedRules.length; index += 1) {
		const { rule } = rankedRules[index];
		const properties = styleRuleProperties(rule.declarations, rule.selector === "ui");
		if (Object.keys(properties).length > 0) {
			addRule(lines, robloxSelector(rule.selector), (index + 1) * 10, properties);
			for (const selector of generatedSelectorVariants(styledNodes, rule.selector)) {
				addRule(lines, robloxSelector(selector), (index + 1) * 10, properties);
			}
		}
		const componentProperties = styleComponentProperties(rule.declarations);
		for (const [component, componentRule] of Object.entries(componentProperties)) {
			addRule(lines, `${robloxSelector(rule.selector)}::${component}`, (index + 1) * 10, componentRule);
			for (const selector of generatedSelectorVariants(styledNodes, rule.selector)) {
				addRule(lines, `${robloxSelector(selector)}::${component}`, (index + 1) * 10, componentRule);
			}
		}
		if (/:hover|:active/.test(rule.selector)) {
			const textProperties = textStyleProperties(rule.declarations);
			if (Object.keys(textProperties).length > 0) {
				for (const info of textNodes) {
					for (const selector of dynamicTextSelectors(info, rule.selector)) {
						addRule(lines, robloxSelector(selector), staticTextPriority + (index + 1) * 10, textProperties);
					}
				}
			}
		}
	}
	const geometryPriority = (rankedRules.length + 2) * 10;
	for (const info of styledNodes) {
		const geometry = absolutePositionProperties(info);
		if (geometry) addRule(lines, `#${luaSelectorName(info)}`, geometryPriority, geometry);
	}
	for (const info of textNodes) {
		const inheritedProperties = inheritedTextProperties(info);
		if (Object.keys(inheritedProperties).length > 0) {
			addRule(lines, `#${luaSelectorName(info)}`, staticTextPriority, inheritedProperties);
		}
	}
	lines.push("");

	for (const info of nodes) {
		const parent = generatedParent(info, info.parent?.variable ?? "screen");
		emitNode(lines, info, parent, layoutOrders.get(info), nodes, "responsiveBindings");
	}

	lines.push(`\tlocal handle = Runtime.createHandle(screen, {`);
	for (const { id, variable } of ids) {
		lines.push(`\t\t[${luaString(id)}] = ${variable},`);
	}
	lines.push(`\t}, {}, function()`);
	lines.push(`\t\tif disconnectResponsive then disconnectResponsive() end`);
	lines.push(`\tend)`);

	for (const { element: template, parent, variable } of templates) {
		const name = template.attributes.name;
		const root = template.children[0];
		if (!name || !root) continue;
		lines.push(`\thandle.templates[${luaString(name)}] = function(templateParent, data)`);
		const templateRoot = templateNodes.find((info) => info.variable === variable);
		const flow = templateRoot ? generatedParent(templateRoot, "") : "";
		if (flow) lines.push(`\t\ttemplateParent = templateParent or ${flow}`);
		lines.push(`\t\tfor _, child in if templateParent then templateParent:GetChildren() else {} do`);
		lines.push(`\t\t\tif string.sub(child.Name, 1, 12) == "__MochiFlow_" then templateParent = child break end`);
		lines.push(`\t\tend`);
		emitTemplateNode(
			lines,
			root,
			variable,
			"templateParent",
			parent,
			ir.rules,
			templateRoot ? layoutOrders.get(templateRoot) : undefined,
			templateRoot?.sourceOrder ?? 0,
			"responsiveBindings",
		);
		lines.push(`\t\tif refreshResponsive then refreshResponsive() end`);
		lines.push(`\t\treturn ${variable}`);
		lines.push(`\tend`);
	}

	lines.push("");
	lines.push(`\tscreen.Parent = parent`);
	lines.push(`\trefreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)`);
	lines.push(`\treturn handle`);
	lines.push(`end`);
	lines.push("");
	lines.push(`return ${ir.moduleName}`);
	return lines.join("\n");
}

function emitNode(
	lines: string[],
	info: NodeInfo,
	parent: string,
	layoutOrder?: number,
	nodes: NodeInfo[] = [],
	responsiveBindings = "responsiveBindings",
): void {
	const element = info.element;
	const className = ROBLOX_CLASSES[element.tag];
	if (["grid", "table", "pages", "corner", "stroke", "gradient", "padding", "aspect-ratio", "size-constraint", "text-size-constraint", "flex-item"].includes(element.tag)) {
		lines.push(`\tlocal ${info.variable} = Runtime.managed(Instance.new(${luaString(className)}))`);
		lines.push(`\t${info.variable}.Name = ${luaString(luaSelectorName(info))}`);
		emitMarkupAttributes(lines, element.attributes, info.variable, "\t");
		emitAdvancedProperties(lines, element, info.variable, "\t", nodes);
		lines.push(`\t${info.variable}.Parent = ${parent}`);
		emitResponsiveMarkupBindings(lines, info, responsiveBindings);
		lines.push("");
		return;
	}
	if (element.tag === "billboard" || element.tag === "surface") {
		lines.push(`\tlocal ${info.variable} = Runtime.managed(Instance.new(${luaString(className)}))`);
		lines.push(`\t${info.variable}.Name = ${luaString(luaSelectorName(info))}`);
		const adornee = worldAdorneeExpression(element.attributes.adornee);
		if (element.tag === "billboard") lines.push(`\t${info.variable}.Adornee = ${adornee}`);
		lines.push(`\t${info.variable}.Parent = ${adornee}`);
		emitMarkupAttributes(lines, element.attributes, info.variable, "\t");
		emitAdvancedProperties(lines, element, info.variable, "\t", nodes);
		const worldStyleLink = `worldStyleLink_${info.variable}`;
		lines.push(`\tlocal ${worldStyleLink} = Runtime.managed(Instance.new("StyleLink"))`);
		lines.push(`\t${worldStyleLink}.StyleSheet = styleSheet`);
		lines.push(`\t${worldStyleLink}.Parent = ${info.variable}`);
		emitDirectStyleHelpers(lines, info, layoutOrder);
		lines.push("");
		return;
	}
	const margins = spacingValues(info, "margin");
	const wrapper = emitMarginWrapper(lines, info, parent, "\t");
	lines.push(`\tlocal ${info.variable} = Runtime.managed(Instance.new(${luaString(className)}))`);
	lines.push(`\t${info.variable}.Name = ${luaString(luaSelectorName(info))}`);
	emitMarkupAttributes(lines, element.attributes, info.variable, "\t");
	emitAdvancedProperties(lines, element, info.variable, "\t", nodes);
	if (element.tag === "text") {
		lines.push(`\t${info.variable}.Text = ${luaString(element.text ?? "")}`);
	} else if (element.tag === "button") {
		lines.push(`\t${info.variable}.Text = ${luaString(element.children.length === 0 ? element.text ?? "" : "")}`);
	} else if (element.tag === "image") {
		lines.push(`\t${info.variable}.Image = ${luaString(element.attributes.src ?? "")}`);
	} else if (element.tag === "video") {
		lines.push(`\t${info.variable}.Video = ${luaString(element.attributes.src ?? "")}`);
	}
	lines.push(`\tCollectionService:AddTag(${info.variable}, "LumlBase")`);
	for (const className of (element.attributes.class ?? "").trim().split(/\s+/).filter(Boolean)) {
		lines.push(`\tCollectionService:AddTag(${info.variable}, ${luaString(className)})`);
	}
	emitDirectStyleHelpers(lines, info, layoutOrder);
	lines.push(`\t${info.variable}.Parent = ${wrapper ?? parent}`);
	if (wrapper) emitInnerMarginBox(lines, info.variable, wrapper, margins, "\t", responsiveBindings);
	emitResponsiveStyleBindings(lines, info, parent, responsiveBindings, "\t");
	lines.push("");
}

function emitTemplateNode(
	lines: string[],
	element: LumlElement,
	variable: string,
	parent: string,
	parentInfo: NodeInfo | null,
	rules: UiIR["rules"],
	layoutOrder?: number,
	sourceOrder = 0,
	responsiveBindings = "responsiveBindings",
): void {
	const className = ROBLOX_CLASSES[element.tag];
	const info: NodeInfo = { element, variable, parent: parentInfo, sourceOrder, rules, isTemplate: true };
	const margins = spacingValues(info, "margin");
	const wrapper = emitMarginWrapper(lines, info, parent, "\t\t");
	lines.push(`\t\tlocal ${variable} = Runtime.managed(Instance.new(${luaString(className)}))`);
	lines.push(`\t\t${variable}.Name = ${luaString(luaSelectorName(info))}`);
	emitMarkupAttributes(lines, element.attributes, variable, "\t\t");
	if (element.tag === "text") {
		lines.push(`\t\t${variable}.Text = ${templateValue(element.text ?? "")}`);
	} else if (element.tag === "button") {
		lines.push(`\t\t${variable}.Text = ${templateValue(element.children.length === 0 ? element.text ?? "" : "")}`);
	} else if (element.tag === "image") {
		lines.push(`\t\t${variable}.Image = ${templateValue(element.attributes.src ?? "")}`);
	} else if (element.tag === "video") {
		lines.push(`\t\t${variable}.Video = ${templateValue(element.attributes.src ?? "")}`);
	}
	lines.push(`\t\tCollectionService:AddTag(${variable}, "LumlBase")`);
	for (const className of (element.attributes.class ?? "").trim().split(/\s+/).filter(Boolean)) {
		lines.push(`\t\tCollectionService:AddTag(${variable}, ${luaString(className)})`);
	}
	emitDirectStyleHelpers(lines, info, layoutOrder, "\t\t");
	lines.push(`\t\t${variable}.Parent = ${wrapper ?? parent}`);
	if (wrapper) emitInnerMarginBox(lines, variable, wrapper, margins, "\t\t", responsiveBindings);
	emitResponsiveStyleBindings(lines, info, wrapper ?? parent, responsiveBindings, "\t\t");
	const childInfos = element.children.flatMap((child, sourceOrder) => {
		if (child.tag === "link" || child.tag === "template" || child.tag === "property") return [];
		return [{
			element: child,
			variable: `template_${variable}_${child.tag}_${child.position.line}_${child.position.column}`,
			parent: info,
			sourceOrder,
			rules,
			isTemplate: true,
		}];
	});
	const childOrders = computeLayoutOrders(childInfos);
	for (const childInfo of childInfos) {
		emitTemplateNode(
			lines,
			childInfo.element,
			childInfo.variable,
			generatedParent(childInfo, variable),
			info,
			rules,
			childOrders.get(childInfo),
			childInfo.sourceOrder,
			responsiveBindings,
		);
	}
}

function emitDirectStyleHelpers(
	lines: string[],
	info: NodeInfo,
	layoutOrder?: number,
	indent = "\t",
): void {
	const declarations = effectiveDeclarations(info);
	if (declarations.display?.value === "flex") {
		const flow = flowVariable(info);
		const row = declarations["flex-direction"]?.value !== "column";
		const justify = declarations["justify-content"]?.value ?? "start";
		const align = declarations["align-items"]?.value ?? "stretch";
		const gap = declarations.gap ? dimension(declarations.gap.value) ?? { scale: 0, offset: 0 } : { scale: 0, offset: 0 };
		lines.push(`${indent}local ${flow} = Runtime.managed(Instance.new("Frame"))`);
		lines.push(`${indent}${flow}.Name = ${luaString(`__MochiFlow_${info.variable}`)}`);
		lines.push(`${indent}${flow}.BackgroundTransparency = 1`);
		lines.push(`${indent}${flow}.BorderSizePixel = 0`);
		lines.push(`${indent}${flow}.Position = UDim2.new(0, 0, 0, 0)`);
		if (isVerticalFlexScroll(info)) {
			lines.push(`${indent}${flow}.AutomaticSize = Enum.AutomaticSize.Y`);
			lines.push(`${indent}${flow}.Size = UDim2.new(1, 0, 0, 0)`);
		} else {
			lines.push(`${indent}${flow}.Size = UDim2.new(1, 0, 1, 0)`);
		}
		lines.push(`${indent}${flow}.Parent = ${info.variable}`);
		lines.push(`${indent}local layout_${info.variable} = Runtime.managed(Instance.new("UIListLayout"))`);
		lines.push(`${indent}layout_${info.variable}.SortOrder = Enum.SortOrder.LayoutOrder`);
		lines.push(`${indent}layout_${info.variable}.FillDirection = Enum.FillDirection.${row ? "Horizontal" : "Vertical"}`);
		lines.push(`${indent}layout_${info.variable}.Wraps = false`);
		const initialGap = isVerticalFlexScroll(info)
			? `UDim.new(0, ${number(gap.offset)})`
			: `UDim.new(${number(gap.scale)}, 0)`;
		lines.push(`${indent}layout_${info.variable}.Padding = ${initialGap}`);
		const mainAlignment = justify === "center" ? "Center" : justify === "end"
			? row ? "Right" : "Bottom"
			: row ? "Left" : "Top";
		if (row) {
			lines.push(`${indent}layout_${info.variable}.HorizontalAlignment = Enum.HorizontalAlignment.${mainAlignment}`);
		} else {
			lines.push(`${indent}layout_${info.variable}.VerticalAlignment = Enum.VerticalAlignment.${mainAlignment}`);
		}
		if (justify === "space-between") {
			const axis = row ? "HorizontalFlex" : "VerticalFlex";
			lines.push(`${indent}layout_${info.variable}.${axis} = Enum.UIFlexAlignment.SpaceBetween`);
		}
		const cross = align === "center" ? "Center" : align === "end" ? (row ? "Bottom" : "Right") : (row ? "Top" : "Left");
		const crossProperty = row ? "VerticalAlignment" : "HorizontalAlignment";
		lines.push(`${indent}layout_${info.variable}.${crossProperty} = Enum.${crossProperty}.${cross}`);
		const lineAlignment = align === "center" ? "Center" : align === "end" ? "End" : align === "start" ? "Start" : "Stretch";
		lines.push(`${indent}layout_${info.variable}.ItemLineAlignment = Enum.ItemLineAlignment.${lineAlignment}`);
		lines.push(`${indent}layout_${info.variable}.Parent = ${flow}`);
	}

	const minWidth = declarations["min-width"] ? Number.parseFloat(declarations["min-width"].value) : 0;
	const maxWidth = declarations["max-width"] ? Number.parseFloat(declarations["max-width"].value) : 1_000_000;
	const minHeight = declarations["min-height"] ? Number.parseFloat(declarations["min-height"].value) : 0;
	const maxHeight = declarations["max-height"] ? Number.parseFloat(declarations["max-height"].value) : 1_000_000;
	const margins = spacingValues(info, "margin");
	if (declarations["min-width"] || declarations["max-width"] ||
		declarations["min-height"] || declarations["max-height"]) {
		const item = hasMargins(info) ? marginWrapperVariable(info) : info.variable;
		const widthMargins = margins.left + margins.right;
		const heightMargins = margins.top + margins.bottom;
		lines.push(`${indent}local sizeConstraint_${item} = Runtime.managed(Instance.new("UISizeConstraint"))`);
		lines.push(`${indent}sizeConstraint_${item}.MinSize = Vector2.new(${number(minWidth + widthMargins)}, ${number(minHeight + heightMargins)})`);
		lines.push(`${indent}sizeConstraint_${item}.MaxSize = Vector2.new(${number(maxWidth + widthMargins)}, ${number(maxHeight + heightMargins)})`);
		lines.push(`${indent}sizeConstraint_${item}.Parent = ${item}`);
	}

	const grow = declarations["flex-grow"];
	const shrink = declarations["flex-shrink"];
	const alignSelf = declarations["align-self"]?.value;
	if (grow || shrink || (alignSelf && alignSelf !== "auto")) {
		const item = hasMargins(info) ? marginWrapperVariable(info) : info.variable;
		const flexItem = `flexItem_${item}`;
		lines.push(`${indent}local ${flexItem} = Runtime.managed(Instance.new("UIFlexItem"))`);
		if (grow || shrink) {
			lines.push(`${indent}${flexItem}.FlexMode = Enum.UIFlexMode.Custom`);
			lines.push(`${indent}${flexItem}.GrowRatio = ${number(grow ? Number.parseFloat(grow.value) : 0)}`);
			lines.push(`${indent}${flexItem}.ShrinkRatio = ${number(shrink ? Number.parseFloat(shrink.value) : 1)}`);
		}
		if (alignSelf && alignSelf !== "auto") {
			const lineAlignment = alignSelf === "center" ? "Center" : alignSelf === "end" ? "End" :
				alignSelf === "start" ? "Start" : "Stretch";
			lines.push(`${indent}${flexItem}.ItemLineAlignment = Enum.ItemLineAlignment.${lineAlignment}`);
		}
		lines.push(`${indent}${flexItem}.Parent = ${item}`);
	}

	if (layoutOrder !== undefined) {
		const item = hasMargins(info) ? marginWrapperVariable(info) : info.variable;
		lines.push(`${indent}${item}.LayoutOrder = ${layoutOrder}`);
	}

	if (!hasMargins(info)) {
		const basis = declarations["flex-basis"]?.value;
		if (basis && basis !== "auto") {
			const size = flexItemSize(info);
			lines.push(`${indent}${info.variable}.Size = UDim2.new(${number(size.width.scale)}, 0, ${number(size.height.scale)}, 0)`);
		}
	}

	const paddingProperties = ["padding-top", "padding-right", "padding-bottom", "padding-left"] as const;
	if (paddingProperties.some((property) => declarations[property])) {
		const padding = paddingProperties.map((property) => boxSpacing(declarations[property]?.value ?? "0"));
		lines.push(`${indent}local padding_${info.variable} = Runtime.managed(Instance.new("UIPadding"))`);
		for (const [index, side] of ["Top", "Right", "Bottom", "Left"].entries()) {
			lines.push(`${indent}padding_${info.variable}.Padding${side} = UDim.new(0, 0)`);
		}
		const paddingParent = isVerticalFlexScroll(info) ? flowVariable(info) : info.variable;
		lines.push(`${indent}padding_${info.variable}.Parent = ${paddingParent}`);
	}

	if (declarations["border-radius"]) {
		lines.push(`${indent}local corner_${info.variable} = Runtime.managed(Instance.new("UICorner"))`);
		lines.push(`${indent}corner_${info.variable}.CornerRadius = UDim.new(0, 0)`);
		lines.push(`${indent}corner_${info.variable}.Parent = ${info.variable}`);
	}

}

function emitMarginWrapper(
	lines: string[],
	info: NodeInfo,
	parent: string,
	indent: string,
): string | null {
	if (!hasMargins(info)) return null;
	const margins = spacingValues(info, "margin");
	const declarations = effectiveDeclarations(info);
	const { width: baseWidth, height: baseHeight } = flexItemSize(info);
	const variable = marginWrapperVariable(info);
	lines.push(`${indent}local ${variable} = Runtime.managed(Instance.new("Frame"))`);
	lines.push(`${indent}${variable}.Name = ${luaString(`__MochiMargin_${info.variable}`)}`);
	lines.push(`${indent}${variable}.BackgroundTransparency = 1`);
	lines.push(`${indent}${variable}.BorderSizePixel = 0`);
	lines.push(
		`${indent}${variable}.Size = UDim2.new(${number(baseWidth.scale)}, 0, ${number(baseHeight.scale)}, 0)`,
	);
	if (declarations.width?.value === "auto" || declarations.height?.value === "auto") {
		const automaticSize = declarations.width?.value === "auto"
			? declarations.height?.value === "auto" ? "XY" : "X"
			: "Y";
		lines.push(`${indent}${variable}.AutomaticSize = Enum.AutomaticSize.${automaticSize}`);
	}
	lines.push(`${indent}${variable}.Parent = ${parent}`);
	return variable;
}

function flexItemSize(info: NodeInfo): { width: Dimension; height: Dimension } {
	const declarations = effectiveDeclarations(info);
	const width = dimension(declarations.width?.value ?? "100px") ?? { scale: 0, offset: 100 };
	const height = dimension(declarations.height?.value ?? "100px") ?? { scale: 0, offset: 100 };
	const basis = declarations["flex-basis"]?.value;
	if (basis && basis !== "auto" && info.parent && isFlexContainer(info.parent)) {
		const size = dimension(basis);
		if (size) {
			return isRowFlexContainer(info.parent)
				? { width: size, height }
				: { width, height: size };
		}
	}
	return { width, height };
}

function generatedParent(info: NodeInfo, fallback: string): string {
	if (info.parent && isFlexContainer(info.parent) && isFlowItem(info)) {
		return flowVariable(info.parent);
	}
	return fallback;
}

function isFlexContainer(info: NodeInfo): boolean {
	return effectiveDeclarations(info).display?.value === "flex";
}

function isVerticalFlexScroll(info: NodeInfo): boolean {
	const declarations = effectiveDeclarations(info);
	return info.element.tag === "scroll" &&
		declarations.display?.value === "flex" &&
		declarations["flex-direction"]?.value === "column";
}

function isRowFlexContainer(info: NodeInfo): boolean {
	return effectiveDeclarations(info)["flex-direction"]?.value !== "column";
}

function isFlowItem(info: NodeInfo): boolean {
	const declarations = effectiveDeclarations(info);
	return declarations.display?.value !== "none" && declarations.position?.value !== "absolute";
}

function flowVariable(info: NodeInfo): string {
	return `flow_${info.variable}`;
}

function computeLayoutOrders(infos: NodeInfo[]): Map<NodeInfo, number> {
	const grouped = new Map<NodeInfo, NodeInfo[]>();
	for (const info of infos) {
		if (!info.parent || !isFlexContainer(info.parent) || !isFlowItem(info)) continue;
		const siblings = grouped.get(info.parent) ?? [];
		siblings.push(info);
		grouped.set(info.parent, siblings);
	}
	const orders = new Map<NodeInfo, number>();
	for (const siblings of grouped.values()) {
		siblings.sort((left, right) => {
			const leftOrder = Number.parseInt(effectiveDeclarations(left).order?.value ?? "0", 10);
			const rightOrder = Number.parseInt(effectiveDeclarations(right).order?.value ?? "0", 10);
			return leftOrder - rightOrder || left.sourceOrder - right.sourceOrder;
		});
		siblings.forEach((info, index) => orders.set(info, index + 1));
	}
	return orders;
}

function emitInnerMarginBox(
	lines: string[],
	variable: string,
	wrapper: string,
	margins: BoxSpacing,
	indent: string,
	bindings: string,
): void {
	const horizontal = margins.left + margins.right;
	const vertical = margins.top + margins.bottom;
	lines.push(`${indent}${variable}.Position = UDim2.new(0, 0, 0, 0)`);
	lines.push(`${indent}${variable}.Size = UDim2.new(1, 0, 1, 0)`);
	if (horizontal !== 0 || vertical !== 0) {
		emitResponsiveBinding(lines, wrapper, variable, bindings, indent, [
			`${variable}.Position = UDim2.new(${number(margins.left)} / parentSize.X, 0, ${number(margins.top)} / parentSize.Y, 0)`,
			`${variable}.Size = UDim2.new(1 - ${number(horizontal)} / parentSize.X, 0, 1 - ${number(vertical)} / parentSize.Y, 0)`,
		]);
	}
}

interface BoxSpacing {
	top: number;
	right: number;
	bottom: number;
	left: number;
}

function spacingValues(info: NodeInfo, prefix: "margin" | "padding"): BoxSpacing {
	const declarations = effectiveDeclarations(info);
	return {
		top: boxSpacing(declarations[`${prefix}-top`]?.value ?? "0"),
		right: boxSpacing(declarations[`${prefix}-right`]?.value ?? "0"),
		bottom: boxSpacing(declarations[`${prefix}-bottom`]?.value ?? "0"),
		left: boxSpacing(declarations[`${prefix}-left`]?.value ?? "0"),
	};
}

function boxSpacing(value: string): number {
	return value === "0" ? 0 : Number.parseFloat(value);
}

function hasMargins(info: NodeInfo): boolean {
	const margins = spacingValues(info, "margin");
	return margins.top !== 0 || margins.right !== 0 || margins.bottom !== 0 || margins.left !== 0;
}

function marginWrapperVariable(info: NodeInfo): string {
	return `margin_${info.variable}`;
}

function selectorThroughGeneratedLayers(selector: string, info: NodeInfo): string | null {
	const parts = selector.split(">").map((part) => part.trim());
	if (parts.length < 2 || parts.some((part) => !part)) return null;
	const insertedByEdge: string[][] = [];
	let child = info;
	let changed = false;
	for (let index = parts.length - 1; index > 0; index--) {
		if (!matchesSelector(child, parts[index])) return null;
		const parent = child.parent;
		if (!parent || !matchesSelector(parent, parts[index - 1])) return null;
		const inserted: string[] = [];
		if (isFlexContainer(parent) && isFlowItem(child)) {
			inserted.push(`#__MochiFlow_${parent.variable}`);
			if (hasMargins(child)) inserted.push(`#__MochiMargin_${child.variable}`);
		}
		changed = changed || inserted.length > 0;
		insertedByEdge[index - 1] = inserted;
		child = parent;
	}
	if (!changed) return null;
	return parts.reduce((rewritten, part, index) => {
		if (index === 0) return part;
		return `${rewritten} > ${[...insertedByEdge[index - 1], part].join(" > ")}`;
	}, "");
}

function generatedSelectorVariants(nodes: NodeInfo[], selector: string): string[] {
	const variants = new Set<string>();
	for (const info of nodes) {
		if (!matchesSelector(info, selector)) continue;
		const rewritten = selectorThroughGeneratedLayers(selector, info);
		if (rewritten) variants.add(rewritten);
	}
	return [...variants];
}

function effectiveDeclarations(info: NodeInfo): Record<string, StyleDeclaration> {
	const result: Record<string, StyleDeclaration> = {};
	const matching = info.rules
		.map((rule, order) => ({ rule, order, specificity: selectorSpecificity(rule.selector) }))
		.filter(({ rule }) => !/:hover|:active/.test(rule.selector) && matchesSelector(info, rule.selector))
		.sort((left, right) => left.specificity - right.specificity || left.order - right.order);
	for (const { rule } of matching) {
		for (const declaration of rule.declarations) {
			result[declaration.property] = declaration;
		}
	}
	return result;
}

function absolutePositionProperties(info: NodeInfo): Record<string, string> | null {
	const declarations = effectiveDeclarations(info);
	if (declarations.position?.value !== "absolute") return null;
	const right = declarations.right ? dimensionOrZero(declarations.right.value) : null;
	const left = declarations.left ? dimensionOrZero(declarations.left.value) : null;
	const bottom = declarations.bottom ? dimensionOrZero(declarations.bottom.value) : null;
	const top = declarations.top ? dimensionOrZero(declarations.top.value) : null;
	const x = right
		? { scale: 1 - right.scale, offset: -right.offset }
		: left ?? { scale: 0, offset: 0 };
	const y = bottom
		? { scale: 1 - bottom.scale, offset: -bottom.offset }
		: top ?? { scale: 0, offset: 0 };
	return {
		Position: `UDim2.new(${number(x.scale)}, 0, ${number(y.scale)}, 0)`,
		AnchorPoint: `Vector2.new(${right ? 1 : 0}, ${bottom ? 1 : 0})`,
	};
}

function emitResponsiveStyleBindings(
	lines: string[],
	info: NodeInfo,
	parent: string,
	bindings: string,
	indent: string,
): void {
	const declarations = effectiveDeclarations(info);
	const margins = spacingValues(info, "margin");
	const hasWrapper = hasMargins(info);
	const size = flexItemSize(info);
	const width = {
		scale: size.width.scale,
		offset: size.width.offset + (hasWrapper ? margins.left + margins.right : 0),
	};
	const height = {
		scale: size.height.scale,
		offset: size.height.offset + (hasWrapper ? margins.top + margins.bottom : 0),
	};
	if (width.offset !== 0 || height.offset !== 0) {
		const target = hasWrapper ? marginWrapperVariable(info) : info.variable;
		const verticalScrollParent = info.parent && isVerticalFlexScroll(info.parent) ? info.parent : null;
		const heightSize = verticalScrollParent
			? `${number(height.scale)}, ${number(height.offset)}`
			: `${scaleExpression(height, "Y")}, 0`;
		const sizeParent = verticalScrollParent ? verticalScrollParent.variable : parent;
		emitResponsiveBinding(lines, sizeParent, target, bindings, indent, [
			`${target}.Size = UDim2.new(${scaleExpression(width, "X")}, 0, ${heightSize})`,
		]);
	}

	if (declarations.display?.value === "flex" && declarations.gap) {
		const gap = dimension(declarations.gap.value);
		const verticalScrollFlow = isVerticalFlexScroll(info);
		if (gap && (gap.offset !== 0 || (verticalScrollFlow && gap.scale !== 0))) {
			const row = declarations["flex-direction"]?.value !== "column";
			const axis = row ? "X" : "Y";
			const layout = `layout_${info.variable}`;
			const gapPixels = gap.offset === 0
				? `${number(gap.scale)} * parentSize.Y`
				: `${number(gap.scale)} * parentSize.Y + ${number(gap.offset)}`;
			const gapParent = verticalScrollFlow ? info.variable : flowVariable(info);
			const gapSize = verticalScrollFlow
				? `UDim.new(0, ${gapPixels})`
				: `UDim.new(${scaleExpression(gap, axis)}, 0)`;
			emitResponsiveBinding(lines, gapParent, layout, bindings, indent, [
				`${layout}.Padding = ${gapSize}`,
			]);
		}
	}

	const paddingValues = [
		boxSpacing(declarations["padding-top"]?.value ?? "0"),
		boxSpacing(declarations["padding-right"]?.value ?? "0"),
		boxSpacing(declarations["padding-bottom"]?.value ?? "0"),
		boxSpacing(declarations["padding-left"]?.value ?? "0"),
	];
	if (paddingValues.some((value) => value > 0)) {
		const padding = `padding_${info.variable}`;
		const verticalScrollFlow = isVerticalFlexScroll(info);
		const paddingParent = verticalScrollFlow ? flowVariable(info) : info.variable;
		const top = verticalScrollFlow
			? `UDim.new(0, ${number(paddingValues[0])})`
			: `UDim.new(${number(paddingValues[0])} / parentSize.Y, 0)`;
		const bottom = verticalScrollFlow
			? `UDim.new(0, ${number(paddingValues[2])})`
			: `UDim.new(${number(paddingValues[2])} / parentSize.Y, 0)`;
		emitResponsiveBinding(lines, info.variable, padding, bindings, indent, [
			`${padding}.PaddingTop = ${top}`,
			`${padding}.PaddingRight = UDim.new(${number(paddingValues[1])} / parentSize.X, 0)`,
			`${padding}.PaddingBottom = ${bottom}`,
			`${padding}.PaddingLeft = UDim.new(${number(paddingValues[3])} / parentSize.X, 0)`,
		]);
	}

	const radius = declarations["border-radius"]
		? dimensionOrZero(declarations["border-radius"].value)
		: null;
	if (radius?.offset) {
		const corner = `corner_${info.variable}`;
		emitResponsiveBinding(lines, info.variable, corner, bindings, indent, [
			`${corner}.CornerRadius = UDim.new(${number(radius.offset)} / math.min(parentSize.X, parentSize.Y), 0)`,
		]);
	}

	emitResponsiveShadowBindings(lines, info, bindings, indent);

	if (declarations.position?.value !== "absolute") return;
	const right = declarations.right ? dimensionOrZero(declarations.right.value) : null;
	const left = declarations.left ? dimensionOrZero(declarations.left.value) : null;
	const bottom = declarations.bottom ? dimensionOrZero(declarations.bottom.value) : null;
	const top = declarations.top ? dimensionOrZero(declarations.top.value) : null;
	if (![right, left, bottom, top].some((value) => value !== null && value.offset !== 0)) return;
	const x = right
		? inverseScaleExpression(right, "X")
		: scaleExpression(left ?? { scale: 0, offset: 0 }, "X");
	const y = bottom
		? inverseScaleExpression(bottom, "Y")
		: scaleExpression(top ?? { scale: 0, offset: 0 }, "Y");
	emitResponsiveBinding(lines, parent, info.variable, bindings, indent, [
		`${info.variable}.Position = UDim2.new(${x}, 0, ${y}, 0)`,
	]);
}

function emitResponsiveShadowBindings(
	lines: string[],
	info: NodeInfo,
	bindings: string,
	indent: string,
): void {
	const responsiveRules = responsiveShadowRules(info);
	if (responsiveRules.length === 0) return;

	const tag = `responsiveShadowTag_${info.variable}`;
	const tagSelector = `responsiveShadowSelector_${info.variable}`;
	if (info.isTemplate) {
		lines.push(`${indent}responsiveShadowTagCounter += 1`);
		lines.push(`${indent}local ${tag} = "MochiResponsiveShadow_" .. tostring(responsiveShadowTagCounter)`);
		lines.push(`${indent}local ${tagSelector} = "." .. ${tag}`);
	} else {
		const literalTag = `MochiResponsiveShadow_${info.variable}`;
		lines.push(`${indent}local ${tag} = ${luaString(literalTag)}`);
		lines.push(`${indent}local ${tagSelector} = ${luaString(`.${literalTag}`)}`);
	}
	lines.push(`${indent}CollectionService:AddTag(${info.variable}, ${tag})`);

	for (const [index, responsiveRule] of responsiveRules.entries()) {
		const ruleVariable = `shadowRule_${info.variable}_${index + 1}`;
		const selector = responsiveRule.selectorPrefix
			? `${luaString(responsiveRule.selectorPrefix)} .. ${tagSelector} .. ${luaString(responsiveRule.selectorSuffix)}`
			: `${tagSelector} .. ${luaString(responsiveRule.selectorSuffix)}`;
		lines.push(`${indent}local ${ruleVariable} = Runtime.addStyleRule(styleSheet, ${selector}, ${responsiveRule.priority}, {`);
		for (const [property, value] of Object.entries(shadowProperties(responsiveRule.shadow, false))) {
			lines.push(`${indent}\t[${luaString(property)}] = ${value},`);
		}
		lines.push(`${indent}})`);
		const statements = [
			`${ruleVariable}:SetProperties({`,
			...Object.entries(shadowProperties(responsiveRule.shadow, true))
				.map(([property, value]) => `\t\t[${luaString(property)}] = ${value},`),
			`})`,
		];
		emitResponsiveBinding(lines, info.variable, ruleVariable, bindings, indent, statements);
	}
}

function responsiveShadowRules(info: NodeInfo): Array<{
	shadow: NonNullable<ReturnType<typeof parseBoxShadow>>;
	selectorPrefix: string;
	selectorSuffix: string;
	priority: number;
}> {
	const responsiveRules: Array<{
		shadow: NonNullable<ReturnType<typeof parseBoxShadow>>;
		selectorPrefix: string;
		selectorSuffix: string;
		priority: number;
	}> = [];
	const declarations = effectiveDeclarations(info);
	const baseShadow = declarations["box-shadow"]
		? parseBoxShadow(declarations["box-shadow"].value)
		: null;
	if (baseShadow) {
		responsiveRules.push({
			shadow: baseShadow,
			selectorPrefix: "",
			selectorSuffix: "::UIShadow",
			priority: 1_000_000,
		});
	}

	const rankedRules = info.rules
		.map((rule, order) => ({ rule, order, specificity: selectorSpecificity(rule.selector) }))
		.sort((left, right) => left.specificity - right.specificity || left.order - right.order);
	for (const [index, { rule }] of rankedRules.entries()) {
		if (!/:(?:hover|active)\b/.test(rule.selector)) continue;
		const selector = rule.selector.replace(/:(?:hover|active)\b/g, "").trim();
		if (!matchesSelector(info, selector)) continue;
		const declaration = [...rule.declarations].reverse().find((item) => item.property === "box-shadow");
		const shadow = declaration ? parseBoxShadow(declaration.value) : null;
		if (shadow) {
			const rewritten = responsiveShadowSelectorParts(rule.selector);
			responsiveRules.push({
				shadow,
				selectorPrefix: rewritten.prefix,
				selectorSuffix: rewritten.suffix,
				priority: 1_000_001 + index,
			});
		}
	}
	return responsiveRules;
}

function responsiveShadowSelectorParts(selector: string): { prefix: string; suffix: string } {
	const parts = selector.trim().replace(/>/g, " > ").split(/\s+/);
	const target = parts.pop() ?? "";
	const targetStates = target.match(/:(?:hover|active)\b/g) ?? [];
	const hasChildCombinator = parts.at(-1) === ">";
	const ancestorParts = hasChildCombinator ? parts.slice(0, -1) : parts;
	const prefix = ancestorParts.length === 0
		? ""
		: `${robloxSelector(ancestorParts.join(" "))}${hasChildCombinator ? " > " : " >> "}`;
	const states = targetStates.map((state) => state === ":hover" ? ":Hover" : ":Press").join("");
	return { prefix, suffix: `${states}::UIShadow` };
}

function shadowProperties(
	shadow: NonNullable<ReturnType<typeof parseBoxShadow>>,
	responsive: boolean,
): Record<string, string> {
	const blur = responsive
		? `${number(shadow.blur)} / math.min(parentSize.X, parentSize.Y)`
		: "0";
	const offsetX = responsive ? `${number(shadow.x)} / parentSize.X` : "0";
	const offsetY = responsive ? `${number(shadow.y)} / parentSize.Y` : "0";
	const spreadX = responsive ? `${number(shadow.spread)} / parentSize.X` : "0";
	const spreadY = responsive ? `${number(shadow.spread)} / parentSize.Y` : "0";
	return {
		BlurRadius: `UDim.new(${blur}, 0)`,
		Offset: `UDim2.new(${offsetX}, 0, ${offsetY}, 0)`,
		Spread: `UDim2.new(${spreadX}, 0, ${spreadY}, 0)`,
		Color: /^#[\da-f]{6}$/i.test(shadow.color)
			? `Color3.fromHex(${luaString(shadow.color.slice(1))})`
			: mochicolorToLua(shadow.colorValue),
		Transparency: number(1 - shadow.colorValue.a),
		Enabled: "true",
		Inset: shadow.inset ? "true" : "false",
	};
}

function emitResponsiveMarkupBindings(
	lines: string[],
	info: NodeInfo,
	bindings: string,
): void {
	const parent = info.parent?.variable ?? "screen";
	if (info.element.tag === "corner" && info.element.attributes.radius !== undefined) {
		const radius = Number.parseFloat(info.element.attributes.radius);
		if (Number.isFinite(radius) && radius > 0) {
			emitResponsiveBinding(lines, parent, info.variable, bindings, "\t", [
				`${info.variable}.CornerRadius = UDim.new(${number(radius)} / math.min(parentSize.X, parentSize.Y), 0)`,
			]);
		}
	}
	if (info.element.tag !== "padding") return;
	const statements: string[] = [];
	for (const [attribute, property, axis] of [
		["top", "PaddingTop", "Y"],
		["right", "PaddingRight", "X"],
		["bottom", "PaddingBottom", "Y"],
		["left", "PaddingLeft", "X"],
	] as const) {
		const value = Number.parseFloat(info.element.attributes[attribute] ?? "0");
		if (Number.isFinite(value) && value > 0) {
			statements.push(`${info.variable}.${property} = UDim.new(${number(value)} / parentSize.${axis}, 0)`);
		}
	}
	if (statements.length > 0) {
		emitResponsiveBinding(lines, parent, info.variable, bindings, "\t", statements);
	}
}

function emitResponsiveBinding(
	lines: string[],
	parent: string,
	target: string,
	bindings: string,
	indent: string,
	statements: string[],
): void {
	lines.push(`${indent}table.insert(${bindings}, {`);
	lines.push(`${indent}\tparent = ${parent},`);
	lines.push(`${indent}\ttarget = ${target},`);
	lines.push(`${indent}\tupdate = function(parentSize)`);
	for (const statement of statements) {
		lines.push(`${indent}\t\t${statement}`);
	}
	lines.push(`${indent}\tend,`);
	lines.push(`${indent}})`);
}

function scaleExpression(value: Dimension, axis: "X" | "Y"): string {
	if (value.offset === 0) return number(value.scale);
	const offset = `${number(value.offset)} / parentSize.${axis}`;
	return value.scale === 0 ? offset : `${number(value.scale)} + ${offset}`;
}

function inverseScaleExpression(value: Dimension, axis: "X" | "Y"): string {
	const expression = scaleExpression(value, axis);
	return value.scale === 0 ? `1 - ${expression}` : `1 - (${expression})`;
}

function inheritedTextProperties(info: NodeInfo): Record<string, string> {
	if (!["text", "button", "input"].includes(info.element.tag)) return {};
	const chain: NodeInfo[] = [];
	for (let ancestor = info.parent; ancestor; ancestor = ancestor.parent) {
		chain.unshift(ancestor);
	}
	chain.push(info);

	const computed: Record<string, StyleDeclaration> = {};
	for (const node of chain) {
		const declarations = effectiveDeclarations(node);
		for (const property of ["color", "font-size", "overflow", "font-family"]) {
			if (declarations[property]) computed[property] = declarations[property];
		}
	}

	const properties: Record<string, string> = {};
	if (computed.color) {
		const color = parseMochiColor(computed.color.value);
		if (color) {
			properties.TextColor3 = /^#[\da-f]{6}$/i.test(computed.color.value)
				? `Color3.fromHex(${luaString(computed.color.value.slice(1))})`
				: mochicolorToLua(color);
			properties.TextTransparency = number(1 - color.a);
		}
	}
	if (computed["font-size"]) {
		properties.TextSize = number(parseFloat(computed["font-size"].value));
	}
	if (computed["font-family"]) {
		properties.FontFace = `Font.fromEnum(Enum.Font.${fontEnum(computed["font-family"].value)})`;
	}
	return properties;
}

function luaSelectorName(info: NodeInfo): string {
	const suffix = info.isTemplate ? info.variable : info.variable.slice(4);
	return info.element.attributes.id ?? `${info.element.tag}_${suffix}`;
}

function worldAdorneeExpression(pathValue: string | undefined): string {
	if (!pathValue) return "workspace";
	const segments = pathValue.split(".").filter(Boolean);
	if (segments.length === 0) return "workspace";
	let expression = segments[0] === "workspace" ? "workspace" : `game:GetService(${luaString(segments[0])})`;
	for (const segment of segments.slice(segments[0] === "workspace" ? 1 : 1)) {
		expression = `${expression}:WaitForChild(${luaString(segment)})`;
	}
	return expression;
}

function dynamicTextSelectors(info: NodeInfo, selector: string): string[] {
	const chain: NodeInfo[] = [info];
	for (let ancestor = info.parent; ancestor; ancestor = ancestor.parent) {
		chain.push(ancestor);
	}
	const selectors = new Set<string>();
	for (const matchedNode of chain) {
		if (!matchesSelector(matchedNode, selector)) continue;
		const matchedSelector = selectorWithTargetIdentity(selector, matchedNode);
		const rewritten = matchedNode === info
			? selectorThroughGeneratedLayers(matchedSelector, info)
			: null;
		selectors.add(rewritten ?? (matchedNode === info
			? matchedSelector
			: `${matchedSelector} #${luaSelectorName(info)}`));
	}
	return [...selectors];
}

function selectorWithTargetIdentity(selector: string, info: NodeInfo): string {
	const trimmed = selector.trim();
	const lastStart = Math.max(trimmed.lastIndexOf(" "), trimmed.lastIndexOf(">")) + 1;
	const target = trimmed.slice(lastStart);
	const states = target.match(/:(?:hover|active)/g)?.join("") ?? "";
	return `${trimmed.slice(0, lastStart)}#${luaSelectorName(info)}${states}`;
}

function textStyleProperties(declarations: StyleDeclaration[]): Record<string, string> {
	const properties: Record<string, string> = {};
	for (const declaration of declarations) {
		switch (declaration.property) {
			case "color":
				{
					const color = parseMochiColor(declaration.value);
					if (color) {
						properties.TextColor3 = /^#[\da-f]{6}$/i.test(declaration.value)
							? `Color3.fromHex(${luaString(declaration.value.slice(1))})`
							: mochicolorToLua(color);
						properties.TextTransparency = number(1 - color.a);
					}
				}
				break;
			case "font-size":
				properties.TextSize = number(parseFloat(declaration.value));
				break;
			case "font-family":
				properties.FontFace = `Font.fromEnum(Enum.Font.${fontEnum(declaration.value)})`;
				break;
		}
	}
	return properties;
}

function styleRuleProperties(declarations: StyleDeclaration[], isUiRoot = false): Record<string, string> {
	const result: Record<string, string> = {};
	const sizes: { width?: Dimension | null; height?: Dimension | null } = {};
	for (const declaration of declarations) {
		switch (declaration.property) {
			case "width":
				sizes.width = dimension(declaration.value);
				if (declaration.value === "auto") result.AutomaticSize = "Enum.AutomaticSize.X";
				break;
			case "height":
				sizes.height = dimension(declaration.value);
				if (declaration.value === "auto") result.AutomaticSize = "Enum.AutomaticSize.Y";
				break;
			case "overflow":
				result.ClipsDescendants = String(declaration.value === "hidden");
				break;
			case "background":
				if (parseLinearGradient(declaration.value)) {
					result.BackgroundColor3 = "Color3.new(1, 1, 1)";
					result.BackgroundTransparency = "0";
				} else {
					const color = parseMochiColor(declaration.value);
					if (color) {
						result.BackgroundColor3 = /^#[\da-f]{6}$/i.test(declaration.value)
							? `Color3.fromHex(${luaString(declaration.value.slice(1))})`
							: mochicolorToLua(color);
						result.BackgroundTransparency = number(1 - color.a);
					}
				}
				break;
			case "color":
			case "font-size":
			case "font-family":
				break;
			case "display":
				if (declaration.value === "none") result[isUiRoot ? "Enabled" : "Visible"] = "false";
				break;
			case "left":
			case "right":
			case "top":
			case "bottom":
			case "anchor":
			case "min-width":
			case "max-width":
			case "min-height":
			case "max-height":
			case "flex-grow":
			case "flex-shrink":
			case "flex-basis":
			case "align-self":
			case "order":
			case "flex-direction":
			case "position":
			case "gap":
			case "justify-content":
			case "align-items":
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
			case "border-radius":
			case "border":
				break;
		}
	}
	if (sizes.width || sizes.height) {
		const width = sizes.width ?? { scale: 0, offset: 100 };
		const height = sizes.height ?? { scale: 0, offset: 100 };
		result.Size = `UDim2.new(${number(width.scale)}, 0, ${number(height.scale)}, 0)`;
	}
	return result;
}

function styleComponentProperties(declarations: StyleDeclaration[]): Record<string, Record<string, string>> {
	const result: Record<string, Record<string, string>> = {};
	for (const declaration of declarations) {
		if (declaration.property === "border-radius") {
			const radius = dimensionOrZero(declaration.value);
			if (radius) {
				result.UICorner = {
					...(result.UICorner ?? {}),
					CornerRadius: `UDim.new(${number(radius.scale)}, 0)`,
				};
			}
		}
		if (declaration.property === "border") {
			const border = declaration.value.match(/^((?:\d+\.?\d*|\.\d+)px) solid (.+)$/i);
			if (border) {
				const color = parseMochiColor(border[2]);
				if (color) {
				result.UIStroke = {
					Color: /^#[\da-f]{6}$/i.test(border[2])
						? `Color3.fromHex(${luaString(border[2].slice(1))})`
						: mochicolorToLua(color),
					Transparency: number(1 - color.a),
					Thickness: number(Number.parseFloat(border[1])),
					ApplyStrokeMode: "Enum.ApplyStrokeMode.Border",
				};
				}
			}
		}
		if (declaration.property === "background") {
			const gradient = parseLinearGradient(declaration.value);
			if (gradient) {
				const colorKeys = gradient.stops.map((stop) => `ColorSequenceKeypoint.new(${number(stop.offset)}, ${mochicolorToLua(stop.color)})`).join(", ");
				const transparencyKeys = gradient.stops.map((stop) => `NumberSequenceKeypoint.new(${number(stop.offset)}, ${number(1 - stop.color.a)})`).join(", ");
				result.UIGradient = {
					Color: `ColorSequence.new({${colorKeys}})`,
					Transparency: `NumberSequence.new({${transparencyKeys}})`,
					Rotation: number(gradient.angle),
				};
			}
		}
	}
	return result;
}

function parseBoxShadow(value: string): { inset: boolean; x: number; y: number; blur: number; spread: number; color: string; colorValue: MochiColor } | null {
	const tokens = value.trim().split(/\s+/);
	let inset = false;
	if (tokens[0]?.toLowerCase() === "inset") {
		inset = true;
		tokens.shift();
	}
	const color = tokens.pop();
	if (!color) return null;
	const colorValue = parseMochiColor(color);
	if (!colorValue) return null;
	if (tokens.length < 2 || tokens.length > 4) return null;
	const lengths = tokens.map((token) => {
		const match = token.match(/^(-?(?:\d+(?:\.\d*)?|\.\d+)px|0)$/);
		return match ? Number.parseFloat(token) : null;
	});
	if (lengths.some((length) => length === null || !Number.isFinite(length))) return null;
	const [x, y, blur = 0, spread = 0] = lengths as number[];
	return { inset, x, y, blur, spread, color, colorValue };
}

function mochicolorToLua(color: MochiColor): string {
	return `Color3.new(${number(color.r)}, ${number(color.g)}, ${number(color.b)})`;
}

function emitAdvancedProperties(lines: string[], element: LumlElement, variable: string, indent: string, nodes: NodeInfo[]): void {
	for (const property of element.children) {
		if (property.tag !== "property") continue;
		const name = property.attributes.name;
		const type = property.attributes.type ?? "string";
		const value = property.attributes.value;
		if (!name || !/^[A-Za-z_][A-Za-z0-9]*$/.test(name)) continue;
		let luaValue = "nil";
		if (type === "boolean") luaValue = value === "true" ? "true" : "false";
		else if (type === "number") luaValue = Number.isFinite(Number(value)) ? number(Number(value)) : "nil";
		else if (type === "enum") luaValue = property.attributes.enum && value
			? `Enum.${property.attributes.enum}.${value}`
			: "nil";
		else if (type === "color") {
			const color = parseMochiColor(value ?? "");
			luaValue = color ? mochicolorToLua(color) : "nil";
		} else if (type === "instance") {
			const target = nodes.find((node) => node.element.attributes.id === property.attributes.id);
			luaValue = target?.variable ?? "nil";
		} else luaValue = luaString(value ?? "");
		lines.push(`${indent}${variable}.${name} = ${luaValue}`);
	}
}

function emitMarkupAttributes(lines: string[], attributes: Record<string, string>, variable: string, indent: string): void {
	const booleans: Record<string, string> = {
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
	for (const [attribute, property] of Object.entries(booleans)) {
		if (attributes[attribute] !== undefined) {
			lines.push(`${indent}${variable}.${property} = ${attributes[attribute] === "true" ? "true" : "false"}`);
		}
	}
	const numbers: Record<string, string> = {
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
	};
	for (const [attribute, property] of Object.entries(numbers)) {
		if (attributes[attribute] !== undefined) lines.push(`${indent}${variable}.${property} = ${number(Number(attributes[attribute]))}`);
	}
	if (attributes["z-index-behavior"] !== undefined) {
		lines.push(`${indent}${variable}.ZIndexBehavior = Enum.ZIndexBehavior.${attributes["z-index-behavior"]}`);
	}
	if (attributes["text-truncate"] !== undefined) {
		lines.push(`${indent}${variable}.TextTruncate = Enum.TextTruncate.${attributes["text-truncate"]}`);
	}
	if (attributes["automatic-canvas-size"] !== undefined) {
		lines.push(`${indent}${variable}.AutomaticCanvasSize = Enum.AutomaticSize.${attributes["automatic-canvas-size"]}`);
	}
	if (attributes["scroll-direction"] !== undefined) {
		lines.push(`${indent}${variable}.ScrollingDirection = Enum.ScrollingDirection.${attributes["scroll-direction"]}`);
	}
	if (attributes["elastic-behavior"] !== undefined) {
		lines.push(`${indent}${variable}.ElasticBehavior = Enum.ElasticBehavior.${attributes["elastic-behavior"]}`);
	}
	if (attributes["scale-type"] !== undefined) {
		lines.push(`${indent}${variable}.ScaleType = Enum.ScaleType.${attributes["scale-type"]}`);
	}
	if (attributes["sizing-mode"] !== undefined) {
		lines.push(`${indent}${variable}.SizingMode = Enum.SurfaceGuiSizingMode.${attributes["sizing-mode"]}`);
	}
	if (attributes["fill-direction"] !== undefined) {
		lines.push(`${indent}${variable}.FillDirection = Enum.FillDirection.${attributes["fill-direction"]}`);
	}
	if (attributes["horizontal-alignment"] !== undefined) {
		lines.push(`${indent}${variable}.HorizontalAlignment = Enum.HorizontalAlignment.${attributes["horizontal-alignment"]}`);
	}
	if (attributes["vertical-alignment"] !== undefined) {
		lines.push(`${indent}${variable}.VerticalAlignment = Enum.VerticalAlignment.${attributes["vertical-alignment"]}`);
	}
	if (attributes["sort-order"] !== undefined) {
		lines.push(`${indent}${variable}.SortOrder = Enum.SortOrder.${attributes["sort-order"]}`);
	}
	if (attributes.radius !== undefined) {
		lines.push(`${indent}${variable}.CornerRadius = UDim.new(0, 0)`);
	}
	if (attributes.thickness !== undefined) {
		lines.push(`${indent}${variable}.Thickness = ${number(Number(attributes.thickness))}`);
	}
	if (attributes.ratio !== undefined) {
		lines.push(`${indent}${variable}.AspectRatio = ${number(Number(attributes.ratio))}`);
	}
	if (attributes["min-text-size"] !== undefined) {
		lines.push(`${indent}${variable}.MinTextSize = ${number(Number(attributes["min-text-size"]))}`);
	}
	if (attributes["max-text-size"] !== undefined) {
		lines.push(`${indent}${variable}.MaxTextSize = ${number(Number(attributes["max-text-size"]))}`);
	}
	for (const [attribute, property] of Object.entries({
		top: "PaddingTop",
		right: "PaddingRight",
		bottom: "PaddingBottom",
		left: "PaddingLeft",
	})) {
		if (attributes[attribute] !== undefined) {
			lines.push(`${indent}${variable}.${property} = UDim.new(0, 0)`);
		}
	}
}

function addRule(lines: string[], selector: string, priority: number, properties: Record<string, string>): void {
	lines.push(`\tRuntime.addStyleRule(styleSheet, ${luaString(selector)}, ${priority}, {`);
	for (const [property, value] of Object.entries(properties)) {
		lines.push(`\t\t[${luaString(property)}] = ${value},`);
	}
	lines.push(`\t})`);
}

function robloxSelector(selector: string): string {
	const tagMap: Record<string, string> = {
		ui: "ScreenGui", frame: "Frame", scroll: "ScrollingFrame", text: "TextLabel",
		button: "TextButton", input: "TextBox", image: "ImageLabel",
	};
	const tokens = selector.match(/#[A-Za-z_][A-Za-z0-9_-]*|\.[A-Za-z_][A-Za-z0-9_-]*|:[A-Za-z-]+|[A-Za-z][A-Za-z0-9_-]*|>|\s+/g) ?? [];
	let output = "";
	let hadSpace = false;
	for (const token of tokens) {
		if (/^\s+$/.test(token)) {
			hadSpace = true;
		} else if (token === ">") {
			output = `${output.trimEnd()} > `;
			hadSpace = false;
		} else {
			if (hadSpace && output.length > 0 && !output.endsWith(" > ")) {
				output = `${output.trimEnd()} >> `;
			}
			const mapped = token.startsWith(":")
				? token === ":hover" ? ":Hover" : token === ":active" ? ":Press" : token
				: tagMap[token] ?? token;
			output += mapped;
			hadSpace = false;
		}
	}
	return output.trim();
}

export function robloxSelectorForPreview(selector: string): string {
	return robloxSelector(selector);
}

function selectorSpecificity(selector: string): number {
	const ids = (selector.match(/#[A-Za-z_][A-Za-z0-9_-]*/g) ?? []).length;
	const classes = (selector.match(/\.[A-Za-z_][A-Za-z0-9_-]*/g) ?? []).length +
		(selector.match(/:(?:hover|active)\b/g) ?? []).length;
	const tags = selector.split(/\s+|>/).filter((part) => /^[A-Za-z]/.test(part)).length;
	return ids * 1_000_000 + classes * 1_000 + tags;
}

function matchesSimpleSelector(element: LumlElement, selector: string): boolean {
	const tokens = selector.match(/#[A-Za-z_][A-Za-z0-9_-]*|\.[A-Za-z_][A-Za-z0-9_-]*|:[A-Za-z-]+|[A-Za-z][A-Za-z0-9_-]*/g) ?? [];
	const stripped = selector.replace(/#[A-Za-z_][A-Za-z0-9_-]*|\.[A-Za-z_][A-Za-z0-9_-]*|:[A-Za-z-]+|[A-Za-z][A-Za-z0-9_-]*/g, "");
	if (stripped.length > 0 || tokens.length === 0) return false;
	return tokens.every((token) => {
		if (token.startsWith("#")) return element.attributes.id === token.slice(1);
		if (token.startsWith(".")) return (element.attributes.class ?? "").split(/\s+/).includes(token.slice(1));
		if (token.startsWith(":")) return token === ":hover" || token === ":active";
		return element.tag === token;
	});
}

function matchesSelector(info: NodeInfo, selector: string): boolean {
	const parts = selector.trim().replace(/>/g, " > ").split(/\s+/);
	if (parts.length === 0) return false;
	let current: NodeInfo | null = info;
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
			while (current && !matchesSimpleSelector(current.element, compound)) {
				current = current.parent;
			}
			if (!current) return false;
			index -= 1;
		}
	}
	return true;
}

function dimension(value: string): Dimension | null {
	const simple = value.match(/^(-?(?:\d+\.?\d*|\.\d+))(px|%)$/);
	if (simple) {
		const amount = Number(simple[1]);
		return simple[2] === "%"
			? { scale: amount / 100, offset: 0 }
			: { scale: 0, offset: amount };
	}
	const calc = value.match(/^calc\(\s*(-?(?:\d+\.?\d*|\.\d+))(px|%)\s*([+-])\s*(\d+\.?\d*|\.\d+)(px|%)\s*\)$/);
	if (!calc) return null;
	const left = Number(calc[1]) * (calc[2] === "%" ? 0.01 : 1);
	const right = Number(calc[4]) * (calc[5] === "%" ? 0.01 : 1) * (calc[3] === "+" ? 1 : -1);
	return {
		scale: (calc[2] === "%" ? left : 0) + (calc[5] === "%" ? right : 0),
		offset: (calc[2] === "px" ? left : 0) + (calc[5] === "px" ? right : 0),
	};
}

function dimensionOrZero(value: string): Dimension | null {
	return value === "0" ? { scale: 0, offset: 0 } : dimension(value);
}

function udim(value: Dimension): string {
	return `UDim.new(${number(value.scale)}, ${number(value.offset)})`;
}

function number(value: number): string {
	return Number.isInteger(value) ? String(value) : String(Number(value.toFixed(6)));
}

function fontEnum(name: string): string {
	return name === "SourceSansPro" ? "SourceSans" : name;
}

function luaString(value: string): string {
	let escaped = '"';
	for (const character of value) {
		const code = character.codePointAt(0) ?? 0;
		if (character === "\\") escaped += "\\\\";
		else if (character === '"') escaped += '\\"';
		else if (character === "\n") escaped += "\\n";
		else if (character === "\r") escaped += "\\r";
		else if (character === "\t") escaped += "\\t";
		else if (code < 32 || code === 127) escaped += `\\${String(code).padStart(3, "0")}`;
		else escaped += character;
	}
	return `${escaped}"`;
}

function templateValue(value: string): string {
	const pattern = /\{([A-Za-z_][A-Za-z0-9_]*)\}/g;
	const parts: string[] = [];
	let lastIndex = 0;
	for (const match of value.matchAll(pattern)) {
		const index = match.index ?? 0;
		if (index > lastIndex) parts.push(luaString(value.slice(lastIndex, index)));
		parts.push(`tostring(data[${luaString(match[1])}])`);
		lastIndex = index + match[0].length;
	}
	if (lastIndex < value.length) parts.push(luaString(value.slice(lastIndex)));
	return parts.length > 0 ? parts.join(" .. ") : luaString(value);
}
