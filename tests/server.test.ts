/**
 * @author Cosmic-fi
 * @file tests/server.test.ts
 * @module Mochi tests Server Test
 * @description Tests for Server behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { mkdtemp, mkdir, rm, writeFile } from "node:fs/promises";
import os from "node:os";
import path from "node:path";
import test from "node:test";

import { createSyncServer } from "../src/server/server.ts";

async function startFixture() {
	const root = await mkdtemp(path.join(os.tmpdir(), "luml-server-"));
	const inputDir = path.join(root, "ui");
	const runtimePath = path.join(root, "MochiRuntime.luau");
	await mkdir(inputDir);
	await writeFile(
		path.join(inputDir, "shop.luml"),
		'<ui name="Shop"><link href="shop.luss" /><text id="title">Shop</text></ui>',
		"utf8",
	);
	await writeFile(path.join(inputDir, "shop.luss"), "#title { color: #ffffff; }", "utf8");
	await writeFile(runtimePath, "return 'runtime-v1'", "utf8");

	const server = createSyncServer({
		inputDir,
		target: "ReplicatedStorage/LumlUI",
		runtimePath,
	});
	await new Promise<void>((resolve, reject) => {
		server.once("error", reject);
		server.listen(0, "127.0.0.1", () => resolve());
	});
	const address = server.address();
	assert.ok(address && typeof address !== "string");
	return {
		root,
		server,
		url: `http://127.0.0.1:${address.port}`,
	};
}

async function stopFixture(fixture: Awaited<ReturnType<typeof startFixture>>): Promise<void> {
	await new Promise<void>((resolve, reject) => {
		fixture.server.close((error) => error ? reject(error) : resolve());
	});
	await rm(fixture.root, { recursive: true, force: true });
}

test("serves the first complete protocol-v1 revision including the runtime", async () => {
	const fixture = await startFixture();
	try {
		const response = await fetch(`${fixture.url}/v1/sync?revision=0`);
		const payload = await response.json();

		assert.equal(response.status, 200);
		assert.equal(payload.protocol, 1);
		assert.equal(payload.revision, 1);
		assert.equal(payload.changed, true);
		assert.equal(payload.target, "ReplicatedStorage/LumlUI");
		assert.deepEqual(payload.files[0], { path: "MochiRuntime", source: "return 'runtime-v1'" });
		assert.equal(payload.files[1].path, "Shop");
		assert.deepEqual(payload.diagnostics, []);
		assert.match(payload.files.find((file: { path: string }) => file.path === "Shop").source, /function Shop\.mount/);
	} finally {
		await stopFixture(fixture);
	}
});

test("returns no files for the current revision and a full set after content changes", async () => {
	const fixture = await startFixture();
	try {
		const first = await (await fetch(`${fixture.url}/v1/sync?revision=0`)).json();
		const unchanged = await (await fetch(`${fixture.url}/v1/sync?revision=${first.revision}`)).json();
		assert.equal(unchanged.revision, first.revision);
		assert.equal(unchanged.changed, false);
		assert.deepEqual(unchanged.files, []);

		await writeFile(path.join(fixture.root, "ui", "shop.luss"), "#title { color: #00ff00; }", "utf8");
		const changed = await (await fetch(`${fixture.url}/v1/sync?revision=${first.revision}`)).json();
		assert.equal(changed.revision, first.revision + 1);
		assert.equal(changed.changed, true);
		assert.equal(changed.files.length, 2);
		assert.match(changed.files.find((file: { path: string }) => file.path === "Shop").source, /Color3\.fromHex\("00ff00"\)/);
	} finally {
		await stopFixture(fixture);
	}
});

test("keeps serving the last good files while returning current diagnostics", async () => {
	const fixture = await startFixture();
	try {
		const first = await (await fetch(`${fixture.url}/v1/sync?revision=0`)).json();
		const lastGood = first.files;
		await writeFile(path.join(fixture.root, "ui", "shop.luss"), "#title { margin: 8px; }", "utf8");

		const response = await (await fetch(`${fixture.url}/v1/sync?revision=0`)).json();

		assert.equal(response.revision, first.revision);
		assert.equal(response.changed, true);
		assert.deepEqual(response.files, lastGood);
		assert.equal(response.diagnostics.length, 1);
		assert.equal(response.diagnostics[0].file, "shop.luss");
		assert.equal(typeof response.diagnostics[0].line, "number");
		assert.equal(typeof response.diagnostics[0].column, "number");
		assert.equal(response.diagnostics[0].position, undefined);
		assert.deepEqual(Object.keys(response.diagnostics[0]).sort(), ["column", "file", "line", "message"]);
	} finally {
		await stopFixture(fixture);
	}
});

test("rejects origins, unsupported methods, and routes", async () => {
	const fixture = await startFixture();
	try {
		const crossOrigin = await fetch(`${fixture.url}/v1/sync?revision=0`, { headers: { Origin: "https://example.com" } });
		const wrongRoute = await fetch(`${fixture.url}/wrong`);
		const wrongMethod = await fetch(`${fixture.url}/v1/sync`, { method: "POST" });
		const badRevision = await fetch(`${fixture.url}/v1/sync?revision=-1`);

		assert.equal(crossOrigin.status, 403);
		assert.equal(wrongRoute.status, 404);
		assert.equal(wrongMethod.status, 405);
		assert.equal(badRevision.status, 400);
	} finally {
		await stopFixture(fixture);
	}
});
