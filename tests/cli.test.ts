/**
 * @author Cosmic-fi
 * @file tests/cli.test.ts
 * @module Mochi tests Cli Test
 * @description Tests for Cli behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { spawn } from "node:child_process";
import { mkdtemp, mkdir, readFile, rm, writeFile } from "node:fs/promises";
import os from "node:os";
import path from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import test from "node:test";

import { BROWSER_PREVIEW_URL } from "../src/cli/open-browser.ts";
import { parseServeOptions } from "../src/cli/serve-options.ts";

const cliPath = fileURLToPath(new URL("../src/cli/index.ts", import.meta.url));

async function createProject(): Promise<string> {
	const root = await mkdtemp(path.join(os.tmpdir(), "luml-cli-"));
	const input = path.join(root, "ui");
	await mkdir(input);
	await writeFile(
		path.join(input, "shop.luml"),
		'<ui name="Shop"><link href="shop.luss" /><text id="title">Shop</text></ui>',
		"utf8",
	);
	await writeFile(path.join(input, "shop.luss"), "#title { color: #ffffff; }", "utf8");
	return root;
}

function startCli(args: string[], env: NodeJS.ProcessEnv = process.env, nodeArgs: string[] = []) {
	const child = spawn(process.execPath, [...nodeArgs, "--experimental-strip-types", cliPath, ...args], {
		windowsHide: true,
		env: { ...env, NO_COLOR: "1" },
	});
	let stdout = "";
	let stderr = "";
	child.stdout.setEncoding("utf8").on("data", (chunk: string) => { stdout += chunk; });
	child.stderr.setEncoding("utf8").on("data", (chunk: string) => { stderr += chunk; });
	const closed = new Promise<{ code: number | null; stdout: string; stderr: string }>((resolve, reject) => {
		child.once("error", reject);
		child.once("close", (code) => resolve({ code, stdout, stderr }));
	});
	return { child, closed, getOutput: () => ({ stdout, stderr }) };
}

test("serve parses --live before or after its optional project directory", () => {
	assert.deepEqual(parseServeOptions(["--live", "demo"]), {
		projectDirectory: "demo",
		live: true,
	});
	assert.deepEqual(parseServeOptions(["demo", "--live"]), {
		projectDirectory: "demo",
		live: true,
	});
	assert.deepEqual(parseServeOptions([]), {
		projectDirectory: undefined,
		live: false,
	});
	assert.throws(() => parseServeOptions(["--unknown"]), /Unknown serve option/);
});

test("serve --live rejects legacy projects with a preview-specific message", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-live-legacy-"));
	try {
		await writeFile(path.join(root, "luml.toml"), "", "utf8");
		const { closed } = startCli(["serve", "--live", root]);
		const result = await closed;

		assert.equal(result.code, 1);
		assert.match(result.stderr, /--live requires a manifest-based project/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("check reports source diagnostics and exits unsuccessfully", async () => {
	const root = await createProject();
	try {
		await writeFile(path.join(root, "ui", "shop.luss"), "#title {\n  margin: 8px;\n}", "utf8");
		const { closed } = startCli(["check", root]);
		const result = await closed;

		assert.equal(result.code, 1);
		assert.match(result.stderr, /shop\.luss:2:3/);
		assert.match(result.stderr, /margin.*flex item/i);
		assert.match(result.stderr, /Suggested fix:/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("init --yes creates a Mochi starter project using default settings", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-init-"));
	try {
		const { closed } = startCli(["init", root, "--yes"]);
		const result = await closed;

		assert.equal(result.code, 0);
		assert.match(result.stdout, /Initialized Mochi project/);
		assert.match(await readFile(path.join(root, "mochi.project.json"), "utf8"), /"uiTarget": "ReplicatedStorage\/MochiUI"/);
		assert.match(await readFile(path.join(root, "src", "UI", "index.luml"), "utf8"), /<ui name="HelloWorld">/);
		assert.match(await readFile(path.join(root, "src", "UI", "styl.luss"), "utf8"), /#message/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("init accepts project name, UI name, and Roblox target without prompting", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-init-"));
	try {
		const { closed } = startCli([
			"init", root, "--project-name", "SettingsDemo",
			"--ui-name", "Settings", "--target", "StarterGui/Settings",
		]);
		const result = await closed;

		assert.equal(result.code, 0);
		assert.match(await readFile(path.join(root, "mochi.project.json"), "utf8"), /"uiTarget": "StarterGui\/Settings"/);
		assert.match(await readFile(path.join(root, "mochi.project.json"), "utf8"), /"name": "SettingsDemo"/);
		assert.match(await readFile(path.join(root, "src", "UI", "index.luml"), "utf8"), /<ui name="Settings">/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("init explains how to proceed when prompts are unavailable", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-init-"));
	try {
		const { closed } = startCli(["init", root]);
		const result = await closed;

		assert.equal(result.code, 1);
		assert.match(result.stderr, /Interactive init requires a terminal/);
		assert.match(result.stderr, /mochi init --yes/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("CLI default screen shows ASCII branding, package version, quick start, and commands", async () => {
	const { closed } = startCli([]);
	const result = await closed;
	const packageMetadata = JSON.parse(await readFile(path.join(path.dirname(cliPath), "..", "..", "package.json"), "utf8")) as { version: string };

	assert.equal(result.code, 0);
	assert.match(result.stdout, /  __  __/);
	assert.match(result.stdout, new RegExp(`Mochi CLI v${packageMetadata.version}`));
	assert.match(result.stdout, /Quick start:/);
	assert.match(result.stdout, /mochi init/);
	assert.match(result.stdout, /mochi serve/);
	assert.match(result.stdout, /mochi serve \[project-directory\] \[--live\].*browser preview/i);
	assert.doesNotMatch(result.stdout, /Open Mochi Preview in Studio/);
	assert.doesNotMatch(result.stdout, /^\s*luml(?:\s|$)/m);
});

test("CLI test subprocesses stay plain-text when color is forced by the parent", async () => {
	const { closed } = startCli([], { ...process.env, FORCE_COLOR: "1" });
	const result = await closed;

	assert.equal(result.code, 0);
	assert.doesNotMatch(result.stdout, /\u001b\[/);
});

test("ui-types reports generated handle metadata for a manifest project", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi ui-types-"));
	try {
		const init = startCli(["init", root, "--yes"]);
		assert.equal((await init.closed).code, 0);
		await writeFile(
			path.join(root, "src", "UI", "index.luml"),
			'<ui name="Hud"><frame><text id="coins">0</text><template name="ItemCard"><button><text>{name}</text></button></template></frame></ui>',
			"utf8",
		);

		const { closed } = startCli(["ui-types", "--json", root]);
		const result = await closed;

		assert.equal(result.code, 0);
		assert.deepEqual(JSON.parse(result.stdout), {
			schemaVersion: 1,
			modules: [{
				name: "Hud",
				sourceFile: "src/UI/index.luml",
				fields: [
					{ name: "screen", type: "ScreenGui" },
					{ name: "coins", type: "TextLabel" },
				],
				templates: ["ItemCard"],
			}],
		});
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("ui-types reports generated handle metadata for a legacy project", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-ui-types-legacy-"));
	const input = path.join(root, "ui");
	await mkdir(input);
	try {
		await writeFile(path.join(root, "luml.toml"), 'input = "ui"\n', "utf8");
		await writeFile(
			path.join(input, "shop.luml"),
			'<ui name="Shop"><text id="title">Shop</text></ui>',
			"utf8",
		);

		const { closed } = startCli(["ui-types", "--json", root]);
		const result = await closed;

		assert.equal(result.code, 0);
		assert.deepEqual(JSON.parse(result.stdout), {
			schemaVersion: 1,
			modules: [{
				name: "Shop",
				sourceFile: "ui/shop.luml",
				fields: [
					{ name: "screen", type: "ScreenGui" },
					{ name: "title", type: "TextLabel" },
				],
				templates: [],
			}],
		});
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("ui-types reports diagnostics and emits no catalog for invalid UI", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-ui-types-invalid-"));
	const input = path.join(root, "ui");
	await mkdir(input);
	try {
		await writeFile(path.join(root, "luml.toml"), 'input = "ui"\n', "utf8");
		await writeFile(path.join(input, "broken.luml"), '<ui name="Broken"><unknown /></ui>', "utf8");

		const { closed } = startCli(["ui-types", "--json", root]);
		const result = await closed;

		assert.equal(result.code, 1);
		assert.equal(result.stdout, "");
		assert.match(result.stderr, /Unknown tag/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("build writes Mochi sync data and generated UI module paths", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-build-cli-"));
	try {
		const init = startCli(["init", root, "--yes"]);
		assert.equal((await init.closed).code, 0);

		const build = startCli(["build", root]);
		const result = await build.closed;

		assert.equal(result.code, 0);
		assert.match(result.stdout, /project node\(s\)/);
		const output = path.join(root, "out");
		assert.match(await readFile(path.join(output, "mochi-sync.json"), "utf8"), /"projectId"/);
		assert.match(
			await readFile(path.join(output, "ReplicatedStorage", "MochiUI", "HelloWorld.luau"), "utf8"),
			/function HelloWorld\.mount/,
		);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("serve starts the project sync server using protocol v2", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-serve-"));
	let serving: ReturnType<typeof startCli> | undefined;
	try {
		const init = startCli(["init", root, "--yes"]);
		assert.equal((await init.closed).code, 0);

		serving = startCli(["serve", root]);
		try {
			await waitFor(async () => serving!.getOutput().stdout.includes("protocol v2"));
		} catch (error) {
			throw new Error(`${error instanceof Error ? error.message : String(error)}\nstdout:\n${serving.getOutput().stdout}\nstderr:\n${serving.getOutput().stderr}`);
		}
		const response = await fetch("http://127.0.0.1:34900/v2/sync?revision=0");
		const payload = await response.json();
		const previewPage = await fetch("http://127.0.0.1:34900/preview");
		assert.equal(response.status, 200);
		assert.equal(payload.protocol, 2);
		assert.equal(previewPage.status, 404);
		await waitFor(async () => serving!.getOutput().stdout.includes("Mochi watch:"));
		const markup = path.join(root, "src", "UI", "index.luml");
		await writeFile(markup, '<ui name="HelloWorld"><unknown /></ui>', "utf8");
		await waitFor(async () => serving!.getOutput().stderr.includes("Unknown tag"));
	} finally {
		if (serving && serving.child.exitCode === null) serving.child.kill("SIGTERM");
		if (serving) await serving.closed;
		await rm(root, { recursive: true, force: true });
	}
});

test("serve --live enables the browser page, prints its URL, and opens it after listening", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-serve-live-"));
	let serving: ReturnType<typeof startCli> | undefined;
	try {
		const init = startCli(["init", root, "--yes"]);
		assert.equal((await init.closed).code, 0);
		const preloadPath = path.join(root, "mock-browser-launch.mjs");
		await writeFile(preloadPath, `
			import childProcess from "node:child_process";
			import { syncBuiltinESMExports } from "node:module";
			childProcess.spawn = (command, args, options) => {
				process.stdout.write("BROWSER_OPEN:" + JSON.stringify({
					command, args, detached: options.detached, stdio: options.stdio
				}) + "\\n");
				return { once() { return this; }, unref() {} };
			};
			syncBuiltinESMExports();
		`, "utf8");

		serving = startCli(["serve", "--live", root], process.env, ["--import", pathToFileURL(preloadPath).href]);
		try {
			await waitFor(async () => serving!.getOutput().stdout.includes("BROWSER_OPEN:"));
		} catch (error) {
			const output = serving.getOutput();
			throw new Error(`${error instanceof Error ? error.message : String(error)}\nstdout:\n${output.stdout}\nstderr:\n${output.stderr}`);
		}
		const { stdout } = serving.getOutput();
		assert.match(stdout, new RegExp(BROWSER_PREVIEW_URL.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")));
		const launchLine = stdout.split("\n").find((line) => line.startsWith("BROWSER_OPEN:"));
		assert.ok(launchLine);
		const launch = JSON.parse(launchLine.slice("BROWSER_OPEN:".length)) as {
			command: string;
			args: string[];
			detached: boolean;
			stdio: string;
		};
		const expectedArgs = process.platform === "win32"
			? ["/c", "start", "", BROWSER_PREVIEW_URL]
			: [BROWSER_PREVIEW_URL];
		assert.deepEqual(launch.args, expectedArgs);
		assert.equal(launch.detached, true);
		assert.equal(launch.stdio, "ignore");
		assert.equal((await fetch(BROWSER_PREVIEW_URL)).status, 200);
	} finally {
		if (serving && serving.child.exitCode === null) serving.child.kill("SIGTERM");
		if (serving) await serving.closed;
		await rm(root, { recursive: true, force: true });
	}
});

test("check reports Mochi manifest diagnostics", async () => {
	const root = await mkdtemp(path.join(os.tmpdir(), "mochi-check-"));
	try {
		await writeFile(path.join(root, "mochi.project.json"), '{"id":"bad"}', "utf8");
		const { closed } = startCli(["check", root]);
		const result = await closed;

		assert.equal(result.code, 1);
		assert.match(result.stderr, /mochi\.project\.json:1:\d+/);
		assert.match(result.stderr, /UUID/);
		assert.match(result.stderr, /Suggested fix:/);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("build writes modules and keeps the last output when compilation fails", async () => {
	const root = await createProject();
	const output = path.join(root, "generated");
	try {
		const first = startCli(["build", root, output]);
		const built = await first.closed;
		const modulePath = path.join(output, "Shop.luau");
		const original = await readFile(modulePath, "utf8");
		const runtime = await readFile(path.join(output, "MochiRuntime.luau"), "utf8");

		assert.equal(built.code, 0);
		assert.match(built.stdout, /Built 1 UI module/);
		assert.match(original, /function Shop\.mount/);
		assert.match(runtime, /function Runtime\.createHandle/);

		await writeFile(path.join(root, "ui", "shop.luss"), "#title { margin: 8px; }", "utf8");
		const second = startCli(["build", root, output]);
		const failed = await second.closed;

		assert.equal(failed.code, 1);
		assert.equal(await readFile(modulePath, "utf8"), original);
	} finally {
		await rm(root, { recursive: true, force: true });
	}
});

test("watch rebuilds generated modules when linked styles change", async () => {
	const root = await createProject();
	const output = path.join(root, "generated");
	const { child, closed } = startCli(["watch", root, output]);
	const modulePath = path.join(output, "Shop.luau");
	try {
		await waitFor(async () => (await readFile(modulePath, "utf8")).includes('Color3.fromHex("ffffff")'));
		await writeFile(path.join(root, "ui", "shop.luss"), "#title { color: #00ff00; }", "utf8");
		await waitFor(async () => (await readFile(modulePath, "utf8")).includes('Color3.fromHex("00ff00")'));
	} finally {
		if (child.exitCode === null) child.kill();
		await closed;
		await rm(root, { recursive: true, force: true });
	}
});

async function waitFor(check: () => Promise<boolean>): Promise<void> {
	const deadline = Date.now() + 10000;
	while (Date.now() < deadline) {
		try {
			if (await check()) return;
		} catch (error) {
			if (!(error instanceof Error && "code" in error && error.code === "ENOENT")) {
				throw error;
			}
		}
		await new Promise((resolve) => setTimeout(resolve, 50));
	}
	throw new Error("Timed out waiting for the CLI output to update.");
}
