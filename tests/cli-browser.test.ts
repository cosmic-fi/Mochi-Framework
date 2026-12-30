/**
 * @author Cosmic-fi
 * @file tests/cli-browser.test.ts
 * @module Mochi tests Cli Browser Test
 * @description Tests for Cli Browser behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import test from "node:test";

import { browserOpenCommand } from "../src/cli/open-browser.ts";

const previewUrl = "http://127.0.0.1:34900/preview";

test("uses the Windows default-browser launcher", () => {
	assert.deepEqual(browserOpenCommand("win32", previewUrl), {
		command: "cmd.exe",
		args: ["/c", "start", "", previewUrl],
	});
});

test("uses the macOS default-browser launcher", () => {
	assert.deepEqual(browserOpenCommand("darwin", previewUrl), {
		command: "open",
		args: [previewUrl],
	});
});

test("uses the Linux default-browser launcher", () => {
	assert.deepEqual(browserOpenCommand("linux", previewUrl), {
		command: "xdg-open",
		args: [previewUrl],
	});
});

test("rejects unsupported browser-launch platforms", () => {
	assert.throws(() => browserOpenCommand("freebsd", previewUrl), /Unsupported platform.*freebsd/);
});
