/**
 * @author Cosmic-fi
 * @file src/cli/open-browser.ts
 * @module Mochi Open Browser
 * @description Open Browser implementation for the Mochi Framework.
 * @license MIT
 */

import { spawn } from "node:child_process";

export const BROWSER_PREVIEW_URL = "http://127.0.0.1:34900/preview";

export function browserOpenCommand(platform: NodeJS.Platform, url: string): {
	command: string;
	args: string[];
} {
	switch (platform) {
		case "win32":
			return { command: "cmd.exe", args: ["/c", "start", "", url] };
		case "darwin":
			return { command: "open", args: [url] };
		case "linux":
			return { command: "xdg-open", args: [url] };
		default:
			throw new Error(`Unsupported platform "${platform}" for opening the browser preview.`);
	}
}

export function openBrowser(url: string): void {
	let command: string;
	let args: string[];
	try {
		({ command, args } = browserOpenCommand(process.platform, url));
	} catch (error) {
		console.error(`Could not open browser preview: ${error instanceof Error ? error.message : String(error)}`);
		return;
	}

	let child: ReturnType<typeof spawn>;
	try {
		child = spawn(command, args, { detached: true, stdio: "ignore" });
	} catch (error) {
		console.error(`Could not open browser preview: ${error instanceof Error ? error.message : String(error)}`);
		return;
	}
	child.once("error", (error) => {
		console.error(`Could not open browser preview: ${error.message}`);
	});
	child.unref();
}
