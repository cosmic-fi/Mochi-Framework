/**
 * @author Cosmic-fi
 * @file tests/runtime.test.ts
 * @module Mochi tests Runtime Test
 * @description Tests for Runtime behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import path from "node:path";
import test from "node:test";

const runtimePath = path.resolve("runtime", "MochiRuntime.luau");

test("ships the helpers required by generated UI modules", async () => {
	const source = await readFile(runtimePath, "utf8");

	assert.match(source, /function Runtime\.managed\(instance\)/);
	assert.match(source, /function Runtime\.addStyleRule\(styleSheet, selector, priority, properties\)/);
	assert.match(source, /return rule/);
	assert.match(source, /function Runtime\.bindResponsive\(screen, bindings\)/);
	assert.match(source, /parent:IsA\("GuiBase2d"\)/);
	assert.match(source, /parent:GetPropertyChangedSignal\("AbsoluteSize"\)/);
	assert.match(source, /function Runtime\.createHandle\(screen, ids, templates, cleanup\)/);
	assert.match(source, /CollectionService:GetTagged\(className\)/);
	assert.match(source, /SetAttribute\("MochiRuntimeManaged", true\)/);
	assert.match(source, /GetAttribute\("MochiRuntimeManaged"\) == true/);
});

test("uses SurfaceGui canvas coordinates for nested responsive parents", async () => {
	const source = await readFile(runtimePath, "utf8");

	assert.match(source, /return parent\.CanvasSize/);
	assert.match(source, /parent\.AbsoluteSize\.X \* surface\.CanvasSize\.X \/ surfaceSize\.X/);
	assert.match(source, /parent\.AbsoluteSize\.Y \* surface\.CanvasSize\.Y \/ surfaceSize\.Y/);
	assert.match(source, /surfaceSize\.X <= 0 or surfaceSize\.Y <= 0/);
	assert.match(source, /return screen\.AbsoluteSize \/ factor/);
	assert.match(source, /return parent\.AbsoluteSize \/ factor/);
});

test("cleans up responsive bindings when the screen was already detached", async () => {
	const source = await readFile(runtimePath, "utf8");
	const start = source.indexOf("function handle:destroy()");
	const end = source.indexOf("return handle", start);
	const destroy = source.slice(start, end);

	assert.match(destroy, /if cleanup then\s*cleanup\(\)\s*cleanup = nil\s*end/);
	assert.ok(destroy.indexOf("if cleanup then") < destroy.indexOf("if screen:GetAttribute"));
});
