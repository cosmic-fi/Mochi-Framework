import assert from "node:assert/strict";
import { mkdtemp, mkdir, readFile, rm, writeFile } from "node:fs/promises";
import os from "node:os";
import path from "node:path";
import test from "node:test";

import { compileProject } from "../src/compiler.ts";

test("emits curated LUML behavior attributes", async () => {
	const root = await createProject(
		'<ui name="Behavior" enabled="false" ignore-inset="true"><frame visible="false" active="true" rotation="12" /></ui>',
		"",
	);
	try {
		const result = await compileProject(path.join(root, "ui"));
		assert.deepEqual(result.diagnostics, []);
		assert.equal(result.files.length, 1);
		assert.match(result.files[0].source, /screen.Enabled = false/);
		assert.match(result.files[0].source, /\.Visible = false/);
		assert.match(result.files[0].source, /\.Active = true/);
		assert.match(result.files[0].source, /\.Rotation = 12/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("emits CSS-style colors and linear-gradient UIGradient components", async () => {
	const root = await createProject(
		'<ui name="Colors"><frame id="panel" class="panel" /></ui>',
		'.panel { background: linear-gradient(to right, #ff8ca8 0%, rgb(42, 42, 47) 100%); color: hsl(345, 100%, 78%); border: 2px solid rgba(255, 140, 168, 0.5); }',
	);
	try {
		const result = await compileProject(path.join(root, "ui"));
		assert.deepEqual(result.diagnostics, []);
		assert.equal(result.files.length, 1);
		assert.match(result.files[0].source, /UIGradient/);
		assert.match(result.files[0].source, /ColorSequence\.new/);
		assert.match(result.files[0].source, /NumberSequence\.new/);
		assert.match(result.files[0].source, /UIStroke/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("emits box-shadow as a Roblox UIShadow component", async () => {
	const root = await createProject(
		'<ui name="Shadows"><frame id="panel" class="panel" /></ui>',
		".panel { box-shadow: 4px 8px 12px #00000080; }",
	);
	try {
		const result = await compileProject(path.join(root, "ui"));
		assert.deepEqual(result.diagnostics, []);
		assert.equal(result.files.length, 1);
		assert.match(result.files[0].source, /UIShadow/);
		assert.match(result.files[0].source, /BlurRadius/);
		assert.match(result.files[0].source, /Offset/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("converts box-shadow dimensions to parent-relative scale bindings", async () => {
	const root = await createProject(
		'<ui name="Shadows"><frame id="panel" class="panel" /></ui>',
		".panel { box-shadow: 4px 8px 12px 2px #00000080; }",
	);
	try {
		const result = await compileProject(path.join(root, "ui"));
		assert.deepEqual(result.diagnostics, []);
		const source = result.files[0].source;
		assert.match(source, /local shadowRule_node1_1 = Runtime\.addStyleRule\(styleSheet, responsiveShadowSelector_node1 \.\. "::UIShadow", 1000000/);
		assert.match(source, /shadowRule_node1_1:SetProperties\(\{/);
		assert.match(source, /\["BlurRadius"\] = UDim\.new\(12 \/ math\.min\(parentSize\.X, parentSize\.Y\), 0\)/);
		assert.match(source, /\["Offset"\] = UDim2\.new\(4 \/ parentSize\.X, 0, 8 \/ parentSize\.Y, 0\)/);
		assert.match(source, /\["Spread"\] = UDim2\.new\(2 \/ parentSize\.X, 0, 2 \/ parentSize\.Y, 0\)/);
		assert.doesNotMatch(source, /UDim2\.new\(0, 4, 0, 8\)/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("keeps hover box-shadow dimensions responsive", async () => {
	const root = await createProject(
		'<ui name="Shadows"><button id="panel" class="panel" /></ui>',
		".panel:hover { box-shadow: 3px 5px 7px 2px #00000080; }",
	);
	try {
		const result = await compileProject(path.join(root, "ui"));
		assert.deepEqual(result.diagnostics, []);
		const source = result.files[0].source;
		assert.match(source, /":Hover::UIShadow"/);
		assert.match(source, /\["BlurRadius"\] = UDim\.new\(7 \/ math\.min\(parentSize\.X, parentSize\.Y\), 0\)/);
		assert.match(source, /\["Offset"\] = UDim2\.new\(3 \/ parentSize\.X, 0, 5 \/ parentSize\.Y, 0\)/);
		assert.doesNotMatch(source, /UDim2\.new\(0, 3, 0, 5\)/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("preserves ancestor hover and active shadow selectors when rebinding sizes", async () => {
	const root = await createProject(
		'<ui name="Shadows"><frame class="stage"><button id="panel" class="panel" /></frame></ui>',
		".stage:hover > .panel { box-shadow: 2px 3px 4px #00000080; }\n.panel:active { box-shadow: 1px 2px 3px #00000080; }",
	);
	try {
		const result = await compileProject(path.join(root, "ui"));
		assert.deepEqual(result.diagnostics, []);
		const source = result.files[0].source;
		assert.match(source, /"\.stage:Hover > " \.\. responsiveShadowSelector_node2 \.\. "::UIShadow"/);
		assert.match(source, /responsiveShadowSelector_node2 \.\. ":Press::UIShadow"/);
		assert.match(source, /\["Offset"\] = UDim2\.new\(2 \/ parentSize\.X, 0, 3 \/ parentSize\.Y, 0\)/);
		assert.match(source, /\["Offset"\] = UDim2\.new\(1 \/ parentSize\.X, 0, 2 \/ parentSize\.Y, 0\)/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("emits additional Roblox GUI element classes", async () => {
	const root = await createProject(
		'<ui name="RichGui"><canvas id="canvas" /><viewport id="viewport" /><video id="video" src="rbxassetid://456" looped="true" playing="false" volume="0.5" /></ui>',
		"",
	);
	try {
		const result = await compileProject(path.join(root, "ui"));
		assert.deepEqual(result.diagnostics, []);
		assert.equal(result.files.length, 1);
		assert.match(result.files[0].source, /Instance\.new\("CanvasGroup"\)/);
		assert.match(result.files[0].source, /Instance\.new\("ViewportFrame"\)/);
		assert.match(result.files[0].source, /Instance\.new\("VideoFrame"\)/);
		assert.match(result.files[0].source, /\.Looped = true/);
		assert.match(result.files[0].source, /\.Volume = 0\.5/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("emits world GUI elements with explicit adornee bindings", async () => {
	const root = await createProject(
		'<ui name="WorldGui"><billboard id="tag" adornee="workspace.Head" always-on-top="true" /><surface id="screen" adornee="workspace.ScreenPart" /></ui>',
		"",
	);
	try {
		const result = await compileProject(path.join(root, "ui"));
		assert.deepEqual(result.diagnostics, []);
		assert.equal(result.files.length, 1);
		assert.match(result.files[0].source, /Instance\.new\("BillboardGui"\)/);
		assert.match(result.files[0].source, /\.Adornee = workspace:WaitForChild\("Head"\)/);
		assert.match(result.files[0].source, /Instance\.new\("SurfaceGui"\)/);
		assert.match(result.files[0].source, /\.Parent = workspace:WaitForChild\("ScreenPart"\)/);
		assert.match(result.files[0].source, /worldStyleLink_node1\.StyleSheet = styleSheet/);
		assert.match(result.files[0].source, /worldStyleLink_node1\.Parent = node1/);
		assert.match(result.files[0].source, /worldStyleLink_node2\.StyleSheet = styleSheet/);
		assert.match(result.files[0].source, /worldStyleLink_node2\.Parent = node2/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("emits native layout and helper tags", async () => {
	const root = await createProject(
		'<ui name="Helpers"><frame id="panel"><grid fill-direction="Vertical" /><corner radius="8" /><stroke thickness="2" /></frame></ui>',
		"",
	);
	try {
		const result = await compileProject(path.join(root, "ui"));
		assert.deepEqual(result.diagnostics, []);
		assert.equal(result.files.length, 1);
		assert.match(result.files[0].source, /Instance\.new\("UIGridLayout"\)/);
		assert.match(result.files[0].source, /Instance\.new\("UICorner"\)/);
		assert.match(result.files[0].source, /Instance\.new\("UIStroke"\)/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("emits typed advanced property elements", async () => {
	const root = await createProject(
		'<ui name="Advanced"><frame id="panel"><property name="Enabled" type="boolean" value="false" /><property name="Rotation" type="number" value="45" /></frame></ui>',
		"",
	);
	try {
		const result = await compileProject(path.join(root, "ui"));
		assert.deepEqual(result.diagnostics, []);
		assert.equal(result.files.length, 1);
		assert.match(result.files[0].source, /\.Enabled = false/);
		assert.match(result.files[0].source, /\.Rotation = 45/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

async function createProject(markup: string, styles: string): Promise<string> {
	const root = await mkdtemp(path.join(os.tmpdir(), "luml-compile-"));
	const inputDir = path.join(root, "ui");
	await mkdir(inputDir);
	const linkedMarkup = markup.includes("<link ")
		? markup
		: markup.replace(/(<ui\b[^>]*>)/, '$1<link href="shop.luss" />');
	await writeFile(path.join(inputDir, "shop.luml"), linkedMarkup, "utf8");
	await writeFile(path.join(inputDir, "shop.luss"), styles, "utf8");
	return root;
}

test("compiles linked markup and LUSS styles to a deterministic Luau module", async () => {
	const root = await createProject(
		'<ui name="Shop"><link href="shop.luss" /><frame id="panel" class="panel"><text id="title">Shop</text></frame></ui>',
		[
			":root {",
			"  --accent: #3b82f6;",
			"}",
			".panel {",
			"  width: 50%;",
			"  height: 400px;",
			"  background: var(--accent);",
			"  display: flex;",
			"  flex-direction: column;",
			"  gap: 8px;",
			"}",
			"#title { color: #ffffff; font-size: 20px; }",
		].join("\n"),
	);

	try {
		const first = await compileProject(path.join(root, "ui"));
		const second = await compileProject(path.join(root, "ui"));

		assert.deepEqual(first.diagnostics, []);
		assert.equal(first.files.length, 1);
		assert.equal(first.files[0].path, "Shop");
		assert.equal(first.files[0].source, second.files[0].source);
		assert.match(first.files[0].source, /Instance\.new\("StyleSheet"\)/);
		assert.match(first.files[0].source, /Instance\.new\("StyleLink"\)/);
		assert.match(first.files[0].source, /require\(script\.Parent\.MochiRuntime\)/);
		assert.match(first.files[0].source, /Runtime\.createHandle\(screen, \{/);
		assert.match(first.files[0].source, /Runtime\.managed\(Instance\.new/);
		assert.match(first.files[0].source, /addStyleRule\(styleSheet, "\.panel"/);
		assert.match(first.files[0].source, /addStyleRule\(styleSheet, "#title"/);
		assert.match(first.files[0].source, /function Shop\.mount\(parent\)/);
		assert.match(first.files[0].source, /if parent == nil then/);
		assert.match(first.files[0].source, /game:GetService\("Players"\)\.LocalPlayer/);
		assert.match(first.files[0].source, /parent = player:WaitForChild\("PlayerGui"\)/);
		assert.match(first.files[0].source, /\["BackgroundColor3"\] = Color3\.fromHex\("3b82f6"\)/);
		assert.match(first.files[0].source, /\["Size"\] = UDim2\.new\(0\.5, 0, 0, 0\)/);
		assert.match(first.files[0].source, /node1\.Size = UDim2\.new\(0\.5, 0, 400 \/ parentSize\.Y, 0\)/);
		assert.match(first.files[0].source, /UIListLayout/);
		assert.match(first.files[0].source, /function Shop\.mount/);
		assert.match(first.files[0].source, /Runtime\.createHandle/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});
test("maps class, id, child, hover, and active selectors", async () => {
	const root = await createProject(
		'<ui name="Shop"><frame id="panel" class="card featured"><text id="title">Item</text></frame></ui>',
		[
			".card { background: #112233; }",
			"#title { color: #ffffff; }",
			".card > text:hover { color: #00ff00; }",
			".card text:active { color: #ff0000; }",
		].join("\n"),
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.diagnostics, []);
		assert.match(result.files[0].source, /CollectionService:AddTag\([^,\n]+, "card"\)/);
		assert.match(result.files[0].source, /CollectionService:AddTag\([^,\n]+, "featured"\)/);
		assert.match(result.files[0].source, /addStyleRule\(styleSheet, "\.card > #title:Hover"/);
		assert.match(result.files[0].source, /addStyleRule\(styleSheet, "\.card >> #title:Press"/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("rejects margins outside flex items with source diagnostics and no output", async () => {
	const root = await createProject(
		'<ui name="Shop"><frame class="panel" /></ui>',
		".panel {\n  margin: 8px;\n}",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.equal(result.files.length, 0);
		assert.equal(result.diagnostics.length, 1);
		assert.equal(result.diagnostics[0].file, "shop.luss");
		assert.deepEqual(result.diagnostics[0].position, { line: 2, column: 3 });
		assert.match(result.diagnostics[0].message, /margin.*flex item/i);
		assert.match(result.diagnostics[0].suggestedFix, /display: flex/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("expands box shorthands in source order and keeps margin wrappers private", async () => {
	const root = await createProject(
		'<ui name="Boxes"><frame class="row"><frame id="rowCard" class="card row-card" /><frame class="one" /><frame class="two" /></frame><frame class="column"><frame id="columnCard" class="card column-card" /><frame class="four" /><template name="Card"><frame class="template-card" /></template></frame></ui>',
		[
			".row { display: flex; flex-direction: row; }",
			".column { display: flex; flex-direction: column; }",
			".card { width: 40px; height: 20px; margin-left: 4px; margin: 1px 2px 3px; margin-left: 5px; padding-top: 0px; padding: 1px 2px 3px 4px; padding-left: 5px; }",
			".one { width: 10px; height: 10px; margin: 6px; padding: 7px; }",
			".two { width: 10px; height: 10px; margin: 1px 2px; padding: 3px 4px; }",
			".four { width: 10px; height: 10px; margin: 1px 2px 3px 4px; padding: 5px 6px 7px 8px; }",
			".template-card { width: 12px; height: 8px; margin: 1px 2px; padding: 3px; }",
			".column > .template-card { background: #778899; }",
			".row > .row-card { background: #112233; }",
			".column > .column-card { background: #445566; }",
		].join("\n"),
	);

	try {
		const first = await compileProject(path.join(root, "ui"));
		const second = await compileProject(path.join(root, "ui"));

		assert.deepEqual(first.diagnostics, []);
		const source = first.files[0].source;
		assert.equal(source, second.files[0].source);
		assert.match(source, /handle\.templates\["Card"\] = function[\s\S]*?local margin_node\d+ = Runtime\.managed\(Instance\.new\("Frame"\)\)/);
		assert.match(source, /\["rowCard"\] = node\d+/);
		assert.match(source, /\["columnCard"\] = node\d+/);
		assert.match(source, /PaddingTop = UDim\.new\(1 \/ parentSize\.Y, 0\)/);
		assert.match(source, /PaddingRight = UDim\.new\(2 \/ parentSize\.X, 0\)/);
		assert.match(source, /PaddingBottom = UDim\.new\(3 \/ parentSize\.Y, 0\)/);
		assert.match(source, /PaddingLeft = UDim\.new\(5 \/ parentSize\.X, 0\)/);
		assert.match(source, /PaddingTop = UDim\.new\(7 \/ parentSize\.Y, 0\)/);
		assert.match(source, /PaddingRight = UDim\.new\(4 \/ parentSize\.X, 0\)/);
		assert.match(source, /PaddingLeft = UDim\.new\(8 \/ parentSize\.X, 0\)/);
		assert.match(source, /Size = UDim2\.new\(1 - 7 \/ parentSize\.X, 0, 1 - 4 \/ parentSize\.Y, 0\)/);
		assert.match(source, /margin_node\d+\.Size = UDim2\.new\(47 \/ parentSize\.X, 0, 24 \/ parentSize\.Y, 0\)/);
		assert.match(source, /margin_node\d+\.Size = UDim2\.new\(22 \/ parentSize\.X, 0, 22 \/ parentSize\.Y, 0\)/);
		assert.match(source, /margin_node\d+\.Size = UDim2\.new\(14 \/ parentSize\.X, 0, 12 \/ parentSize\.Y, 0\)/);
		assert.match(source, /margin_node\d+\.Size = UDim2\.new\(16 \/ parentSize\.X, 0, 14 \/ parentSize\.Y, 0\)/);
		assert.match(source, /local margin_node\d+ = Runtime\.managed\(Instance\.new\("Frame"\)\)/);
		assert.match(source, /#__[A-Za-z0-9_]* > \.template-card/);
		assert.match(source, /handle\.templates\["Card"\]/);
		assert.match(source, /addStyleRule\(styleSheet, "[^"]*row-card/);
		assert.match(source, /addStyleRule\(styleSheet, "[^"]*column-card/);
		assert.doesNotMatch(source, /CollectionService:AddTag\(margin_node/);
		assert.doesNotMatch(source, /CollectionService:AddTag\(margin_template_/);
		assert.equal(source, (await readFile(path.resolve("tests", "snapshots", "style-boxes.luau"), "utf8")).replace(/\r\n/g, "\n"));
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("lowers explicit flex containers and items through deterministic flow containers", async () => {
	const root = await createProject(
		'<ui name="Flex"><frame id="stage" class="stage"><frame id="second" class="item second" /><frame id="first" class="item first" /><frame id="hidden" class="hidden" /><frame id="overlay" class="overlay" /><frame id="third" class="item third" /></frame><frame id="column" class="column"><frame id="columnItem" class="column-item" /></frame><frame id="between" class="between"><frame id="betweenItem" class="between-item" /></frame></ui>',
		[
			".stage { display: flex; }",
			".column { display: flex; flex-direction: column; justify-content: center; align-items: end; gap: 8px; }",
			".item { width: 40px; height: 20px; flex-grow: 1; flex-shrink: 2; }",
			".first { order: -1; align-self: center; flex-basis: 25%; margin: 1px 2px; min-width: 10px; max-width: 60px; min-height: 8px; max-height: 24px; }",
			".second { order: 2; flex-basis: 12px; }",
			".third { order: 2; }",
			".hidden { display: none; }",
			".overlay { position: absolute; right: 0px; bottom: 0px; }",
			".column-item { align-self: end; flex-shrink: 0; flex-basis: 30px; }",
			".between { display: flex; justify-content: space-between; align-items: center; }",
			".stage > .item { background: #112233; }",
		].join("\n"),
	);

	try {
		const first = await compileProject(path.join(root, "ui"));
		const second = await compileProject(path.join(root, "ui"));

		assert.deepEqual(first.diagnostics, []);
		const source = first.files[0].source;
		assert.equal(source, second.files[0].source);
		assert.match(source, /local flow_node1 = Runtime\.managed\(Instance\.new\("Frame"\)\)/);
		assert.match(source, /flow_node1\.Size = UDim2\.new\(1, 0, 1, 0\)/);
		assert.match(source, /layout_node1\.FillDirection = Enum\.FillDirection\.Horizontal/);
		assert.match(source, /layout_node1\.Wraps = false/);
		assert.match(source, /layout_node1\.Padding = UDim\.new\(0, 0\)/);
		assert.match(source, /layout_node1\.HorizontalAlignment = Enum\.HorizontalAlignment\.Left/);
		assert.match(source, /layout_node1\.ItemLineAlignment = Enum\.ItemLineAlignment\.Stretch/);
		assert.match(source, /node3\.LayoutOrder = 1/);
		assert.match(source, /node2\.LayoutOrder = 2/);
		assert.match(source, /node6\.LayoutOrder = 3/);
		assert.match(source, /margin_node3\.Size = UDim2\.new\(0\.25 \+ 4 \/ parentSize\.X, 0, 22 \/ parentSize\.Y, 0\)/);
		assert.match(source, /flexItem_margin_node3\.FlexMode = Enum\.UIFlexMode\.Custom/);
		assert.match(source, /flexItem_margin_node3\.GrowRatio = 1/);
		assert.match(source, /flexItem_margin_node3\.ShrinkRatio = 2/);
		assert.match(source, /sizeConstraint_margin_node3\.MinSize = Vector2\.new\(14, 10\)/);
		assert.match(source, /sizeConstraint_margin_node3\.MaxSize = Vector2\.new\(64, 26\)/);
		assert.match(source, /node2\.Parent = flow_node1/);
		assert.match(source, /node4\.Parent = node1/);
		assert.match(source, /node5\.Parent = node1/);
		assert.match(source, /node8\.Parent = flow_node7/);
		assert.match(source, /layout_node7\.FillDirection = Enum\.FillDirection\.Vertical/);
		assert.match(source, /layout_node7\.Padding = UDim\.new\(8 \/ parentSize\.Y, 0\)/);
		assert.match(source, /layout_node7\.VerticalAlignment = Enum\.VerticalAlignment\.Center/);
		assert.match(source, /layout_node7\.HorizontalAlignment = Enum\.HorizontalAlignment\.Right/);
		assert.match(source, /flexItem_node8\.FlexMode = Enum\.UIFlexMode\.Custom/);
		assert.match(source, /flexItem_node8\.ShrinkRatio = 0/);
		assert.match(source, /layout_node9\.HorizontalFlex = Enum\.UIFlexAlignment\.SpaceBetween/);
		assert.match(source, /layout_node9\.ItemLineAlignment = Enum\.ItemLineAlignment\.Center/);
		assert.match(source, /#__MochiFlow_node1 > #__MochiMargin_node3/);
		assert.match(source, /\["first"\] = node3/);
		assert.doesNotMatch(source, /CollectionService:AddTag\(flow_node/);
		assert.equal(source, (await readFile(path.resolve("tests", "snapshots", "style-flex.luau"), "utf8")).replace(/\r\n/g, "\n"));
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("sizes flex content to its children inside scrolling frames", async () => {
	const root = await createProject(
		'<ui name="Scroll"><scroll id="steps" class="steps"><text class="step">First</text><text class="autoStep" text-wrapped="true">Second</text></scroll><frame id="panel" class="panel" /><scroll id="plain" /><scroll id="horizontal" class="horizontal" /></ui>',
		[
			".steps { display: flex; flex-direction: column; width: 100%; height: 60%; gap: 2%; padding: 10px 0px 10px 0px; }",
			".step { width: 100%; height: 48px; }",
			".autoStep { width: 100%; height: auto; }",
			".panel { display: flex; flex-direction: column; padding: 6px 0px 6px 0px; }",
			".horizontal { display: flex; flex-direction: row; }",
		].join("\n"),
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.diagnostics, []);
		assert.match(result.files[0].source, /flow_node1\.Parent = node1/);
		assert.match(result.files[0].source, /flow_node1\.AutomaticSize = Enum\.AutomaticSize\.Y/);
		assert.match(result.files[0].source, /flow_node1\.Size = UDim2\.new\(1, 0, 0, 0\)/);
		assert.match(result.files[0].source, /layout_node1\.Padding = UDim\.new\(0, 0\)/);
		assert.match(result.files[0].source, /parent = node1,\n\t\ttarget = layout_node1,[\s\S]*?layout_node1\.Padding = UDim\.new\(0, 0\.02 \* parentSize\.Y\)/);
		assert.match(result.files[0].source, /parent = node1,\n\t\ttarget = node2,[\s\S]*?node2\.Size = UDim2\.new\(1, 0, 0, 48\)/);
		assert.match(result.files[0].source, /node2\.Size = UDim2\.new\(1, 0, 0, 48\)/);
		assert.match(result.files[0].source, /padding_node1\.Parent = flow_node1/);
		assert.match(result.files[0].source, /padding_node1\.PaddingBottom = UDim\.new\(0, 10\)/);
		assert.match(result.files[0].source, /padding_node4\.Parent = node4/);
		assert.doesNotMatch(result.files[0].source, /flow_node5/);
		assert.match(result.files[0].source, /flow_node6\.Size = UDim2\.new\(1, 0, 1, 0\)/);
		assert.doesNotMatch(result.files[0].source, /flow_node6\.AutomaticSize/);
		assert.match(result.files[0].source, /\["AutomaticSize"\] = Enum\.AutomaticSize\.Y/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("computes edge positioning and canonical visual styles from the cascade", async () => {
	const root = await createProject(
		'<ui name="Position"><frame class="stage"><frame id="left" class="left" /><frame id="right" class="right" /><frame id="edge" class="edge" /><frame id="origin" class="origin" /><frame id="box" class="box" /></frame></ui>',
		[
			"ui { display: none; }",
			".stage { display: flex; width: 100%; height: 100%; }",
			".left { position: absolute; left: 10px; top: 20px; }",
			".right { position: absolute; right: 10px; bottom: 20px; }",
			".edge { position: absolute; right: 10px; }",
			"#edge { right: 5px; bottom: 6px; }",
			".origin { position: absolute; }",
			".box { width: 120px; height: 48px; padding: 8px; border: 2px solid #ffffff; border-radius: 6px; }",
		].join("\n"),
	);

	try {
		const first = await compileProject(path.join(root, "ui"));
		const second = await compileProject(path.join(root, "ui"));

		assert.deepEqual(first.diagnostics, []);
		const source = first.files[0].source;
		assert.equal(source, second.files[0].source);
		assert.match(source, /\["Enabled"\] = false/);
		assert.match(source, /node\d+\.Position = UDim2\.new\(10 \/ parentSize\.X, 0, 20 \/ parentSize\.Y, 0\)/);
		assert.match(source, /\["AnchorPoint"\] = Vector2\.new\(0, 0\)/);
		assert.match(source, /node\d+\.Position = UDim2\.new\(1 - 10 \/ parentSize\.X, 0, 1 - 20 \/ parentSize\.Y, 0\)/);
		assert.match(source, /\["AnchorPoint"\] = Vector2\.new\(1, 1\)/);
		assert.match(source, /node\d+\.Position = UDim2\.new\(1 - 5 \/ parentSize\.X, 0, 1 - 6 \/ parentSize\.Y, 0\)/);
		assert.match(source, /\["Position"\] = UDim2\.new\(0, 0, 0, 0\)/);
		assert.match(source, /\["Size"\] = UDim2\.new\(0, 0, 0, 0\)/);
		assert.match(source, /node\d+\.Size = UDim2\.new\(120 \/ parentSize\.X, 0, 48 \/ parentSize\.Y, 0\)/);
		assert.match(source, /\.box::UICorner/);
		assert.match(source, /\.box::UIStroke/);
		assert.doesNotMatch(source, /\["Visible"\] = false/);
		assert.equal(source, (await readFile(path.resolve("tests", "snapshots", "style-position-visual.luau"), "utf8")).replace(/\r\n/g, "\n"));
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("resolves pixel lengths to scale against the live parent size", async () => {
	const root = await createProject(
		'<ui name="Responsive"><frame id="canvas" class="canvas"><frame id="panel" class="panel"><padding top="12" left="6" /><corner radius="8" /></frame></frame></ui>',
		".canvas { width: 100%; height: 100%; display: flex; flex-direction: column; gap: 8px; padding: 10px; }\n.panel { width: 120px; height: calc(50% + 8px); position: absolute; right: 12px; border-radius: 4px; }",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.diagnostics, []);
		const source = result.files[0].source;
		assert.match(source, /local responsiveBindings = \{\}/);
		assert.match(source, /Runtime\.bindResponsive\(screen, responsiveBindings\)/);
		assert.match(source, /node2\.Size = UDim2\.new\(120 \/ parentSize\.X, 0, 0\.5 \+ 8 \/ parentSize\.Y, 0\)/);
		assert.match(source, /node2\.Position = UDim2\.new\(1 - 12 \/ parentSize\.X, 0, 0, 0\)/);
		assert.match(source, /parent = node1/);
		assert.match(source, /layout_node1\.Padding = UDim\.new\(8 \/ parentSize\.Y, 0\)/);
		assert.match(source, /padding_node1\.PaddingTop = UDim\.new\(10 \/ parentSize\.Y, 0\)/);
		assert.match(source, /corner_node2\.CornerRadius = UDim\.new\(4 \/ math\.min\(parentSize\.X, parentSize\.Y\), 0\)/);
		assert.match(source, /node3\.PaddingTop = UDim\.new\(12 \/ parentSize\.Y, 0\)/);
		assert.match(source, /node4\.CornerRadius = UDim\.new\(8 \/ math\.min\(parentSize\.X, parentSize\.Y\), 0\)/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("rejects opposing edges, edges without absolute positioning, and retired visual aliases", async () => {
	const invalidStyles = [
		[".item { position: absolute; left: 0px; right: 1px; }", /left or right/i],
		[".item { bottom: 1px; }", /position: absolute/i],
		[".item { corner-radius: 4px; }", /border-radius/i],
		[".item { stroke: #ffffff 1px; }", /border:/i],
		[".item { border: 2px solid definitely-not-a-color; }", /<color>/i],
	];

	for (const [styles, expectedSuggestion] of invalidStyles) {
		const root = await createProject(
			'<ui name="Position"><frame class="stage"><frame id="item" class="item" /></frame></ui>',
			".stage { display: flex; }\n" + styles,
		);

		try {
			const result = await compileProject(path.join(root, "ui"));
			assert.equal(result.files.length, 0);
			assert.ok(result.diagnostics.length > 0);
			assert.match(result.diagnostics[0].suggestedFix, expectedSuggestion);
			assert.equal(result.diagnostics[0].position.line, 2);
			assert.ok(result.diagnostics[0].position.column > 0);
		} finally {
			await rm(root, { recursive: true, force: true });
		}
	}
});

test("accepts the approved CSS-inspired declarations in their valid contexts", async () => {
	const root = await createProject(
		'<ui name="StyleContract"><frame id="stage" class="stage"><frame id="card" class="card" /><frame id="overlay" class="overlay" /></frame></ui>',
		[
			".stage { display: flex; flex-direction: row; place-content: center; gap: 0; }",
			".card { width: auto; height: 100px; min-width: 10px; max-width: 200px; min-height: 20px; max-height: 100px; flex-grow: 1.25; flex-shrink: 0; flex-basis: 25%; align-self: center; order: -2; margin: 0 2px 4px; padding: 0 1px; border-radius: 4px; border: 1px solid #ffffff; }",
			".overlay { position: absolute; right: 10px; bottom: 20px; }",
		].join("\n"),
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.diagnostics, []);
		assert.equal(result.files.length, 1);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("rejects flex-item properties without an explicit flex parent", async () => {
	const root = await createProject(
		'<ui name="Shop"><frame><text class="title">Shop</text></frame></ui>',
		".title { flex-grow: 1; }",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.equal(result.files.length, 0);
		assert.equal(result.diagnostics.length, 1);
		assert.match(result.diagnostics[0].message, /flex-grow.*flex container/i);
		assert.match(result.diagnostics[0].suggestedFix, /display: flex/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("rejects flex on the ScreenGui root", async () => {
	const root = await createProject(
		'<ui name="Shop"><frame /></ui>',
		"ui { display: flex; }",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.equal(result.files.length, 0);
		assert.equal(result.diagnostics.length, 1);
		assert.match(result.diagnostics[0].message, /ui.*flex container/i);
		assert.match(result.diagnostics[0].suggestedFix, /frame/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("rejects margins and flex-item styles on absolutely positioned nodes", async () => {
	const root = await createProject(
		'<ui name="Shop"><frame id="stage" class="stage"><frame class="overlay" /></frame></ui>',
		".stage { display: flex; }\n.overlay { position: absolute; left: 0px; margin: 4px; flex-grow: 1; }",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.equal(result.files.length, 0);
		assert.ok(result.diagnostics.some((diagnostic) => /margin.*absolutely positioned/i.test(diagnostic.message)));
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("rejects compile-time flex declarations in pseudo-state rules", async () => {
	const root = await createProject(
		'<ui name="Shop"><frame class="stage"><text>Shop</text></frame></ui>',
		".stage { display: flex; }\n.stage:hover { gap: 8px; }",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.equal(result.files.length, 0);
		assert.match(result.diagnostics[0].message, /cannot be used with.*pseudo/i);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("rejects GuiObject-only styles on the ScreenGui root", async () => {
	const root = await createProject(
		'<ui name="Shop"><frame /></ui>',
		"ui { background: #112233; }",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.equal(result.files.length, 0);
		assert.match(result.diagnostics[0].message, /background.*ui/i);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("rejects invalid box values and removed Roblox-specific aliases", async () => {
	const invalidStyles = [
		["margin", "-2px", /non-negative/i],
		["margin", "auto", /non-negative/i],
		["padding", "10%", /px.*0/i],
		["padding", "1px 2px 3px 4px 5px", /non-negative/i],
		["flex-shrink", "-1", /non-negative/i],
		["flex-grow", "Infinity", /finite/i],
		["flex-basis", "-2px", /non-negative/i],
		["order", "1.5", /integer/i],
		["flex-wrap", "wrap", /not supported/i],
		["flex-direction", "row-reverse", /row or column/i],
		["border", "1px dashed #ffffff", /solid/i],
		["--mochi-safe-area", "enabled", /no.*extensions/i],
	];

	for (const [property, value, suggestedFix] of invalidStyles) {
		const root = await createProject(
			'<ui name="Shop"><frame id="stage" class="stage"><frame class="card" /></frame></ui>',
			`.stage { display: flex; }\n.card { ${property}: ${value}; }`,
		);

		try {
			const result = await compileProject(path.join(root, "ui"));

			assert.equal(result.files.length, 0, `${property}: ${value} unexpectedly compiled`);
			assert.ok(result.diagnostics.length > 0, `${property}: ${value} had no diagnostic`);
			assert.match(result.diagnostics[0].suggestedFix, suggestedFix);
		} finally {
			await rm(root, { recursive: true, force: true });
		}
	}
});

test("rejects inconsistent size constraints and flex layout without display flex", async () => {
	const invalidStyles = [
		".card { min-width: 300px; max-width: 200px; }",
		".stage { gap: 8px; }",
	];

	for (const styles of invalidStyles) {
		const root = await createProject(
			'<ui name="Shop"><frame id="stage" class="stage"><frame class="card" /></frame></ui>',
			styles,
		);

		try {
			const result = await compileProject(path.join(root, "ui"));

			assert.equal(result.files.length, 0);
			assert.ok(result.diagnostics.length > 0);
		} finally {
			await rm(root, { recursive: true, force: true });
		}
	}
});

test("emits nested template factories with substituted placeholders", async () => {
	const root = await createProject(
		'<ui name="Shop"><scroll id="items"><template name="ItemCard"><button class="card"><text>{title}</text><image src="{icon}" /></button></template></scroll></ui>',
		".card { background: #112233; color: #aabbcc; font-size: 18px; font-family: Gotham; }",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.diagnostics, []);
		assert.match(result.files[0].source, /handle\.templates\["ItemCard"\] = function\(templateParent, data\)/);
		assert.match(result.files[0].source, /tostring\(data\["title"\]\)/);
		assert.match(result.files[0].source, /tostring\(data\["icon"\]\)/);
		assert.match(result.files[0].source, /addStyleRule\(styleSheet, "#text_template_[^"]+", 20, \{/);
		assert.match(result.files[0].source, /\["TextColor3"\] = Color3\.fromHex\("aabbcc"\)/);
		assert.match(result.files[0].source, /\["TextSize"\] = 18/);
		assert.match(result.files[0].source, /\["FontFace"\] = Font\.fromEnum\(Enum\.Font\.Gotham\)/);
		assert.match(result.files[0].source, /return node\d+/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("escapes text before embedding it in generated Luau", async () => {
	const root = await createProject(
		'<ui name="Shop"><text id="title">She said "Hi"\\nOK</text></ui>',
		"",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.diagnostics, []);
		assert.match(result.files[0].source, /Text = "She said \\"Hi\\"\\\\nOK"/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("reports an unknown variable at its originating stylesheet", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "luml-compile-"));
	const inputDir = path.join(root, "ui");
	await mkdir(inputDir);
	await writeFile(path.join(inputDir, "shop.luml"), '<ui name="Shop"><link href="theme.luss" /><frame /></ui>', "utf8");
	await writeFile(path.join(inputDir, "theme.luss"), ".panel {\n  background: var(--missing);\n}", "utf8");

	try {
		const result = await compileProject(inputDir);

		assert.equal(result.files.length, 0);
		assert.equal(result.diagnostics[0].file, "theme.luss");
		assert.match(result.diagnostics[0].message, /Unknown style variable "--missing"/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("reports an empty source directory as a compiler diagnostic", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "luml-compile-empty-"));

	try {
		const result = await compileProject(root);

		assert.deepEqual(result.files, []);
		assert.equal(result.diagnostics.length, 1);
		assert.equal(result.diagnostics[0].file, "<input>");
		assert.match(result.diagnostics[0].message, /No \.luml files found/);
		assert.match(result.diagnostics[0].suggestedFix, /Create a \.luml/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("reserves the runtime module name for sync output", async () => {
	const root = await createProject('<ui name="MochiRuntime"><text>Runtime</text></ui>', "");

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.files, []);
		assert.equal(result.diagnostics.length, 1);
		assert.match(result.diagnostics[0].message, /reserved for the Mochi runtime/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("compiles the documented Hello World example", async () => {
	const result = await compileProject(path.resolve("examples"));

	assert.deepEqual(result.diagnostics, []);
	assert.equal(result.files.length, 1);
	assert.equal(result.files[0].path, "HelloWorld");
	assert.match(result.files[0].source, /Runtime\.createHandle/);
	assert.match(result.files[0].source, /Hello, world!/);
});

test("matches the minimal generated Luau snapshot", async () => {
	const root = await createProject('<ui name="Snapshot"><text id="title">Hello</text></ui>', "");
	try {
		const result = await compileProject(path.join(root, "ui"));
		const expected = (await readFile(path.resolve("tests", "snapshots", "basic.luau"), "utf8"))
			.replace(/\r\n/g, "\n");

		assert.deepEqual(result.diagnostics, []);
		assert.equal(result.files[0].source, expected);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("emits native size constraints, flex items, positioning, and UI component styles", async () => {
	const root = await createProject(
		'<ui name="Shop"><frame id="stage" class="stage"><frame id="card" class="card" /><frame id="overlay" class="overlay" /></frame></ui>',
		[
			".card {",
			"  min-width: 100px;",
			"  max-width: 400px;",
			"  flex-grow: 2;",
			"  padding: 12px;",
				"  border-radius: 8px;",
				"  border: 2px solid #ffffff;",
			"}",
			".stage { display: flex; }",
				".overlay { position: absolute; left: 10px; top: 20px; }",
		].join("\n"),
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.diagnostics, []);
		assert.match(result.files[0].source, /Instance\.new\("UISizeConstraint"\)/);
		assert.match(result.files[0].source, /Instance\.new\("UIFlexItem"\)/);
		assert.match(result.files[0].source, /node\d+\.Position = UDim2\.new\(10 \/ parentSize\.X, 0, 20 \/ parentSize\.Y, 0\)/);
		assert.match(result.files[0].source, /\["AnchorPoint"\] = Vector2\.new\(0, 0\)/);
		assert.match(result.files[0].source, /::UICorner/);
		assert.match(result.files[0].source, /::UIStroke/);
		assert.match(result.files[0].source, /Instance\.new\("UIPadding"\)/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("preserves default size on an unspecified axis", async () => {
	const root = await createProject(
		'<ui name="Shop"><frame id="card" class="card" /></ui>',
		".card { width: 50%; }",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.diagnostics, []);
		assert.match(result.files[0].source, /\["Size"\] = UDim2\.new\(0\.5, 0, 0, 0\)/);
		assert.match(result.files[0].source, /node1\.Size = UDim2\.new\(0\.5, 0, 100 \/ parentSize\.Y, 0\)/);
		assert.doesNotMatch(result.files[0].source, /\["Size"\] = UDim2\.new\(0\.5, 0, 1, 0\)/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("prioritizes specificity before later source order", async () => {
	const root = await createProject(
		'<ui name="Shop"><frame id="panel" class="card" /></ui>',
		[
			"frame { background: #111111; }",
			".card { background: #222222; }",
			"#panel { background: #333333; }",
			".card { background: #444444; }",
		].join("\n"),
	);

	try {
		const result = await compileProject(path.join(root, "ui"));
		const source = result.files[0].source;
		const frameRule = source.indexOf('addStyleRule(styleSheet, "Frame", 10,');
		const firstClassRule = source.indexOf('addStyleRule(styleSheet, ".card", 20,');
		const secondClassRule = source.indexOf('addStyleRule(styleSheet, ".card", 30,');
		const idRule = source.indexOf('addStyleRule(styleSheet, "#panel", 40,');

		assert.deepEqual(result.diagnostics, []);
		assert.ok(frameRule < firstClassRule);
		assert.ok(firstClassRule < secondClassRule);
		assert.ok(secondClassRule < idRule);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("keeps diagnostics attached to the linked stylesheet that contains them", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "luml-compile-"));
	const inputDir = path.join(root, "ui");
	await mkdir(inputDir);
	await writeFile(
		path.join(inputDir, "shop.luml"),
		'<ui name="Shop"><link href="theme.luss" /><link href="shop.luss" /><frame class="card" /></ui>',
		"utf8",
	);
	await writeFile(path.join(inputDir, "theme.luss"), ":root { --accent: #112233; }", "utf8");
	await writeFile(path.join(inputDir, "shop.luss"), ".card {\n  margin: 8px;\n}", "utf8");

	try {
		const result = await compileProject(inputDir);

		assert.equal(result.files.length, 0);
		assert.equal(result.diagnostics.length, 1);
		assert.equal(result.diagnostics[0].file, "shop.luss");
		assert.deepEqual(result.diagnostics[0].position, { line: 2, column: 3 });
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("resolves color and font inheritance into static text elements", async () => {
	const root = await createProject(
		'<ui name="Shop"><frame class="panel"><text id="title">Shop</text></frame></ui>',
		".panel { color: #aabbcc; font-size: 18px; font-family: Gotham; }\ntext { font-size: 12px; }",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.diagnostics, []);
		const source = result.files[0].source;
		assert.match(source, /addStyleRule\(styleSheet, "#title", 30, \{/);
		assert.match(source, /\["TextColor3"\] = Color3\.fromHex\("aabbcc"\)/);
		assert.match(source, /\["TextSize"\] = 12/);
		assert.match(source, /\["FontFace"\] = Font\.fromEnum\(Enum\.Font\.Gotham\)/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("maps inherited transparent text color to TextTransparency", async () => {
	const root = await createProject(
		'<ui name="Shop"><frame class="panel"><text id="title">Shop</text></frame></ui>',
		".panel { color: transparent; }",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.diagnostics, []);
		assert.match(result.files[0].source, /\["TextTransparency"\] = 1/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("resolves text style specificity before emitting inherited style rules", async () => {
	const root = await createProject(
		'<ui name="Shop"><text id="title">Shop</text></ui>',
		"text { color: #111111; }\n#title { color: #222222; }",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.diagnostics, []);
		assert.match(result.files[0].source, /#title", \d+, \{[\s\S]*\["TextColor3"\] = Color3\.fromHex\("222222"\)/);
		assert.doesNotMatch(result.files[0].source, /\["TextColor3"\] = Color3\.fromHex\("111111"\)/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("maps inherited hover text styles with a Roblox descendant selector", async () => {
	const root = await createProject(
		'<ui name="Shop"><frame id="panel" class="panel"><text id="title">Shop</text></frame></ui>',
		".panel:hover { color: #aabbcc; }",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.diagnostics, []);
		assert.match(result.files[0].source, /addStyleRule\(styleSheet, "#panel:Hover >> #title"/);
		assert.doesNotMatch(result.files[0].source, /#panel:Hover > > #title/);
		assert.match(result.files[0].source, /\["TextColor3"\] = Color3\.fromHex\("aabbcc"\)/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("rewrites direct-child hover text selectors through the flex flow frame", async () => {
	const root = await createProject(
		'<ui name="Hover"><frame id="stage" class="stage"><text id="label">Hello</text></frame></ui>',
		".stage { display: flex; }\n.stage > text:hover { color: #ffffff; }",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.diagnostics, []);
		assert.match(
			result.files[0].source,
			/addStyleRule\(styleSheet, "\.stage > #__MochiFlow_node1 > #label:Hover"/,
		);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("rewrites nested direct-child hover text selectors through every flex flow frame", async () => {
	const root = await createProject(
		'<ui name="NestedHover"><frame id="outer" class="outer"><frame id="inner" class="inner"><text id="label">Hello</text></frame></frame></ui>',
		".outer { display: flex; }\n.inner { display: flex; }\n.outer > .inner > text:hover { color: #ffffff; }",
	);

	try {
		const result = await compileProject(path.join(root, "ui"));

		assert.deepEqual(result.diagnostics, []);
		assert.match(
			result.files[0].source,
			/addStyleRule\(styleSheet, "\.outer > #__MochiFlow_node1 > \.inner > #__MochiFlow_node2 > #label:Hover"/,
		);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});
