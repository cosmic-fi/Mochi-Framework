/**
 * @author Cosmic-fi
 * @file tests/components.test.ts
 * @module Mochi tests Components Test
 * @description Tests for Components behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { mkdtemp, writeFile } from "node:fs/promises";
import os from "node:os";
import path from "node:path";
import test from "node:test";
import { compileProjectArtifacts } from "../src/compiler.ts";

async function project(files: Record<string, string>) {
	const directory = await mkdtemp(path.join(os.tmpdir(), "luml-component-"));
	for (const [name, source] of Object.entries(files)) await writeFile(path.join(directory, name), source);
	return compileProjectArtifacts(directory);
}

const card = `<component name="Card" props="title: string, price: number = 0">
  <link href="Card.luss" />
  <frame class="card"><text>{title}</text><slot /><button id="buy">{price} coins</button></frame>
</component>`;
const styles = ".card { width: 120px; height: 160px; }";
const ui = (body: string) => `<ui name="Shop"><import name="Card" from="./Card.luml" />${body}</ui>`;

test("expands a component with props, defaults, a slot and scoped ids and styles", async () => {
	const result = await project({
		"Card.luml": card,
		"Card.luss": styles,
		"Shop.luml": ui('<Card id="bow" title="Bow"><text>New</text></Card><Card id="hat" title="Hat" price="9" />'),
	});
	assert.deepEqual(result.diagnostics, []);
	assert.equal(result.files.length, 1);
	for (const expected of [/"Bow"/, /"New"/, /"0 coins"/, /"9 coins"/, /Card-card/, /bow_buy/, /hat_buy/]) {
		assert.match(result.files[0].source, expected);
	}
});

test("reports missing, unknown and mistyped props and unknown components", async () => {
	const result = await project({
		"Card.luml": card,
		"Card.luss": styles,
		"Shop.luml": ui('<Card price="abc" color="red" /><Nope />'),
	});
	const messages = result.diagnostics.map((item) => item.message).join("\n");
	for (const expected of [/requires the prop "title"/, /no prop named "color"/, /must be a number/, /Unknown component "Nope"/]) {
		assert.match(messages, expected);
	}
});
