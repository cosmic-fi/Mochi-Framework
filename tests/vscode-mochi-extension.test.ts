import assert from "node:assert/strict";
import { createRequire } from "node:module";
import test from "node:test";

const require = createRequire(import.meta.url);
const Module = require("node:module");
const registrations = {};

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
	CompletionItemKind: { Class: 1, Keyword: 2, Property: 3, Value: 4, Snippet: 5 },
	Hover,
	MarkdownString,
	Range,
	SnippetString: class {
		constructor(value) {
			this.value = value;
		}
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
		getConfiguration: () => ({ get: (_key, fallback) => fallback }),
		onDidOpenTextDocument: () => disposable,
		onDidSaveTextDocument: () => disposable,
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
