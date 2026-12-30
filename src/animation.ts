/**
 * @author Cosmic-fi
 * @file src/animation.ts
 * @module Mochi Animation
 * @description Animation implementation for the Mochi Framework.
 * @license MIT
 */

import type { LumlDiagnostic } from "./parser/markup.ts";

/**
 * Describes one Mochi animation attached to a named UI class.
 *
 * @remarks Frame values stay in CSS form until {@link emitAnimations} converts
 * them into Roblox property values.
 */
export interface Animation {
	className: string;
	frames: { at: number; values: Record<string, string> }[];
	duration: number;
	easing: [string, string];
	count: number;
	alternate: boolean;
	trigger?: "hover" | "active";
}

const EASINGS: Record<string, [string, string]> = {
	linear: ["Linear", "InOut"], "ease-in": ["Quad", "In"], "ease-out": ["Quad", "Out"],
	"ease-in-out": ["Sine", "InOut"], "back-out": ["Back", "Out"], "bounce-out": ["Bounce", "Out"],
};

/**
 * Extracts keyframes and animation declarations from LUSS source.
 *
 * @param input - Complete LUSS source to inspect.
 * @param file - Source path used for diagnostics.
 * @returns Remaining style source, extracted animations, and diagnostics.
 * @remarks Removed constructs are blanked to preserve source positions.
 */
export function extractAnimations(input: string, file: string) {
	const diagnostics: LumlDiagnostic[] = [];
	const animations: Animation[] = [];
	const keyframes = new Map<string, Animation["frames"]>();
	const blank = (text: string) => text.replace(/[^\r\n]/g, "");
	let source = input.replace(/\/\*[\s\S]*?\*\//g, blank);
	const fail = (index: number, message: string) => {
		const before = source.slice(0, index).split("\n");
		diagnostics.push({ file, position: { line: before.length, column: before.at(-1)!.length + 1 }, message, suggestedFix: "Check the animation syntax." });
	};
	const number = (text: string) => (/^-?(\d+\.?\d*|\.\d+)$/.test(text) ? Number(text) : null);

	const valid = (property: string, value: string) => {
		if (property === "scale" || property === "opacity") return number(value) !== null;
		if (property === "rotate") return /^-?(\d+\.?\d*|\.\d+)deg$/.test(value);
		if (["width", "height", "left", "top", "right", "bottom"].includes(property)) return /^-?(\d+\.?\d*|\.\d+)(px|%)$/.test(value);
		if (/^(border-width|border-radius|font-size|gap|padding(-(top|right|bottom|left))?|(min|max)-(width|height))$/.test(property)) return /^(\d+\.?\d*|\.\d+)px$/.test(value);
		if (property === "z-index" || property === "order") return /^-?\d+$/.test(value);
		if (property === "font-family") return /^(Gotham|GothamBold|GothamBlack|Arial|SourceSansPro|BuilderSans|FredokaOne|LuckiestGuy|Bangers|Arcade|Cartoon)$/.test(value);
		if (["background", "color", "border-color"].includes(property)) return /^#[0-9a-fA-F]{6}$/.test(value);
		return false;
	};

	source = source.replace(/@keyframes\s+([\w-]+)\s*\{((?:[^{}]*\{[^{}]*\})*)\s*\}/g, (all, name: string, body: string, index: number) => {
		const frames: Animation["frames"] = [];
		for (const [, stops, declarations] of body.matchAll(/([^{}]+)\{([^{}]*)\}/g)) {
			const values: Record<string, string> = {};
			for (const declaration of declarations.split(";").map((item) => item.trim()).filter(Boolean)) {
				const [property, value = ""] = declaration.split(":").map((item) => item.trim());
				if (valid(property, value)) values[property] = value.replace(/deg$/, "");
				else fail(index, `Unsupported keyframe declaration "${declaration}". Use scale, rotate, opacity, width, height, left, top, border-width, border-radius, border-color, font-size, background or color.`);
			}
			for (const stop of stops.split(",").map((item) => item.trim())) {
				const at = stop === "from" ? 0 : stop === "to" ? 1 : /^\d+(\.\d+)?%$/.test(stop) ? Number.parseFloat(stop) / 100 : -1;
				if (at < 0 || at > 1) fail(index, `Invalid keyframe stop "${stop}".`);
				else frames.push({ at, values });
			}
		}
		if (frames.length < 2) fail(index, `@keyframes ${name} needs at least two stops.`);
		keyframes.set(name, frames.sort((left, right) => left.at - right.at));
		return blank(all);
	});

	source = source.replace(/([^{}]*)\{([^{}]*)\}/g, (all, selector: string, body: string, index: number) => {
		const next = body.replace(/(?<![\w-])animation\s*:\s*([^;}]*);?/g, (declaration, value: string) => {
			const className = selector.trim().match(/^\.([\w-]+)$/)?.[1];
			const [name, ...options] = value.trim().split(/\s+/);
			const frames = keyframes.get(name);
			const animation = { className: className ?? "", frames: frames ?? [], duration: 0, easing: EASINGS["ease-in-out"], count: 1, alternate: false };
			for (const option of options) {
				const time = option.match(/^(\d+\.?\d*|\.\d+)(ms|s)$/);
				if (time) animation.duration = Number(time[1]) / (time[2] === "ms" ? 1000 : 1);
				else if (Object.hasOwn(EASINGS, option)) animation.easing = EASINGS[option];
				else if (option === "infinite") animation.count = -1;
				else if (option === "alternate") animation.alternate = true;
				else if (/^[1-9]\d*$/.test(option)) animation.count = Number(option);
				else fail(index, `Unknown animation option "${option}".`);
			}
			if (!className) fail(index, "animation is only supported on a single class selector such as .card.");
			else if (!frames) fail(index, `No @keyframes named "${name}" in this file.`);
			else if (animation.duration <= 0) fail(index, "animation needs a duration such as 0.6s.");
			else animations.push(animation);
			return blank(declaration);
		});
		return `${selector}{${next}}`;
	});

	const transitions = new Map<string, { duration: number; easing: [string, string] }>();
	source = source.replace(/([^{}]*)\{([^{}]*)\}/g, (all, selector: string, body: string, index: number) => {
		const className = selector.trim().match(/^\.([\w-]+)$/)?.[1];
		const next = body.replace(/(?<![\w-])transition\s*:\s*([^;}]*);?/g, (declaration, value: string) => {
			const transition = { duration: 0, easing: EASINGS["ease-out"] };
			for (const option of value.trim().split(/\s+/)) {
				const time = option.match(/^(\d+\.?\d*|\.\d+)(ms|s)$/);
				if (time) transition.duration = Number(time[1]) / (time[2] === "ms" ? 1000 : 1);
				else if (Object.hasOwn(EASINGS, option)) transition.easing = EASINGS[option];
				else if (option !== "all") fail(index, `Unknown transition option "${option}".`);
			}
			if (!className || transition.duration <= 0) fail(index, "transition needs a single class selector and a duration such as 0.2s.");
			else transitions.set(className, transition);
			return blank(declaration);
		});
		return `${selector}{${next}}`;
	});
	source = source.replace(/([^{}]*)\{([^{}]*)\}/g, (all, selector: string, body: string, index: number) => {
		const match = selector.trim().match(/^\.([\w-]+):(hover|active)$/);
		const transition = match && transitions.get(match[1]);
		if (!match || !transition) return all;
		const values: Record<string, string> = {};
		let kept = blank(body);
		for (const declaration of body.split(";").map((item) => item.trim()).filter(Boolean)) {
			const [property, value = ""] = declaration.split(":").map((item) => item.trim());
			if (valid(property, value)) values[property] = value.replace(/deg$/, "");
			else {
				kept += `${declaration};`;
				fail(index, `"${declaration}" cannot be transitioned.`);
			}
		}
		animations.push({ className: match[1], frames: [{ at: 0, values }], ...transition, count: 1, alternate: false, trigger: match[2] as "hover" | "active" });
		return `${selector}{${kept}}`;
	});

	return { source, animations, diagnostics };
}

/**
 * Emits deterministic Luau calls for compiled Mochi animations.
 *
 * @param animations - Animation definitions produced by {@link extractAnimations}.
 * @returns Luau source that invokes `Runtime.animate` for each definition.
 */
export function emitAnimations(animations: Animation[]): string {
	return animations.map((item) => {
		const frames = item.frames.map((frame) => {
			const values = Object.entries(frame.values).map(([key, value]) =>
{
				const name = key.replace(/-(\w)/g, (_all, letter: string) => letter.toUpperCase());
				if (value.startsWith("#")) return `${name} = Color3.fromHex("${value.slice(1)}")`;
				if (["width", "height", "left", "top", "right", "bottom"].includes(key)) {
					const amount = Number.parseFloat(value);
					return `${name} = UDim.new(${value.endsWith("%") ? `${amount / 100}, 0` : `0, ${amount}`})`;
				}
				if (key === "font-family") return `${name} = Enum.Font.${value}`;
				return `${name} = ${Number.parseFloat(value)}`;
			});
			return `{ at = ${frame.at}, values = { ${values.join(", ")} } }`;
		});
		return `\tRuntime.animate(screen, ${JSON.stringify(item.className)}, { ${frames.join(", ")} }, { duration = ${item.duration}, style = Enum.EasingStyle.${item.easing[0]}, direction = Enum.EasingDirection.${item.easing[1]}, count = ${item.count}, alternate = ${item.alternate}${item.trigger ? `, trigger = "${item.trigger}"` : ""} })\n`;
	}).join("");
}
