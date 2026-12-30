/**
 * @author Cosmic-fi
 * @file tests/preview.test.ts
 * @module Mochi tests Preview Test
 * @description Tests for Preview behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { mkdtemp, mkdir, rm, writeFile } from "node:fs/promises";
import os from "node:os";
import path from "node:path";
import test from "node:test";

import { compileProjectForPreview } from "../src/compiler.ts";
import { resolveMochiProjectPreview } from "../src/project-resolver.ts";

test("compileProjectForPreview returns named UI trees and resolved style values", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-preview-"));
	const input = path.join(root, "ui");
	await mkdir(input);
	await writeFile(
		path.join(input, "zeta.luml"),
		'<ui name="Zeta"><text id="title">Welcome</text></ui>',
		"utf8",
	);
	await writeFile(
		path.join(input, "alpha.luml"),
		'<ui name="Alpha"><link href="theme.luss" /><frame id="panel"><text id="copy">Ready</text></frame></ui>',
		"utf8",
	);
	await writeFile(path.join(input, "theme.luss"), "#copy { color: #00ff00; font-size: 24px; }", "utf8");

	try {
		const result = await compileProjectForPreview(input);

		assert.deepEqual(result.diagnostics, []);
		assert.deepEqual(result.uis.map((ui) => ui.name), ["Alpha", "Zeta"]);
		assert.equal(result.uis[0].root.className, "ScreenGui");
		assert.equal(result.uis[0].root.children[0].className, "Frame");
		assert.equal(result.uis[0].root.children[0].children[0].properties.Text, "Ready");
		assert.equal(result.uis[0].root.children[0].children[0].properties.TextSize, 24);
		assert.deepEqual(result.uis[0].root.children[0].children[0].properties.TextColor3, {
			"$type": "Color3",
			r: 0,
			g: 1,
			b: 0,
		});
		assert.deepEqual(result.uis[0].styleRules[0], {
			selector: "#copy",
			properties: {
				TextColor3: { "$type": "Color3", r: 0, g: 1, b: 0 },
				TextTransparency: 0,
				TextSize: 24,
			},
		});
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("compileProjectForPreview exposes template names and preserves handle field classes", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-preview-handle-"));
	try {
		await writeFile(
			path.join(root, "hud.luml"),
			'<ui name="Hud"><frame><text id="coins">0</text><template name="ItemCard"><button><text>{name}</text></button></template></frame></ui>',
			"utf8",
		);

		const result = await compileProjectForPreview(root);

		assert.deepEqual(result.diagnostics, []);
		assert.equal(result.uis[0].root.className, "ScreenGui");
		assert.equal(result.uis[0].root.children[0].children[0].id, "coins");
		assert.equal(result.uis[0].root.children[0].children[0].className, "TextLabel");
		assert.deepEqual(result.uis[0].templates, ["ItemCard"]);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("compileProjectForPreview preserves resolved layout styles for visual preview", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-preview-layout-"));
	try {
		await writeFile(
			path.join(root, "layout.luml"),
			'<ui name="Layout"><link href="layout.luss" /><frame class="panel"><frame class="item" /></frame></ui>',
			"utf8",
		);
		await writeFile(
			path.join(root, "layout.luss"),
			".panel { display: flex; flex-direction: column; gap: 12px; padding: 8px 12px; border: 1px solid #00ff00; border-radius: 7px; } .item { flex-grow: 1; }",
			"utf8",
		);

		const result = await compileProjectForPreview(root);

		assert.deepEqual(result.diagnostics, []);
		assert.deepEqual(result.uis[0].root.children[0].layout, {
			direction: "column",
			gap: { scale: 0, offset: 12 },
			justify: "start",
			align: "stretch",
			padding: {
				top: { scale: 0, offset: 8 },
				right: { scale: 0, offset: 12 },
				bottom: { scale: 0, offset: 8 },
				left: { scale: 0, offset: 12 },
			},
		});
		assert.deepEqual(result.uis[0].root.children[0].children[0].layout, {
			grow: 1,
		});
		assert.deepEqual(
			result.uis[0].root.children[0].children
				.filter((child) => child.className === "UICorner")
				.map((child) => child.properties.CornerRadius),
			[{ "$type": "UDim", scale: 0, offset: 7 }],
		);
		assert.deepEqual(
			result.uis[0].root.children[0].children
				.filter((child) => child.className === "UIStroke")
				.map((child) => child.properties),
			[{
				Thickness: 1,
				Color: { "$type": "Color3", r: 0, g: 1, b: 0 },
				Transparency: 0,
			}],
		);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("compileProjectForPreview materializes inherited text colors on labels", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-preview-inherited-"));
	try {
		await writeFile(
			path.join(root, "inherited.luml"),
			'<ui name="Inherited"><link href="theme.luss" /><frame class="panel"><text>Child</text></frame></ui>',
			"utf8",
		);
		await writeFile(path.join(root, "theme.luss"), ".panel { color: #00ff00; font-family: Gotham; }", "utf8");

		const result = await compileProjectForPreview(root);

		assert.deepEqual(result.diagnostics, []);
		assert.deepEqual(result.uis[0].root.children[0].children[0].properties.TextColor3, {
			"$type": "Color3",
			r: 0,
			g: 1,
			b: 0,
		});
		assert.deepEqual(result.uis[0].root.children[0].children[0].properties.Font, {
			"$type": "EnumItem",
			enumType: "Font",
			name: "Gotham",
		});
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("compileProjectForPreview returns diagnostics without partial UI trees", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-preview-"));
	try {
		await writeFile(path.join(root, "invalid.luml"), '<ui name="Invalid"><unknown /></ui>', "utf8");

		const result = await compileProjectForPreview(root);

		assert.equal(result.diagnostics.length, 1);
		assert.match(result.diagnostics[0].message, /Unknown tag/);
		assert.deepEqual(result.uis, []);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("resolveMochiProjectPreview returns mapped UI trees with project-relative source paths", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-preview-project-"));
	const uiDirectory = path.join(root, "src", "UI");
	await mkdir(uiDirectory, { recursive: true });
	await writeFile(path.join(root, "mochi.project.json"), JSON.stringify({
		id: "3f127488-34c3-47b0-bd83-f139f0105c5e",
		name: "PreviewFixture",
		tree: {
			$className: "DataModel",
			StarterGui: { $path: "src/UI" },
		},
	}), "utf8");
	await writeFile(path.join(uiDirectory, "index.luml"), '<ui name="Gallery"><text>Hi</text></ui>', "utf8");

	try {
		const result = await resolveMochiProjectPreview(root);

		assert.deepEqual(result.diagnostics, []);
		assert.deepEqual(result.uis.map((ui) => [ui.name, ui.sourceFile]), [["Gallery", "src/UI/index.luml"]]);
		assert.ok(result.snapshot?.nodes.some((node) => node.path.endsWith("/Gallery")));
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});
