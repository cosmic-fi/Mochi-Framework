/**
 * @author Cosmic-fi
 * @file src/color.ts
 * @module Mochi Color
 * @description Color implementation for the Mochi Framework.
 * @license MIT
 */

export interface MochiColor {
	r: number;
	g: number;
	b: number;
	a: number;
}

const NAMED_COLORS: Record<string, string> = {
	aliceblue: "f0f8ff", antiquewhite: "faebd7", aqua: "00ffff", aquamarine: "7fffd4", azure: "f0ffff",
	beige: "f5f5dc", bisque: "ffe4c4", black: "000000", blanchedalmond: "ffebcd", blue: "0000ff",
	blueviolet: "8a2be2", brown: "a52a2a", burlywood: "deb887", cadetblue: "5f9ea0", chartreuse: "7fff00",
	chocolate: "d2691e", coral: "ff7f50", cornflowerblue: "6495ed", cornsilk: "fff8dc", crimson: "dc143c",
	cyan: "00ffff", darkblue: "00008b", darkcyan: "008b8b", darkgoldenrod: "b8860b", darkgray: "a9a9a9",
	darkgreen: "006400", darkgrey: "a9a9a9", darkkhaki: "bdb76b", darkmagenta: "8b008b", darkolivegreen: "556b2f",
	darkorange: "ff8c00", darkorchid: "9932cc", darkred: "8b0000", darksalmon: "e9967a", darkseagreen: "8fbc8f",
	darkslateblue: "483d8b", darkslategray: "2f4f4f", darkslategrey: "2f4f4f", darkturquoise: "00ced1",
	darkviolet: "9400d3", deeppink: "ff1493", deepskyblue: "00bfff", dimgray: "696969", dimgrey: "696969",
	dodgerblue: "1e90ff", firebrick: "b22222", floralwhite: "fffaf0", forestgreen: "228b22", fuchsia: "ff00ff",
	gainsboro: "dcdcdc", ghostwhite: "f8f8ff", gold: "ffd700", goldenrod: "daa520", gray: "808080",
	green: "008000", greenyellow: "adff2f", grey: "808080", honeydew: "f0fff0", hotpink: "ff69b4",
	indianred: "cd5c5c", indigo: "4b0082", ivory: "fffff0", khaki: "f0e68c", lavender: "e6e6fa",
	lavenderblush: "fff0f5", lawngreen: "7cfc00", lemonchiffon: "fffacd", lightblue: "add8e6", lightcoral: "f08080",
	lightcyan: "e0ffff", lightgoldenrodyellow: "fafad2", lightgray: "d3d3d3", lightgreen: "90ee90",
	lightgrey: "d3d3d3", lightpink: "ffb6c1", lightsalmon: "ffa07a", lightseagreen: "20b2aa",
	lightskyblue: "87cefa", lightslategray: "778899", lightslategrey: "778899", lightsteelblue: "b0c4de",
	lightyellow: "ffffe0", lime: "00ff00", limegreen: "32cd32", linen: "faf0e6", magenta: "ff00ff",
	maroon: "800000", mediumaquamarine: "66cdaa", mediumblue: "0000cd", mediumorchid: "ba55d3",
	mediumpurple: "9370db", mediumseagreen: "3cb371", mediumslateblue: "7b68ee", mediumspringgreen: "00fa9a",
	mediumturquoise: "48d1cc", mediumvioletred: "c71585", midnightblue: "191970", mintcream: "f5fffa",
	mistyrose: "ffe4e1", moccasin: "ffe4b5", navajowhite: "ffdead", navy: "000080", oldlace: "fdf5e6",
	olive: "808000", olivedrab: "6b8e23", orange: "ffa500", orangered: "ff4500", orchid: "da70d6",
	palegoldenrod: "eee8aa", palegreen: "98fb98", paleturquoise: "afeeee", palevioletred: "db7093",
	papayawhip: "ffefd5", peachpuff: "ffdab9", peru: "cd853f", pink: "ffc0cb", plum: "dda0dd",
	powderblue: "b0e0e6", purple: "800080", rebeccapurple: "663399", red: "ff0000", rosybrown: "bc8f8f",
	royalblue: "4169e1", saddlebrown: "8b4513", salmon: "fa8072", sandybrown: "f4a460", seagreen: "2e8b57",
	seashell: "fff5ee", sienna: "a0522d", silver: "c0c0c0", skyblue: "87ceeb", slateblue: "6a5acd",
	slategray: "708090", slategrey: "708090", snow: "fffafa", springgreen: "00ff7f", steelblue: "4682b4",
	tan: "d2b48c", teal: "008080", thistle: "d8bfd8", tomato: "ff6347", turquoise: "40e0d0",
	violet: "ee82ee", wheat: "f5deb3", white: "ffffff", whitesmoke: "f5f5f5", yellow: "ffff00",
	yellowgreen: "9acd32",
};

function hexToParts(hex: string): MochiColor | null {
	let normalized = hex.slice(1);
	if (normalized.length === 3 || normalized.length === 4) {
		normalized = [...normalized].map((character) => `${character}${character}`).join("");
	}
	if (!/^(?:[0-9a-f]{6}|[0-9a-f]{8})$/i.test(normalized)) return null;
	const r = Number.parseInt(normalized.slice(0, 2), 16) / 255;
	const g = Number.parseInt(normalized.slice(2, 4), 16) / 255;
	const b = Number.parseInt(normalized.slice(4, 6), 16) / 255;
	const a = normalized.length === 8 ? Number.parseInt(normalized.slice(6, 8), 16) / 255 : 1;
	return { r, g, b, a };
}

function clamp(value: number, minimum = 0, maximum = 1): number {
	return Math.min(maximum, Math.max(minimum, value));
}

function channel(value: string): number | null {
	const trimmed = value.trim();
	const percentage = trimmed.endsWith("%");
	const number = Number.parseFloat(percentage ? trimmed.slice(0, -1) : trimmed);
	if (!Number.isFinite(number)) return null;
	return percentage ? clamp(number / 100) : clamp(number / 255);
}

function alpha(value: string): number | null {
	const trimmed = value.trim();
	if (trimmed.endsWith("%")) {
		const number = Number.parseFloat(trimmed.slice(0, -1));
		return Number.isFinite(number) ? clamp(number / 100) : null;
	}
	const number = Number.parseFloat(trimmed);
	return Number.isFinite(number) ? clamp(number) : null;
}

function hslToRgb(hue: number, saturation: number, lightness: number): MochiColor {
	const h = ((hue % 360) + 360) % 360 / 360;
	const s = clamp(saturation / 100);
	const l = clamp(lightness / 100);
	if (s === 0) return { r: l, g: l, b: l, a: 1 };
	const hueToRgb = (p: number, q: number, t: number): number => {
		let normalized = t;
		if (normalized < 0) normalized += 1;
		if (normalized > 1) normalized -= 1;
		if (normalized < 1 / 6) return p + (q - p) * 6 * normalized;
		if (normalized < 1 / 2) return q;
		if (normalized < 2 / 3) return p + (q - p) * (2 / 3 - normalized) * 6;
		return p;
	};
	const q = l < 0.5 ? l * (1 + s) : l + s - l * s;
	const p = 2 * l - q;
	return { r: hueToRgb(p, q, h + 1 / 3), g: hueToRgb(p, q, h), b: hueToRgb(p, q, h - 1 / 3), a: 1 };
}

function splitFunctionArguments(source: string): string[] {
	return source.split(/,\s*/).flatMap((part) => part.includes("/") ? [part] : [part]);
}

export function parseMochiColor(value: string): MochiColor | null {
	const trimmed = value.trim();
	if (/^transparent$/i.test(trimmed)) return { r: 0, g: 0, b: 0, a: 0 };
	if (/^#[0-9a-f]+$/i.test(trimmed)) return hexToParts(trimmed);

	const named = NAMED_COLORS[trimmed.toLowerCase()];
	if (named) return hexToParts(`#${named}`);

	const rgbMatch = trimmed.match(/^rgba?\(\s*(.+)\s*\)$/i);
	if (rgbMatch) {
		let body = rgbMatch[1].trim();
		let alphaValue = 1;
		if (body.includes("/")) {
			const parts = body.split("/");
			if (parts.length !== 2) return null;
			body = parts[0].trim();
			alphaValue = alpha(parts[1]) ?? -1;
		}
		const channels = body.includes(",") ? body.split(",").map((item) => item.trim()) : body.trim().split(/\s+/);
		if (channels.length === 3 || (channels.length === 4 && !body.includes("/"))) {
			if (channels.length === 4) alphaValue = alpha(channels.pop() ?? "") ?? -1;
		}
		if (channels.length !== 3 || alphaValue < 0) return null;
		const r = channel(channels[0]);
		const g = channel(channels[1]);
		const b = channel(channels[2]);
		if (r === null || g === null || b === null) return null;
		return { r, g, b, a: alphaValue };
	}

	const hslMatch = trimmed.match(/^hsla?\(\s*(.+)\s*\)$/i);
	if (hslMatch) {
		let body = hslMatch[1].trim();
		let alphaValue = 1;
		if (body.includes("/")) {
			const parts = body.split("/");
			if (parts.length !== 2) return null;
			body = parts[0].trim();
			alphaValue = alpha(parts[1]) ?? -1;
		}
		const channels = body.includes(",") ? body.split(",").map((item) => item.trim()) : body.trim().split(/\s+/);
		if (channels.length === 4 && !body.includes("/")) alphaValue = alpha(channels.pop() ?? "") ?? -1;
		if (channels.length !== 3 || alphaValue < 0) return null;
		const hue = Number.parseFloat(channels[0]);
		const saturation = Number.parseFloat(channels[1]);
		const lightness = Number.parseFloat(channels[2]);
		if (!Number.isFinite(hue) || !Number.isFinite(saturation) || !Number.isFinite(lightness)) return null;
		return { ...hslToRgb(hue, saturation, lightness), a: alphaValue };
	}
	return null;
}

export function splitTopLevel(value: string, separator: "," | " " = ","): string[] {
	const result: string[] = [];
	let depth = 0;
	let start = 0;
	for (let index = 0; index < value.length; index += 1) {
		if (value[index] === "(") depth += 1;
		else if (value[index] === ")") depth -= 1;
		else if (depth === 0 && value[index] === separator) {
			result.push(value.slice(start, index).trim());
			start = index + 1;
		}
	}
	result.push(value.slice(start).trim());
	return result.filter(Boolean);
}

export interface MochiGradientStop {
	color: MochiColor;
	offset: number;
}

export interface MochiLinearGradient {
	angle: number;
	stops: MochiGradientStop[];
}

export function parseLinearGradient(value: string): MochiLinearGradient | null {
	const match = value.match(/^linear-gradient\(\s*(.*)\s*\)$/i);
	if (!match) return null;
	const parts = splitTopLevel(match[1]);
	if (parts.length < 2) return null;
	let angle = 90;
	let stopParts = parts;
	const direction = parts[0].trim();
	if (/^(?:to\s+|[-+]?(?:\d+(?:\.\d*)?|\.\d+)deg$)/i.test(direction)) {
		stopParts = parts.slice(1);
		if (/^to\s+/i.test(direction)) {
			const normalized = direction.toLowerCase().replace(/\s+/g, " ");
			const keywords: Record<string, number> = {
				"to right": 90, "to bottom": 180, "to left": 270, "to top": 0,
				"to top right": 45, "to bottom right": 135, "to bottom left": 225, "to top left": 315,
			};
			const cssAngle = keywords[normalized];
			if (cssAngle === undefined) return null;
			angle = (cssAngle - 90 + 360) % 360;
		} else {
			const cssAngle = Number.parseFloat(direction);
			if (!Number.isFinite(cssAngle)) return null;
			angle = (cssAngle - 90 + 360) % 360;
		}
	}
	if (stopParts.length < 2) return null;

	const parsed = stopParts.map((stop) => {
		const position = stop.match(/^(.*)\s+(-?(?:\d+(?:\.\d*)?|\.\d+)%\s*)$/);
		const colorText = position ? position[1].trim() : stop.trim();
		const color = parseMochiColor(colorText);
		const offset = position ? Number.parseFloat(position[2]) / 100 : null;
		return { color, offset };
	});
	if (parsed.some((stop) => !stop.color || stop.offset !== null && (stop.offset < 0 || stop.offset > 1))) return null;
	for (let index = 0; index < parsed.length; index += 1) {
		if (parsed[index].offset === null) parsed[index].offset = index === 0 ? 0 : index === parsed.length - 1 ? 1 : index / (parsed.length - 1);
	}
	return { angle, stops: parsed as MochiGradientStop[] };
}
