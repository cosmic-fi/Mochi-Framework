import assert from "node:assert/strict";
import { mkdtemp, rm, writeFile } from "node:fs/promises";
import os from "node:os";
import path from "node:path";
import test from "node:test";

import { initProject } from "../src/project.ts";
import { createProjectSyncServer } from "../src/server/project-server.ts";

async function startFixture() {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-server-"));
	await initProject(root);
	const server = createProjectSyncServer({ projectRoot: root });
	await new Promise<void>((resolve, reject) => {
		server.once("error", reject);
		server.listen(0, "127.0.0.1", () => resolve());
	});
	const address = server.address();
	assert.ok(address && typeof address !== "string");
	return { root, server, url: `http://127.0.0.1:${address.port}` };
}

async function stopFixture(fixture: Awaited<ReturnType<typeof startFixture>>): Promise<void> {
	await new Promise<void>((resolve, reject) => {
		fixture.server.close((error) => error ? reject(error) : resolve());
	});
	await rm(fixture.root, { recursive: true, force: true });
}

test("serves a complete sorted protocol-v2 snapshot", async () => {
	const fixture = await startFixture();
	try {
		const response = await fetch(`${fixture.url}/v2/sync?revision=0`);
		const payload = await response.json();

		assert.equal(response.status, 200);
		assert.equal(payload.protocol, 2);
		assert.equal(payload.revision, 1);
		assert.equal(payload.changed, true);
		assert.equal(typeof payload.projectId, "string");
		assert.equal(payload.projectName, path.basename(fixture.root));
		assert.deepEqual(payload.diagnostics, []);
		assert.equal(payload.files, undefined);
		assert.ok(payload.nodes.some((node: { path: string }) => node.path.endsWith("/MochiRuntime")));
		assert.ok(payload.nodes.some((node: { path: string }) => node.path.endsWith("/HelloWorld")));
		assert.ok(payload.nodes.some((node: { path: string }) => node.path.endsWith("/Config")));
		assert.deepEqual(
			payload.nodes.map((node: { path: string; className: string; properties: unknown }) => node.path),
			payload.nodes.map((node: { path: string; className: string; properties: unknown }) => node.path).sort(),
		);
		assert.ok(payload.nodes.every((node: { path: string; className: string; properties: unknown }) =>
			typeof node.path === "string" && typeof node.className === "string" && node.properties,
		));
	} finally {
		await stopFixture(fixture);
	}
});

test("returns no nodes for the current revision", async () => {
	const fixture = await startFixture();
	try {
		const first = await (await fetch(`${fixture.url}/v2/sync?revision=0`)).json();
		const unchanged = await (await fetch(`${fixture.url}/v2/sync?revision=${first.revision}`)).json();

		assert.equal(unchanged.revision, first.revision);
		assert.equal(unchanged.changed, false);
		assert.deepEqual(unchanged.nodes, []);
		assert.equal(unchanged.projectId, first.projectId);
		assert.equal(unchanged.projectName, first.projectName);
	} finally {
		await stopFixture(fixture);
	}
});

test("serves preview trees independently from protocol-v2 sync", async () => {
	const fixture = await startFixture();
	try {
		const previewResponse = await fetch(`${fixture.url}/v2/preview?revision=0`);
		const preview = await previewResponse.json();
		const syncResponse = await fetch(`${fixture.url}/v2/sync?revision=0`);
		const sync = await syncResponse.json();

		assert.equal(previewResponse.status, 200);
		assert.equal(preview.previewProtocol, 2);
		assert.equal(preview.revision, 1);
		assert.equal(preview.changed, true);
		assert.deepEqual(preview.uis.map((ui: { name: string }) => ui.name), ["HelloWorld"]);
		assert.equal(preview.uis[0].root.className, "ScreenGui");
		assert.deepEqual(
			Object.keys(sync).sort(),
			["changed", "diagnostics", "nodes", "projectId", "projectName", "protocol", "revision"],
		);
		assert.equal(sync.protocol, 2);
	} finally {
		await stopFixture(fixture);
	}
});

test("refreshes preview data when the server session changes at the same revision", async () => {
	const fixture = await startFixture();
	let restartedServer: ReturnType<typeof createProjectSyncServer> | undefined;
	try {
		const first = await (await fetch(
			`${fixture.url}/v2/preview?revision=0&serverSessionId=`,
		)).json();
		await writeFile(
			path.join(fixture.root, "src", "UI", "additional.luml"),
			'<ui name="Additional"><frame></frame></ui>\n',
			"utf8",
		);

		restartedServer = createProjectSyncServer({ projectRoot: fixture.root });
		await new Promise<void>((resolve, reject) => {
			restartedServer?.once("error", reject);
			restartedServer?.listen(0, "127.0.0.1", () => resolve());
		});
		const address = restartedServer.address();
		assert.ok(address && typeof address !== "string");
		const restartedUrl = `http://127.0.0.1:${address.port}`;
		const refreshed = await (await fetch(
			`${restartedUrl}/v2/preview?revision=${first.revision}&serverSessionId=${first.serverSessionId}`,
		)).json();

		assert.notEqual(refreshed.serverSessionId, first.serverSessionId);
		assert.equal(refreshed.changed, true);
		assert.deepEqual(
			refreshed.uis.map((ui: { name: string }) => ui.name),
			["Additional", "HelloWorld"],
		);
	} finally {
		if (restartedServer?.listening) {
			await new Promise<void>((resolve, reject) => {
				restartedServer?.close((error) => error ? reject(error) : resolve());
			});
		}
		await stopFixture(fixture);
	}
});

test("retains the last valid preview while returning current diagnostics", async () => {
	const fixture = await startFixture();
	try {
		const first = await (await fetch(`${fixture.url}/v2/preview?revision=0`)).json();
		await writeFile(
			path.join(fixture.root, "src", "UI", "index.luml"),
			'<ui name="HelloWorld"><unsupported /></ui>',
			"utf8",
		);
		const invalid = await (await fetch(`${fixture.url}/v2/preview?revision=0`)).json();

		assert.equal(invalid.revision, first.revision);
		assert.equal(invalid.changed, true);
		assert.deepEqual(invalid.uis, first.uis);
		assert.equal(invalid.diagnostics.length, 1);
		assert.match(invalid.diagnostics[0].message, /Unknown tag/);
	} finally {
		await stopFixture(fixture);
	}
});

test("bumps the revision when a Luau source changes", async () => {
	const fixture = await startFixture();
	const scriptPath = path.join(fixture.root, "src", "Shared", "Config.luau");
	try {
		const first = await (await fetch(`${fixture.url}/v2/sync?revision=0`)).json();
		await writeFile(scriptPath, "return { Version = 2 }\n", "utf8");
		const changed = await (await fetch(`${fixture.url}/v2/sync?revision=${first.revision}`)).json();
		const config = changed.nodes.find((node: { path: string }) => node.path.endsWith("/Config"));

		assert.equal(changed.revision, first.revision + 1);
		assert.equal(changed.changed, true);
		assert.match(config.source, /Version = 2/);
	} finally {
		await stopFixture(fixture);
	}
});

test("keeps last good snapshot while reporting current diagnostics", async () => {
	const fixture = await startFixture();
	try {
		const first = await (await fetch(`${fixture.url}/v2/sync?revision=0`)).json();
		await writeFile(
			path.join(fixture.root, "src", "UI", "styl.luss"),
			".panel { margin: 8px; }\n",
			"utf8",
		);
		const response = await (await fetch(`${fixture.url}/v2/sync?revision=0`)).json();

		assert.equal(response.revision, first.revision);
		assert.equal(response.changed, true);
		assert.deepEqual(response.nodes, first.nodes);
		assert.equal(response.diagnostics.length, 1);
		assert.equal(response.diagnostics[0].file, "src/UI/styl.luss");
		assert.equal(typeof response.diagnostics[0].line, "number");
		assert.equal(typeof response.diagnostics[0].column, "number");
		assert.equal(typeof response.diagnostics[0].suggestedFix, "string");
		assert.equal(response.diagnostics[0].position, undefined);
		assert.deepEqual(
			Object.keys(response.diagnostics[0]).sort(),
			["column", "file", "line", "message", "suggestedFix"],
		);
	} finally {
		await stopFixture(fixture);
	}
});

test("rejects origins, unsupported methods, and invalid revisions", async () => {
	const fixture = await startFixture();
	try {
		const crossOrigin = await fetch(`${fixture.url}/v2/sync?revision=0`, {
			headers: { Origin: "https://example.com" },
		});
		const wrongRoute = await fetch(`${fixture.url}/wrong`);
		const wrongMethod = await fetch(`${fixture.url}/v2/sync?revision=0`, { method: "POST" });
		const missingRevision = await fetch(`${fixture.url}/v2/sync`);
		const negativeRevision = await fetch(`${fixture.url}/v2/sync?revision=-1`);
		const unsafeRevision = await fetch(`${fixture.url}/v2/sync?revision=9007199254740992`);

		assert.equal(crossOrigin.status, 403);
		assert.equal(wrongRoute.status, 404);
		assert.equal(wrongMethod.status, 405);
		assert.equal(missingRevision.status, 400);
		assert.equal(negativeRevision.status, 400);
		assert.equal(unsafeRevision.status, 400);
	} finally {
		await stopFixture(fixture);
	}
});

test("rejects origin headers, invalid revisions, and unknown preview routes", async () => {
	const fixture = await startFixture();
	try {
		const crossOrigin = await fetch(`${fixture.url}/v2/preview?revision=0`, {
			headers: { Origin: "https://example.com" },
		});
		const wrongRoute = await fetch(`${fixture.url}/v2/unknown?revision=0`);
		const wrongMethod = await fetch(`${fixture.url}/v2/preview?revision=0`, { method: "POST" });
		const missingRevision = await fetch(`${fixture.url}/v2/preview`);
		const negativeRevision = await fetch(`${fixture.url}/v2/preview?revision=-1`);

		assert.equal(crossOrigin.status, 403);
		assert.equal(wrongRoute.status, 404);
		assert.equal(wrongMethod.status, 405);
		assert.equal(missingRevision.status, 400);
		assert.equal(negativeRevision.status, 400);
	} finally {
		await stopFixture(fixture);
	}
});
