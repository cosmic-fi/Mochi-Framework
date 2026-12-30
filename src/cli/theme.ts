/**
 * @author Cosmic-fi
 * @file src/cli/theme.ts
 * @module Mochi Theme
 * @description Theme implementation for the Mochi Framework.
 * @license MIT
 */

export function ansi(text: string, code: string, enabled: boolean): string {
	return enabled ? `\u001b[${code}m${text}\u001b[0m` : text;
}

export function stripAnsi(text: string): string {
	return text.replace(/\u001b\[[0-9;]*m/g, "");
}

export function useColor(stream: NodeJS.WriteStream = process.stdout): boolean {
	if (process.env.NO_COLOR !== undefined) return false;
	if (process.env.FORCE_COLOR !== undefined && process.env.FORCE_COLOR !== "0") return true;
	return Boolean(stream.isTTY);
}

export function accent(text: string, enabled: boolean = useColor()): string {
	return ansi(text, "95", enabled);
}

export function success(text: string, enabled: boolean = useColor()): string {
	return ansi(text, "32", enabled);
}

export function warning(text: string, enabled: boolean = useColor()): string {
	return ansi(text, "33", enabled);
}

export function error(text: string, enabled: boolean = useColor(process.stderr)): string {
	return ansi(text, "31", enabled);
}

export function muted(text: string, enabled: boolean = useColor()): string {
	return ansi(text, "90", enabled);
}

export function bold(text: string, enabled: boolean = useColor()): string {
	return ansi(text, "1", enabled);
}

export function statusLine(symbol: string, label: string, detail = "", enabled: boolean = useColor()): string {
	const detailText = detail ? muted(` ${detail}`, enabled) : "";
	return `${success(symbol, enabled)} ${bold(label, enabled)}${detailText}`;
}
