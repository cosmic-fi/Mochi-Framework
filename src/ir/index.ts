/**
 * @author Cosmic-fi
 * @file src/ir/index.ts
 * @module Mochi Index
 * @description Index implementation for the Mochi Framework.
 * @license MIT
 */

import type { LumlElement, LumlPosition } from "../parser/markup.ts";
import type { StyleDeclaration, StyleRule } from "../parser/style.ts";

export interface UiIR {
	moduleName: string;
	root: LumlElement;
	rules: IRStyleRule[];
}

export interface IRStyleRule {
	selector: string;
	position: LumlPosition;
	declarations: StyleDeclaration[];
}

export function createUiIR(
	moduleName: string,
	root: LumlElement,
	rules: StyleRule[],
): UiIR {
	return {
		moduleName,
		root,
		rules: rules.map((rule) => ({
			selector: rule.selector,
			position: rule.position,
			declarations: rule.declarations.flatMap(expandBoxShorthand),
		})),
	};
}

function expandBoxShorthand(declaration: StyleDeclaration): StyleDeclaration[] {
	if (declaration.property === "place-content") {
		const justify = declaration.value === "stretch" ? "start" : declaration.value;
		return [
			{ ...declaration, property: "justify-content", value: justify },
			{ ...declaration, property: "align-items", value: declaration.value === "stretch" ? "stretch" : declaration.value === "space-between" ? "start" : declaration.value },
		];
	}
	if (declaration.property === "place-items") {
		return [
			{ ...declaration, property: "justify-content", value: declaration.value === "stretch" ? "start" : declaration.value },
			{ ...declaration, property: "align-items", value: declaration.value },
		];
	}
	if (declaration.property === "place-self") {
		return [{ ...declaration, property: "align-self", value: declaration.value }];
	}
	if (declaration.property !== "margin" && declaration.property !== "padding") return [declaration];
	const values = declaration.value.trim().split(/\s+/);
	if (values.length < 1 || values.length > 4) return [declaration];
	const [top, right = top, bottom = top, left = right] = values.length === 1
		? [values[0], values[0], values[0], values[0]]
		: values.length === 2
			? [values[0], values[1], values[0], values[1]]
			: values.length === 3
				? [values[0], values[1], values[2], values[1]]
				: values;
	const prefix = declaration.property;
	return [
		{ ...declaration, property: `${prefix}-top`, value: top },
		{ ...declaration, property: `${prefix}-right`, value: right },
		{ ...declaration, property: `${prefix}-bottom`, value: bottom },
		{ ...declaration, property: `${prefix}-left`, value: left },
	];
}
