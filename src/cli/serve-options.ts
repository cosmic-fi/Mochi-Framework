/**
 * @author Cosmic-fi
 * @file src/cli/serve-options.ts
 * @module Mochi Serve Options
 * @description Serve Options implementation for the Mochi Framework.
 * @license MIT
 */

export interface ServeOptions {
	projectDirectory: string | undefined;
	live: boolean;
}

export function parseServeOptions(args: readonly string[]): ServeOptions {
	let projectDirectory: string | undefined;
	let live = false;

	for (const argument of args) {
		if (argument === "--live") {
			if (live) throw new Error('The "--live" option can only be provided once.');
			live = true;
			continue;
		}
		if (argument.startsWith("-")) {
			throw new Error(`Unknown serve option "${argument}".`);
		}
		if (projectDirectory !== undefined) {
			throw new Error("serve accepts at most one project directory.");
		}
		projectDirectory = argument;
	}

	return { projectDirectory, live };
}
