/**
 * @author Cosmic-fi
 * @file tests/cli-theme.test.ts
 * @module Mochi tests Cli Theme Test
 * @description Tests for Cli Theme behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import test from "node:test";

import { ansi, stripAnsi, success } from "../src/cli/theme.ts";

test("CLI theme emits ANSI only when explicitly enabled", () => {
	assert.equal(ansi("done", "32", false), "done");
	assert.equal(ansi("done", "32", true), "\u001b[32mdone\u001b[0m");
	assert.equal(success("done", false), "done");
	assert.equal(stripAnsi("\u001b[32mdone\u001b[0m"), "done");
});
