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

test("Studio plugin uses the fixed toolbar icon and Mochi accent", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");

	assert.match(source, /local TOOLBAR_ICON = "rbxassetid:\/\/140467371397819"/);
	assert.match(source, /CreateButton\("Mochi Sync", "Connect to the Mochi project sync server", TOOLBAR_ICON\)/);
	assert.match(source, /local brandMark = Instance\.new\("ImageLabel"\)/);
	assert.match(source, /brandMark\.Image = TOOLBAR_ICON/);
	assert.match(source, /brandMark\.ScaleType = Enum\.ScaleType\.Fit/);
	assert.doesNotMatch(source, /brandMark\.Text = "M"/);
	assert.match(source, /244,\s*119,\s*152/);
	assert.doesNotMatch(source, /MochiToolbarIcon|ToolbarIconInput|Save toolbar icon/);
});

test("preview uses valid Studio style guide color roles", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");

	assert.doesNotMatch(source, /Enum\.StudioStyleGuideColor\.Background\b/);
	assert.match(source, /previewViewport\.BackgroundColor3 = settings\(\)\.Studio\.Theme:GetColor\(Enum\.StudioStyleGuideColor\.MainBackground\)/);
});

test("preview selects compiled UI files from a sidebar and fills the remaining view with zoom controls", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	const controlsStart = source.indexOf("local previewControls =");
	const controlsEnd = source.indexOf("local previewSidebar =", controlsStart);
	const controlsSource = source.slice(controlsStart, controlsEnd);

	assert.match(source, /local PREVIEW_SIDEBAR_WIDTH = 200/);
	assert.match(source, /previewUiList = Instance\.new\("ScrollingFrame"\)/);
	assert.match(source, /ui\.sourceFile/);
	assert.match(controlsSource, /previewControls\.AnchorPoint = Vector2\.new\(1, 0\)/);
	assert.match(controlsSource, /previewControls\.Position = UDim2\.new\(1, 0, 0, 0\)/);
	assert.match(controlsSource, /previewControls\.AutomaticSize = Enum\.AutomaticSize\.X/);
	assert.match(controlsSource, /UIListLayout/);
	assert.match(controlsSource, /createPreviewControl\("ViewportSize", "Phone 390 x 844", 112, previewControls\)/);
	assert.doesNotMatch(controlsSource, /UDim2\.new\(1,\s*-\d+/);
	assert.match(source, /createPreviewControl\("ZoomOut"/);
	assert.match(source, /createPreviewControl\("ZoomIn"/);
	assert.match(source, /createPreviewControl\("ZoomFit"/);
	assert.match(source, /local previewZoom = 1/);
	assert.match(source, /previewViewport\.Size = UDim2\.new\(1, -PREVIEW_SIDEBAR_WIDTH, 1, -PREVIEW_HEADER_HEIGHT\)/);
	assert.doesNotMatch(source, /CreateButton\("Next UI"/);
});

test("preview keeps only the three responsive viewport presets", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	const viewportStart = source.indexOf("local PREVIEW_VIEWPORTS = {");
	const viewportEnd = source.indexOf("\n}", viewportStart);
	const viewportSource = source.slice(viewportStart, viewportEnd);

	assert.match(viewportSource, /name = "Phone", width = 390, height = 844/);
	assert.match(viewportSource, /name = "Tablet", width = 768, height = 1024/);
	assert.match(viewportSource, /name = "Desktop", width = 1365, height = 768/);
	assert.doesNotMatch(viewportSource, /name = "Free"/);
	assert.doesNotMatch(source, /previewDeviceViewportIndex/);
	assert.match(source, /previewViewportIndex = \(previewViewportIndex % #PREVIEW_VIEWPORTS\) \+ 1/);
	assert.match(source, /previewGrid\.Visible = true/);
	assert.match(source, /local spacing = math\.max\(16, 64 \* fitScale \* previewZoom\)/);
	assert.match(source, /local origin = available \/ 2 \+ previewPanOffset/);
	assert.match(source, /line\.Size = UDim2\.new\(0, 1, 1, 0\)/);
	assert.match(source, /line\.Size = UDim2\.new\(1, 0, 0, 1\)/);
});

test("preview pans and wheel-zooms in every viewport mode", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	const wheelStart = source.indexOf("local previewWheelConnection =");
	assert.notEqual(wheelStart, -1);
	const inputStart = source.indexOf("local previewInputBeganConnection =", wheelStart);
	const inputEnd = source.indexOf("plugin.Unloading:Connect", inputStart);
	const wheelSource = source.slice(wheelStart, inputStart);
	const inputSource = source.slice(inputStart, inputEnd);
	const viewportStart = source.indexOf("updatePreviewViewport = function()");
	const viewportEnd = source.indexOf("local function pollPreview", viewportStart);
	const viewportSource = source.slice(viewportStart, viewportEnd);

	assert.match(wheelSource, /previewViewport\.InputChanged:Connect/);
	assert.match(wheelSource, /Vector2\.new\(input\.Position\.X, input\.Position\.Y\) - previewViewport\.AbsolutePosition/);
	assert.doesNotMatch(wheelSource, /GetMouseLocation/);
	assert.match(wheelSource, /local newZoom = math\.clamp\(previewZoom \+ input\.Position\.Z \* 0\.1, 0\.5, 3\)/);
	assert.match(wheelSource, /pointerPosition - artboardCenter\) \* \(1 - zoomRatio\)/);
	assert.match(wheelSource, /previewZoom = newZoom/);
	assert.doesNotMatch(inputSource, /Enum\.UserInputType\.MouseWheel/);
	assert.match(inputSource, /Enum\.UserInputType\.MouseMovement/);
	assert.match(inputSource, /previewViewport\.InputBegan:Connect/);
	assert.match(inputSource, /previewPanel\.InputChanged:Connect/);
	assert.match(inputSource, /previewPanel\.InputEnded:Connect/);
	assert.doesNotMatch(inputSource, /UserInputService\.Input(?:Began|Changed|Ended)/);
	assert.doesNotMatch(inputSource, /previewViewportIndex\s*[~=]=\s*#PREVIEW_VIEWPORTS/);
	assert.match(inputSource, /not isInsidePreviewViewport\(position\)/);
	assert.match(inputSource, /previewPanOffset \+= position - previewLastPanPosition/);
	assert.match(inputSource, /previewRoot\.AbsolutePosition/);
	assert.match(inputSource, /position\.X >= rootPosition\.X/);
	assert.match(inputSource, /position\.Y <= rootPosition\.Y \+ rootSize\.Y then\s+return/);
	assert.match(source, /local viewportPosition = previewViewport\.AbsolutePosition/);
	assert.match(viewportSource, /previewRoot\.Position = UDim2\.fromOffset/);
	assert.doesNotMatch(viewportSource, /if previewViewportIndex == #PREVIEW_VIEWPORTS then/);
});

test("preview Fit recenters the artboard after canvas navigation", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	const fitStart = source.indexOf("previewZoomFitButton.Activated:Connect");
	const fitEnd = source.indexOf("previewSizeButton.Activated", fitStart);
	const fitSource = source.slice(fitStart, fitEnd);
	const navigationEnd = source.indexOf("local previewPanActive =", fitEnd);
	const sizeSource = source.slice(fitEnd, navigationEnd);

	assert.match(fitSource, /previewZoom = 1/);
	assert.match(fitSource, /previewPanOffset = Vector2\.zero/);
	assert.match(fitSource, /updatePreviewViewport\(\)/);
	assert.match(sizeSource, /previewPanOffset = Vector2\.zero/);
});

test("flat world UI previews accept settings that are not renderable on their frame surrogate", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	const validationStart = source.indexOf("local function validatePreviewPayload");
	const renderStart = source.indexOf("local function createPreviewTree", validationStart);
	const renderEnd = source.indexOf("local function displayPreviewUi", renderStart);
	const validationSource = source.slice(validationStart, renderStart);
	const renderSource = source.slice(renderStart, renderEnd);

	assert.match(source, /MaxDistance\s*=\s*true/);
	assert.match(validationSource, /not PREVIEW_PROPERTIES\[propertyName\]/);
	assert.match(renderSource, /node\.className == "SurfaceGui" or node\.className == "BillboardGui"/);
	assert.match(renderSource, /if not \(node\.className == "ViewportFrame" or node\.className == "VideoFrame"\s+or isFlatWorldGui\) then/);
});

test("allows AutoButtonColor on compiled preview buttons", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	const propertyStart = source.indexOf("local PREVIEW_PROPERTIES = {");
	const propertyEnd = source.indexOf("\n}", propertyStart);
	const previewProperties = source.slice(propertyStart, propertyEnd);

	assert.match(previewProperties, /\bAutoButtonColor\s*=\s*true\b/);
});

test("renders static flex layouts and materialized styles in preview protocol v2", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	const validationStart = source.indexOf("local function validatePreviewPayload");
	const renderStart = source.indexOf("local function createPreviewTree", validationStart);
	const pollStart = source.indexOf("local function pollPreview", renderStart);
	const validationSource = source.slice(validationStart, renderStart);
	const renderSource = source.slice(renderStart, pollStart);

	assert.match(validationSource, /previewProtocol ~= 2/);
	assert.match(validationSource, /node\.layout/);
	assert.match(validationSource, /layout\.direction/);
	assert.match(renderSource, /Instance\.new\("UIListLayout"\)/);
	assert.match(renderSource, /Instance\.new\("UIFlexItem"\)/);
	assert.match(renderSource, /Instance\.new\("UIPadding"\)/);
	assert.match(renderSource, /BackgroundTransparency = 1/);
	assert.match(source, /local PREVIEW_CLASSES = \{[\s\S]*?UIListLayout = true/);
	assert.match(source, /\bPadding\s*=\s*true/);
	assert.match(source, /\bFont\s*=\s*true/);
});

test("renders preview content above the artboard background", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	const renderStart = source.indexOf("local function createPreviewTree");
	const renderEnd = source.indexOf("local displayPreviewUi", renderStart);
	const renderSource = source.slice(renderStart, renderEnd);

	assert.match(renderSource, /instance\.ZIndex = math\.max\(instance\.ZIndex, candidateRoot\.ZIndex \+ 1\)/);
});

test("previews disabled ScreenGui roots for inspection", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	const renderStart = source.indexOf("local function createPreviewTree");
	const renderEnd = source.indexOf("local displayPreviewUi", renderStart);
	const renderSource = source.slice(renderStart, renderEnd);

	assert.doesNotMatch(renderSource, /elseif isRoot and propertyName == "Enabled" and propertyValue == false then\s+instance\.Visible = false/);
});

test("renders validated live preview data in an isolated dock widget", async () => {
	const source = await readFile(path.join(pluginRoot, "src", "Plugin.server.luau"), "utf8");
	const validationStart = source.indexOf("local function validatePreviewPayload");
	const renderStart = source.indexOf("local function createPreviewTree", validationStart);
	const pollStart = source.indexOf("local function pollPreview", renderStart);
	const validationSource = source.slice(validationStart, renderStart);
	const renderSource = source.slice(renderStart, pollStart);
	const pollSource = source.slice(pollStart, source.indexOf("toolbarButton.Click", pollStart));

	assert.match(source, /CreateButton\("Mochi Preview"/);
	assert.match(source, /"MochiPreviewWidget"/);
	assert.match(source, /http:\/\/localhost:34900\/v2\/preview/);
	assert.match(validationSource, /previewProtocol ~= 2/);
	assert.match(validationSource, /serverSessionId/);
	assert.match(source, /local MAX_PREVIEW_NODES = 4096/);
	assert.match(source, /local MAX_PREVIEW_DEPTH = 64/);
	assert.match(validationSource, /nodeCount > MAX_PREVIEW_NODES/);
	assert.match(source, /local PREVIEW_CLASSES = \{/);
	assert.match(validationSource, /not PREVIEW_CLASSES\[node\.className\]/);
	assert.match(validationSource, /not PREVIEW_PROPERTIES\[propertyName\]/);
	assert.match(renderSource, /candidateRoot/);
	assert.match(renderSource, /previewViewport/);
	assert.match(pollSource, /candidateRoot\.Parent = previewViewport/);
	assert.doesNotMatch(pollSource, /candidateRoot\.Parent = previewCanvas/);
	assert.match(renderSource, /SurfaceGui/);
	assert.match(renderSource, /BillboardGui/);
	assert.match(renderSource, /ViewportFrame/);
	assert.match(renderSource, /VideoFrame/);
	assert.match(pollSource, /if not previewWidget\.Enabled then/);
	assert.match(pollSource, /HttpService:GetAsync\(PREVIEW_URL/);
	assert.match(pollSource, /serverSessionId/);
	assert.match(pollSource, /previewWidget\.Enabled/);
	assert.doesNotMatch(renderSource, /game:GetService\("(?:Workspace|StarterGui|Players|ReplicatedStorage)"/);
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
