/**
 * @author Cosmic-fi
 * @file tests/plugin.test.ts
 * @module Mochi tests Plugin Test
 * @description Tests for Plugin behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { access, readFile } from "node:fs/promises";
import path from "node:path";
import test from "node:test";

const pluginRoot = path.resolve("plugin");

test("Studio plugin is maintained as a native standalone Luau script", async () => {
	await assert.rejects(access(path.join(pluginRoot, "default.project.json")));
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	assert.match(source, /plugin:CreateToolbar\("Mochi"\)/);
	assert.match(source, /http:\/\/localhost:34900\/v2\/sync/);
	assert.doesNotMatch(source, /http:\/\/127\.0\.0\.1:34900/);
	assert.doesNotMatch(source, /^\s*local\s+\w+\s*=\s*require\(/m);
});

test("Studio plugin has no visual preview and retains sync", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");

	assert.match(source, /toolbar:CreateButton\("Mochi Sync"/);
	assert.match(source, /http:\/\/localhost:34900\/v2\/sync/);
	assert.match(source, /plugin\.Unloading:Connect/);
	assert.doesNotMatch(source, /preview/i);
});

test("Studio plugin uses matcha accents with readable button text", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");

	assert.match(source, /local TOOLBAR_ICON = "rbxasset:\/\/textures\/PluginManagement\/Plugins\.png"/);
	assert.match(source, /CreateButton\("Mochi Sync", "Connect to the Mochi project sync server", TOOLBAR_ICON\)/);
	assert.match(source, /local brandMark = Instance\.new\("TextLabel"\)/);
	assert.match(source, /brandMark\.Text = "M"/);
	assert.doesNotMatch(source, /rbxassetid:/);
	assert.doesNotMatch(source, /brandMark\.Image/);
	assert.match(source, /local BRAND_COLOR = Color3\.fromRGB\(168, 214, 114\)/);
	assert.match(source, /brandMark\.BackgroundColor3 = BRAND_COLOR/);
	assert.match(source, /connectButton\.BackgroundColor3 = BRAND_COLOR/);
	assert.match(source, /connectButton\.TextColor3 = Color3\.fromRGB\(22, 27, 46\)/);
	assert.doesNotMatch(source, /MochiToolbarIcon|ToolbarIconInput|Save toolbar icon/);
});

test("project sync validates protocol and project ownership without adopting legacy instances", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");

	assert.match(source, /HttpService:GetAsync/);
	assert.match(source, /requestInFlight/);
	assert.match(source, /task\.wait\(1\)/);
	assert.match(source, /HTTP request failed:\\n/);
	assert.match(source, /tostring\(payloadOrError\)/);
	assert.match(source, /payload\.protocol ~= PROTOCOL/);
	assert.match(source, /PROTOCOL = 2/);
	assert.match(source, /payload\.projectId/);
	assert.match(source, /isProjectId/);
	assert.match(source, /MochiProjectId/);
	assert.match(source, /MochiManaged/);
	assert.doesNotMatch(source, /LumlManaged/);
	assert.match(source, /TryBeginRecording/);
	assert.match(source, /FinishRecording/);
	assert.match(source, /Connect/);
	assert.match(source, /Disconnect/);
	assert.match(source, /diagnostics/);
});

test("validates typed Roblox property decoding", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");

	assert.match(source, /decodePropertyValue/);
	for (const constructor of ["Color3.new", "Vector2.new", "Vector3.new", "UDim.new", "UDim2.new"]) {
		assert.ok(source.includes(constructor), `missing tagged value conversion ${constructor}`);
	}
	assert.match(source, /EnumItem/);
	assert.match(source, /hasExactKeys/);
	assert.match(source, /math\.huge/);
	assert.match(source, /value\["\$type"\]/);
	assert.doesNotMatch(source, /value\.\$type/);
});

test("validates source class combinations and fully qualified project paths", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");

	assert.match(source, /Script node .* is missing its source/);
	assert.match(source, /Only Script, LocalScript, and ModuleScript nodes may have source/);
	assert.match(source, /sourceNode\.className == "DataModel"/);
	assert.match(source, /node\.segments, "\/", 1, #node\.segments - 1/);
});

test("rejects scripts larger than Roblox's Source limit before assigning Source", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	const validationStart = source.indexOf("local function validateNodeInstance");
	const validationEnd = source.indexOf("local function validateRevision", validationStart);
	const validationSource = source.slice(validationStart, validationEnd);

	assert.match(source, /local MAX_SCRIPT_SOURCE_LENGTH = 199999/);
	assert.match(validationSource, /#node\.source > MAX_SCRIPT_SOURCE_LENGTH/);
	assert.ok(
		validationSource.indexOf("#node.source > MAX_SCRIPT_SOURCE_LENGTH")
			< validationSource.indexOf("probe.Source = node.source"),
	);
	assert.match(validationSource, /Split this UI into smaller \.luml files/);
});

test("rejects sparse or non-array protocol lists before reconciliation", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");

	assert.match(source, /validateArray/);
	assert.match(source, /must be a contiguous array/);
});

test("preflights the complete snapshot before beginning one undo recording", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	const applyStart = source.indexOf("local function applyRevision");
	const pollStart = source.indexOf("local function poll", applyStart);
	const applySource = source.slice(applyStart, pollStart);

	assert.ok(applySource.indexOf("pcall(validateRevision") < applySource.indexOf("preflightRevision"));
	assert.ok(applySource.indexOf("preflightRevision") < applySource.indexOf("TryBeginRecording"));
	assert.match(applySource, /FinishRecording\(recording, finishOperation\)/);
	assert.match(source, /requestInFlight then/);
});

test("refuses unmanaged collisions and unsafe stale-parent deletion", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");

	assert.match(source, /unmanaged instance.*No changes were applied/s);
	assert.match(source, /stale managed parent.*unmanaged descendant/is);
	assert.match(source, /MochiManaged/);
	assert.match(source, /GetDescendants\(\)/);
});

test("distinguishes instances managed by another Mochi project", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");

	assert.match(source, /GetAttribute\(PROJECT_ID_ATTRIBUTE\)/);
	assert.match(source, /belongs to another Mochi project/);
	assert.match(source, /restore the original mochi\.project\.json id/i);
});

test("requires explicit confirmation to migrate old project ownership", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");

	assert.match(source, /Confirm override & sync/);
	assert.match(source, /ownershipOverrideButton\.MouseButton1Click:Connect/);
	assert.match(source, /approvedProjectIds\[pending\.ownerProjectId\] = true/);
	assert.match(source, /pcall\(preflightRevision, validated, approvedIds\)/);
	assert.match(source, /applyRevision\(payload, approvedProjectIds\)/);
	assert.match(source, /isManagedForCurrentOrApprovedProject/);
	assert.match(source, /Mochi-managed instances with the old project ID.*absent from the current snapshot will be removed/i);
});

test("stale cleanup is scoped to same-project managed instances and is deepest-first", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");

	assert.match(source, /MochiProjectId/);
	assert.match(source, /isSameProjectManaged/);
	assert.match(source, /staleInstances/);
	assert.match(source, /game:GetDescendants\(\)/);
	assert.match(source, /table\.sort\(staleInstances/);
	assert.match(source, /MANAGED_ATTRIBUTE = "MochiManaged"/);
	assert.match(source, /GetAttribute\(MANAGED_ATTRIBUTE\) == true/);
});

test("rejects ambiguous duplicate-name paths instead of selecting one sibling", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	const lookupStart = source.indexOf("local function getInstanceAtPath");
	const lookupEnd = source.indexOf("local function getParentAtPath", lookupStart);
	const lookupSource = source.slice(lookupStart, lookupEnd);

	assert.match(lookupSource, /GetChildren\(\)/);
	assert.match(lookupSource, /multiple instances.*target path/i);
	assert.doesNotMatch(lookupSource, /FindFirstChild/);
});

test("uses native StarterPlayer script containers as unmanaged parent paths", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	const validationStart = source.indexOf("local function validateRevision");
	const preflightStart = source.indexOf("local function preflightRevision", validationStart);
	const applyStart = source.indexOf("local function applyRevision", preflightStart);
	const validationSource = source.slice(validationStart, preflightStart);
	const preflightSource = source.slice(preflightStart, applyStart);

	assert.match(source, /StarterPlayer\/StarterPlayerScripts/);
	assert.match(source, /StarterPlayer\/StarterCharacterScripts/);
	assert.match(validationSource, /NATIVE_CONTAINER_CLASSES\[parentPath\]/);
	assert.match(preflightSource, /getParentAtPath\(node\.segments\)/);
	assert.match(preflightSource, /nativeContainerClass/);
	assert.match(preflightSource, /parent\.ClassName ~= nativeContainerClass/);
});

test("presents theme-aware sync status, project details, and actionable collisions", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");

	assert.match(source, /ThemeChanged/);
	assert.match(source, /GetColor\(Enum\.StudioStyleGuideColor\.MainBackground\)/);
	assert.match(source, /statusBadge/);
	assert.match(source, /projectNameLabel/);
	assert.match(source, /revisionLabel/);
	assert.match(source, /Target path:/);
	assert.match(source, /Mochi will not overwrite or adopt unmanaged instances/);
});
