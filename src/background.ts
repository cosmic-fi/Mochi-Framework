/**
 * @author Cosmic-fi
 * @file src/background.ts
 * @module Mochi Background
 * @description Background implementation for the Mochi Framework.
 * @license MIT
 */

import type { LumlDiagnostic } from "./parser/markup.ts";

export interface Background {
	className: string;
	image: string;
	size: "Stretch" | "Crop" | "Fit";
	slice?: number[];
}

const SIZES = { stretch: "Stretch", cover: "Crop", contain: "Fit" } as const;

/**
 * Extracts supported background declarations from LUSS source.
 *
 * @param input - Complete LUSS source to inspect.
 * @param file - Source path used for diagnostics.
 * @returns Remaining style source, extracted backgrounds, and diagnostics.
 * @remarks Removed constructs are blanked to preserve source positions.
 */
export function extractBackgrounds(input: string, file: string) {
	const diagnostics: LumlDiagnostic[] = [];
	const backgrounds: Background[] = [];
	const blank = (text: string) => text.replace(/[^\r\n]/g, "");
	const clean = input.replace(/\/\*[\s\S]*?\*\//g, blank);
	const source = clean.replace(/([^{}]*)\{([^{}]*)\}/g, (_all, selector: string, body: string, index: number) => {
		const found: Record<string, string> = {};
		const next = body.replace(/(?<![\w-])background-(image|size|slice)\s*:\s*([^;}]*);?/g, (declaration, key: string, value: string) => {
			found[key] = value.trim();
			return blank(declaration);
		});
		if (Object.keys(found).length > 0) {
			const fail = (message: string) => diagnostics.push({ file, position: { line: clean.slice(0, index + selector.length).split("\n").length, column: 1 }, message, suggestedFix: 'Example: background-image: url("rbxassetid://123");' });
			const className = selector.trim().match(/^\.([\w-]+)$/)?.[1];
			const image = found.image?.match(/^url\(\s*["']((?:rbxassetid|rbxasset|rbxthumb):\/\/[^"']+)["']\s*\)$/)?.[1];
			const size = found.size ?? "stretch";
			const slice = found.slice?.match(/^(\d+)px\s+(\d+)px\s+(\d+)px$/)?.slice(1).map(Number);
			if (!className) fail("Background images are only supported on a single class selector.");
			else if (!image) fail("background-image needs url() with a Roblox asset address, in the same rule as its options.");
			else if (!Object.hasOwn(SIZES, size)) fail("background-size must be cover, contain or stretch.");
			else if (found.slice && !(slice && slice[1] > slice[0] * 2 && slice[2] > slice[0] * 2)) fail("background-slice takes inset, image width and image height, such as 12px 100px 100px.");
			else backgrounds.push({ className, image, size: SIZES[size as keyof typeof SIZES], slice });
		}
		return `${selector}{${next}}`;
	});
	return { source, backgrounds, diagnostics };
}

export function emitBackgrounds(backgrounds: Background[]): string {
	return backgrounds.map((item) => {
		const slice = item.slice
			? `, slice = Rect.new(${item.slice[0]}, ${item.slice[0]}, ${item.slice[1] - item.slice[0]}, ${item.slice[2] - item.slice[0]})`
			: "";
		return `\tRuntime.backgroundImage(screen, ${JSON.stringify(item.className)}, { image = ${JSON.stringify(item.image)}, scaleType = Enum.ScaleType.${item.size}${slice} })\n`;
	}).join("");
}
