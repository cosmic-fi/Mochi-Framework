/**
 * @author Cosmic-fi
 * @file tests/vscode-mochi-extension.test.ts
 * @module Mochi tests Vscode Mochi Extension Test
 * @description Tests for Vscode Mochi Extension behavior.
 * @license MIT
 */

import assert from "node:assert/strict";
import { createRequire } from "node:module";
import test, { afterEach } from "node:test";

const require = createRequire(import.meta.url);
const Module = require("node:module");
const childProcess = require("node:child_process");
const originalExecFile = childProcess.execFile;
const registrations = {};
const watchers = [];
const outputChannels = [];
const execFileCalls = [];
let workspaceRoot = "C:\\Mochi Workspace";
let uiTypeResponse = { schemaVersion: 1, modules: [] };
let mochiDocsBaseUrl;

class Range {
	constructor(startLine, startCharacter, endLine, endCharacter) {
		this.start = { line: startLine, character: startCharacter };
		this.end = { line: endLine, character: endCharacter };
	}
}

class CompletionItem {
	constructor(label, kind) {
		this.label = label;
		this.kind = kind;
	}
}

class MarkdownString {
	constructor(value) {
		this.value = value;
	}
}

class Hover {
	constructor(contents, range) {
		this.contents = contents;
		this.range = range;
	}
}

const disposable = { dispose() {} };
const vscode = {
	CompletionItem,
	CompletionItemKind: { Class: 1, Keyword: 2, Property: 3, Value: 4, Snippet: 5, Method: 6, Function: 7 },
	Hover,
	MarkdownString,
	Range,
	SnippetString: class {
		constructor(value) {
			this.value = value;
		}
	},
	window: {
		createOutputChannel(name) {
			const channel = {
				name,
				lines: [],
				appendLine(line) {
					this.lines.push(line);
				},
				dispose() {},
			};
			outputChannels.push(channel);
			return channel;
		},
	},
	languages: {
		createDiagnosticCollection: () => disposable,
		registerCompletionItemProvider(language, provider) {
			registrations[language] = registrations[language] ?? {};
			registrations[language].completion = provider;
			return disposable;
		},
		registerHoverProvider(language, provider) {
			registrations[language] = registrations[language] ?? {};
			registrations[language].hover = provider;
			return disposable;
		},
		registerDocumentFormattingEditProvider: () => disposable,
	},
	workspace: {
		getConfiguration: (section) => ({
			get: (key, fallback) => section === "mochi" && key === "docsBaseUrl"
				? mochiDocsBaseUrl ?? fallback
				: fallback,
		}),
		getWorkspaceFolder: () => ({ uri: { fsPath: workspaceRoot } }),
		createFileSystemWatcher(glob) {
			const callbacks = [];
			const watcher = {
				glob,
				callbacks,
				onDidChange(callback) {
					callbacks.push(callback);
					return disposable;
				},
				onDidCreate(callback) {
					callbacks.push(callback);
					return disposable;
				},
				onDidDelete(callback) {
					callbacks.push(callback);
					return disposable;
				},
				dispose() {},
			};
			watchers.push(watcher);
			return watcher;
		},
		onDidOpenTextDocument: () => disposable,
		onDidSaveTextDocument: () => disposable,
		onDidChangeTextDocument: () => disposable,
	},
};

const originalLoad = Module._load;
let activate;
try {
	Module._load = function (request, parent, isMain) {
		return request === "vscode" ? vscode : originalLoad.call(this, request, parent, isMain);
	};
	({ activate } = require("../editors/vscode-mochi/extension.js"));
} finally {
	Module._load = originalLoad;
}

afterEach(() => {
	childProcess.execFile = originalExecFile;
	mochiDocsBaseUrl = undefined;
});

test("keyframe completion and hover use animation context references", () => {
	activate({ subscriptions: [] });
	const source = "@keyframes pulse {\n\tfrom {\n\t\tanimation: \n\t\twidth: 10px;\n\t}\n}";
	const lines = source.split("\n");
	const document = {
		getText: (range) => range ? "width" : source,
		lineAt: (position) => ({ text: lines[position.line] }),
		offsetAt: (position) => lines.slice(0, position.line).join("\n").length + (position.line ? 1 : 0) + position.character,
		getWordRangeAtPosition: (position) => new Range(position.line, 2, position.line, 7),
	};
	const animationPosition = { line: 2, character: lines[2].length };
	const candidates = registrations.luss.completion.provideCompletionItems(document, animationPosition);
	assert.deepEqual(candidates, []);

	const widthHover = registrations.luss.hover.provideHover(document, { line: 3, character: 3 });
	assert.match(widthHover.contents.value, /Animated width as px or percent/);
});

test("adds a configured docs link to LUML element and attribute hovers", () => {
	mochiDocsBaseUrl = "https://docs.example.test/mochi/";
	activate({ subscriptions: [] });
	const hover = registrations.luml.hover;
	const element = hover.provideHover(documentFor('<frame id="panel" />'), { line: 0, character: 3 });
	const attribute = hover.provideHover(documentFor('<frame id="panel" />'), { line: 0, character: 8 });

	assert.match(element.contents.value, /\[Read more\]\(https:\/\/docs\.example\.test\/mochi\/docs\/reference\/luml-elements#frame\)/);
	assert.match(attribute.contents.value, /\[Read more\]\(https:\/\/docs\.example\.test\/mochi\/docs\/reference\/luml-attributes#id\)/);
});

test("links LUSS property and value hovers to their owning property section", () => {
	mochiDocsBaseUrl = "https://docs.example.test";
	activate({ subscriptions: [] });
	const hover = registrations.luss.hover;
	const source = ".card {\n  background-size: cover;\n}";
	const property = hover.provideHover(documentFor(source), { line: 1, character: 10 });
	const value = hover.provideHover(documentFor(source), { line: 1, character: 23 });

	assert.match(property.contents.value, /\[Read more\]\(https:\/\/docs\.example\.test\/docs\/reference\/luss-properties#background-size\)/);
	assert.match(value.contents.value, /\[Read more\]\(https:\/\/docs\.example\.test\/docs\/reference\/luss-properties#background-size\)/);
});

test("links animation option value hovers to animation option documentation", () => {
	mochiDocsBaseUrl = "https://docs.example.test";
	activate({ subscriptions: [] });
	const hover = registrations.luss.hover;
	const source = ".card {\n  animation: pulse 0.6s ease-in-out infinite;\n}";
	const option = hover.provideHover(documentFor(source), { line: 1, character: 28 });

	assert.match(option.contents.value, /\[Read more\]\(https:\/\/docs\.example\.test\/docs\/reference\/luss-properties#animation-options\)/);
});

test("links keyframe hovers to keyframe documentation", () => {
	mochiDocsBaseUrl = "https://docs.example.test";
	activate({ subscriptions: [] });
	const hover = registrations.luss.hover;
	const source = "@keyframes pulse {\n  from { scale: 1; }\n  to { scale: 1.1; }\n}";
	const atRule = hover.provideHover(documentFor(source), { line: 0, character: 4 });
	const property = hover.provideHover(documentFor(source), { line: 1, character: 11 });
	const stop = hover.provideHover(documentFor(source), { line: 1, character: 3 });

	assert.match(atRule.contents.value, /\[Read more\]\(https:\/\/docs\.example\.test\/docs\/reference\/luss-properties#keyframes\)/);
	assert.match(property.contents.value, /\[Read more\]\(https:\/\/docs\.example\.test\/docs\/reference\/luss-properties#keyframe-scale\)/);
	assert.match(stop.contents.value, /\[Read more\]\(https:\/\/docs\.example\.test\/docs\/reference\/luss-properties#keyframes\)/);
});

test("uses the Mochi documentation site when the docs base URL is unset or blank", () => {
	const expected = /\[Read more\]\(https:\/\/mochi\.cosmicfi\.net\/docs\/reference\/luml-elements#button\)/;
	for (const value of [undefined, "   "]) {
		mochiDocsBaseUrl = value;
		activate({ subscriptions: [] });
		const hover = registrations.luml.hover.provideHover(documentFor("<button>Buy</button>"), { line: 0, character: 3 });
		assert.match(hover.contents.value, expected);
	}
});

test("preserves a configured docs path prefix and removes trailing slashes", () => {
	mochiDocsBaseUrl = "  https://docs.example.test/deploy/prefix///  ";
	activate({ subscriptions: [] });
	const hover = registrations.luss.hover.provideHover(
		documentFor(".welcome { background-image: url(\"rbxassetid://123\"); }"),
		{ line: 0, character: 14 },
	);

	assert.match(hover.contents.value, /\[Read more\]\(https:\/\/docs\.example\.test\/deploy\/prefix\/docs\/reference\/luss-properties#background-image\)/);
});

function documentFor(source, filePath = `${workspaceRoot}\\src\\Client\\init.client.luau`) {
	const lines = source.split("\n");
	const offsetAt = (position) => lines.slice(0, position.line).join("\n").length
		+ (position.line ? 1 : 0)
		+ position.character;
	return {
		uri: { fsPath: filePath },
		languageId: "luau",
		lineCount: lines.length,
		getText(range) {
			return range ? source.slice(offsetAt(range.start), offsetAt(range.end)) : source;
		},
		lineAt(position) {
			return { text: lines[position.line] };
		},
		offsetAt,
		getWordRangeAtPosition(position) {
			const word = /[A-Za-z_][A-Za-z0-9_-]*/g;
			for (const match of lines[position.line].matchAll(word)) {
				if (position.character >= match.index && position.character <= match.index + match[0].length) {
					return new Range(position.line, match.index, position.line, match.index + match[0].length);
				}
			}
			return undefined;
		},
	};
}

function useUiTypeResponse(response) {
	uiTypeResponse = response;
	childProcess.execFile = (command, args, options, callback) => {
		execFileCalls.push({ command, args, options });
		callback(null, JSON.stringify(uiTypeResponse), "");
	};
}

test("Luau completion and hover use generated handle metadata", async () => {
	workspaceRoot = "C:\\Mochi Workspace";
	watchers.length = 0;
	outputChannels.length = 0;
	execFileCalls.length = 0;
	useUiTypeResponse({
		schemaVersion: 1,
		modules: [{
			name: "Hud",
			sourceFile: "src/UI/hud.luml",
			fields: [
				{ name: "screen", type: "ScreenGui" },
				{ name: "coins", type: "TextLabel" },
			],
			templates: ["ItemCard"],
		}],
	});
	activate({ subscriptions: [] });
	const provider = registrations.luau?.completion;
	assert.ok(provider, "Mochi should register Luau completions");

	const completionDocument = documentFor('local hud = mount("Hud")\nhud.');
	const completionItems = await provider.provideCompletionItems(completionDocument, { line: 1, character: 4 });

	assert.deepEqual(completionItems.map((item) => item.label), [
		"screen", "coins", "templates", "getByClass", "destroy",
	]);
	assert.match(completionItems.find((item) => item.label === "coins").documentation.value, /TextLabel/);
	const templateItems = await provider.provideCompletionItems(
		documentFor('local hud = mount("Hud")\nhud.templates.'),
		{ line: 1, character: 14 },
	);
	assert.deepEqual(templateItems.map((item) => item.label), ["ItemCard"]);

	const hover = await registrations.luau.hover.provideHover(
		documentFor('local hud = mount("Hud")\nhud.coins'),
		{ line: 1, character: 6 },
	);
	assert.match(hover.contents.value, /TextLabel/);
	assert.deepEqual(execFileCalls[0].args, ["ui-types", "--json", workspaceRoot]);
	assert.equal(execFileCalls[0].command, "mochi");
});

test("Luau provider ignores unrelated tables and reports CLI errors", async () => {
	workspaceRoot = "C:\\Mochi Error Workspace";
	watchers.length = 0;
	outputChannels.length = 0;
	execFileCalls.length = 0;
	childProcess.execFile = (command, args, options, callback) => {
		execFileCalls.push({ command, args, options });
		callback(new Error("Mochi CLI unavailable"), "", "");
	};
	activate({ subscriptions: [] });
	const completion = registrations.luau?.completion;
	assert.ok(completion, "Mochi should register Luau completions");

	const unrelated = await completion.provideCompletionItems(
		documentFor("local widgets = {}\nwidgets."),
		{ line: 1, character: 8 },
	);
	assert.equal(unrelated, undefined);
	assert.equal(execFileCalls.length, 0, "unrelated Luau completions should not invoke the Mochi CLI");

	const failed = await completion.provideCompletionItems(
		documentFor('local hud = mount("Hud")\nhud.'),
		{ line: 1, character: 4 },
	);
	assert.equal(failed, undefined);
	assert.match(outputChannels.at(-1).lines.join("\n"), /Mochi CLI unavailable/);
});

test("Luau catalog cache refreshes when a UI source changes", async () => {
	workspaceRoot = "C:\\Mochi Refresh Workspace";
	watchers.length = 0;
	execFileCalls.length = 0;
	let calls = 0;
	uiTypeResponse = {
		schemaVersion: 1,
		modules: [{
			name: "Hud",
			sourceFile: "src/UI/hud.luml",
			fields: [{ name: "coins", type: calls === 0 ? "TextLabel" : "TextButton" }],
			templates: [],
		}],
	};
	childProcess.execFile = (_command, _args, _options, callback) => {
		calls += 1;
		uiTypeResponse.modules[0].fields[0].type = calls === 1 ? "TextLabel" : "TextButton";
		callback(null, JSON.stringify(uiTypeResponse), "");
	};
	activate({ subscriptions: [] });
	const completion = registrations.luau?.completion;
	assert.ok(completion, "Mochi should register Luau completions");
	const hover = registrations.luau.hover;
	const document = documentFor('local hud = mount("Hud")\nhud.coins');

	const first = await hover.provideHover(document, { line: 1, character: 6 });
	assert.match(first.contents.value, /TextLabel/);
	const sourceWatcher = watchers.find((watcher) => watcher.glob.includes("luml"));
	assert.ok(sourceWatcher, "Mochi should watch UI source files");
	for (const invalidate of sourceWatcher.callbacks) invalidate(document.uri);
	const second = await hover.provideHover(document, { line: 1, character: 6 });
	assert.match(second.contents.value, /TextButton/);
	assert.equal(calls, 2);
});
