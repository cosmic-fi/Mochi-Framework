const vscode = require("vscode");
const cp = require("node:child_process");
const path = require("node:path");
const fs = require("node:fs");

const richReference = JSON.parse(fs.readFileSync(path.join(__dirname, "reference.json"), "utf8"));

const lumlTags = Object.keys(richReference.elements);
const lumlAttributes = [
	"name", "enabled", "reset-on-spawn", "ignore-inset", "z-index-behavior", "display-order", "auto-localize", "clips-descendants",
	"id", "class", "visible", "active", "selectable", "interactable", "rotation", "z-index", "rich-text",
	"text-wrapped", "text-scaled", "text-truncate", "text-editable", "clear-text-on-focus", "multi-line",
	"scrolling-enabled", "scroll-bar-thickness", "elastic-behavior", "automatic-canvas-size", "scroll-direction", "scale-type", "src", "href",
	"adornee", "always-on-top", "brightness", "max-distance", "light-influence",
	"pixels-per-stud", "sizing-mode", "tool-punch-through-distance", "z-offset",
	"fill-direction", "horizontal-alignment", "vertical-alignment", "sort-order",
	"radius", "thickness", "ratio", "min-text-size", "max-text-size", "top", "right", "bottom", "left",
	"name", "type", "enum", "value", "id",
];
const lussProperties = Object.keys(richReference.lussProperties);

const lussPropertyDocs = {
	width: "**Mochi `width`**\n\nAccepted: `auto`, non-negative `px`, `%`, or supported `calc()`.\n\nThe axis is emitted as a Roblox `UDim2` dimension.",
	height: "**Mochi `height`**\n\nAccepted: `auto`, non-negative `px`, `%`, or supported `calc()`.",
	"min-width": "**Mochi `min-width`**\n\nAccepted: non-negative `px` only. The minimum must not exceed `max-width`.",
	"max-width": "**Mochi `max-width`**\n\nAccepted: non-negative `px` only. The maximum must not be below `min-width`.",
	"min-height": "**Mochi `min-height`**\n\nAccepted: non-negative `px` only. The minimum must not exceed `max-height`.",
	"max-height": "**Mochi `max-height`**\n\nAccepted: non-negative `px` only. The maximum must not be below `min-height`.",
	display: "**Mochi `display`**\n\nAccepted: `flex` or `none`.\n\n`ui` cannot be a flex container. Use a frame inside `ui` for flex layout.",
	"flex-direction": "**Mochi `flex-direction`**\n\nAccepted: `row` or `column`. Requires `display: flex`.",
	"flex-grow": "**Mochi `flex-grow`**\n\nAccepted: finite non-negative number. Direct flex items only.",
	"flex-shrink": "**Mochi `flex-shrink`**\n\nAccepted: finite non-negative number. Direct flex items only.",
	"flex-basis": "**Mochi `flex-basis`**\n\nAccepted: `auto`, non-negative `px`, `%`, or supported `calc()`. Direct flex items only.",
	"align-self": "**Mochi `align-self`**\n\nAccepted: `auto`, `start`, `center`, `end`, or `stretch`. Direct flex items only.",
	order: "**Mochi `order`**\n\nAccepted: safe integer. Direct flex items only.",
	gap: "**Mochi `gap`**\n\nAccepted: non-negative `px`, `%`, supported `calc()`, or unitless `0`. Requires flex layout.",
	"justify-content": "**Mochi `justify-content`**\n\nAccepted: `start`, `center`, `end`, or `space-between`. Controls the main axis.",
	"align-items": "**Mochi `align-items`**\n\nAccepted: `start`, `center`, `end`, or `stretch`. Controls the cross axis.",
	"place-content": "**Mochi `place-content`**\n\nAccepted: `start`, `center`, `end`, `space-between`, or `stretch`.\n\nConvenience centering shorthand lowered to flex main/cross-axis alignment.",
	"place-items": "**Mochi `place-items`**\n\nAccepted: `start`, `center`, `end`, or `stretch`.\n\nLowered to flex container main/cross-axis alignment.",
	"place-self": "**Mochi `place-self`**\n\nAccepted: `auto`, `start`, `center`, `end`, or `stretch`. Lowered to `align-self`.",
	position: "**Mochi `position`**\n\nAccepted: `absolute`. Edges require absolute positioning.",
	left: "**Mochi `left`**\n\nAccepted: finite `px`, `%`, supported `calc()`, or `0`. Requires `position: absolute`; do not combine with `right`.",
	right: "**Mochi `right`**\n\nAccepted: finite `px`, `%`, supported `calc()`, or `0`. Requires `position: absolute`; do not combine with `left`.",
	top: "**Mochi `top`**\n\nAccepted: finite `px`, `%`, supported `calc()`, or `0`. Requires `position: absolute`; do not combine with `bottom`.",
	bottom: "**Mochi `bottom`**\n\nAccepted: finite `px`, `%`, supported `calc()`, or `0`. Requires `position: absolute`; do not combine with `top`.",
	margin: "**Mochi `margin`**\n\nAccepted: one to four non-negative `px` values or unitless `0`, direct flex items only.\n\nShorthand order is top/right/bottom/left.",
	"margin-top": "**Mochi `margin-top`**\n\nAccepted: non-negative `px` or unitless `0`. Direct flex items only.",
	"margin-right": "**Mochi `margin-right`**\n\nAccepted: non-negative `px` or unitless `0`. Direct flex items only.",
	"margin-bottom": "**Mochi `margin-bottom`**\n\nAccepted: non-negative `px` or unitless `0`. Direct flex items only.",
	"margin-left": "**Mochi `margin-left`**\n\nAccepted: non-negative `px` or unitless `0`. Direct flex items only.",
	padding: "**Mochi `padding`**\n\nAccepted: one to four non-negative `px` values or unitless `0`.\n\nShorthand order is top/right/bottom/left.",
	"padding-top": "**Mochi `padding-top`**\n\nAccepted: non-negative `px` or unitless `0`.",
	"padding-right": "**Mochi `padding-right`**\n\nAccepted: non-negative `px` or unitless `0`.",
	"padding-bottom": "**Mochi `padding-bottom`**\n\nAccepted: non-negative `px` or unitless `0`.",
	"padding-left": "**Mochi `padding-left`**\n\nAccepted: non-negative `px` or unitless `0`.",
	"border-radius": "**Mochi `border-radius`**\n\nAccepted: non-negative `px` or unitless `0`. Lowers to `UICorner`.",
	border: "**Mochi `border`**\n\nAccepted: `<px> solid #RRGGBB`, for example `1px solid #ff8ca8`. Lowers to `UIStroke`.",
	"box-shadow": "**Mochi `box-shadow`**\n\nAccepted: `[inset] <x px> <y px> <blur px> [spread px] <color>`. Lowers to Roblox `UIShadow`.",
	background: "**Mochi `background`**\n\nAccepted: `transparent`, named colors, hex 3/4/6/8-digit forms, `rgb()`, `rgba()`, `hsl()`, `hsla()`, variables, or Mochi linear gradients.",
	color: "**Mochi `color`**\n\nAccepted: `transparent`, named colors, hex 3/4/6/8-digit forms, `rgb()`, `rgba()`, `hsl()`, `hsla()`, or variables.",
	"font-size": "**Mochi `font-size`**\n\nAccepted: positive `px`.",
	"font-family": "**Mochi `font-family`**\n\nAccepted: `Gotham`, `Arial`, `SourceSansPro`, or `BuilderSans`. `Nunito` is a website font, not an in-game Mochi font.",
};

const lussValueDocs = {
	flex: "A flex container.",
	none: "Hides a GUI object or disables flex.",
	hidden: "Clips content to the GuiObject bounds.",
	visible: "Allows content to render outside the GuiObject bounds.",
	cover: "Crops a background image to fill its bounds.",
	contain: "Fits the complete background image inside its bounds.",
	stretch: "Stretches a background image to fill its bounds.",
	row: "Flex items are laid out horizontally.",
	column: "Flex items are laid out vertically.",
	start: "Align at the start edge.",
	center: "Align at the center.",
	end: "Align at the end edge.",
	"space-between": "Place space between flex items.",
	stretch: "Stretch on the cross axis.",
	auto: "Use Mochi/Roblox automatic sizing or behavior.",
	absolute: "Use edge-based positioning.",
	transparent: "No color or fully transparent visual fill.",
	Gotham: "Roblox Gotham font.",
	Arial: "Roblox Arial font.",
	SourceSansPro: "Roblox SourceSansPro font.",
	BuilderSans: "Roblox BuilderSans font.",
};

const lussValues = {
	width: ["auto", "0", "100%", "100px", "calc(100% - 20px)"],
	height: ["auto", "0", "100%", "100px", "calc(100% - 20px)"],
	"min-width": ["0", "100px"],
	"max-width": ["100%", "200px"],
	"min-height": ["0", "100px"],
	"max-height": ["100%", "200px"],
	display: ["flex", "none"],
	"flex-direction": ["row", "column"],
	"flex-grow": ["0", "1", "2"],
	"flex-shrink": ["0", "1", "2"],
	"flex-basis": ["auto", "0", "100px", "50%", "calc(100% - 20px)"],
	"align-self": ["auto", "start", "center", "end", "stretch"],
	order: ["0", "1", "-1"],
	gap: ["0", "8px", "16px"],
	"justify-content": ["start", "center", "end", "space-between"],
	"align-items": ["start", "center", "end", "stretch"],
	"place-content": ["start", "center", "end", "space-between", "stretch"],
	"place-items": ["start", "center", "end", "stretch"],
	"place-self": ["auto", "start", "center", "end", "stretch"],
	position: ["absolute"],
	left: ["0", "8px", "50%", "calc(100% - 20px)"],
	right: ["0", "8px", "50%", "calc(100% - 20px)"],
	top: ["0", "8px", "50%", "calc(100% - 20px)"],
	bottom: ["0", "8px", "50%", "calc(100% - 20px)"],
	margin: ["0", "8px", "8px 16px", "8px 16px 8px 16px"],
	padding: ["0", "8px", "8px 16px", "8px 16px 8px 16px"],
	"border-radius": ["0", "4px", "8px", "16px"],
	border: ["1px solid #000000", "1px solid #ff8ca8"],
	"box-shadow": ["4px 8px 12px #00000080", "inset 0px 2px 4px #00000040"],
	background: ["transparent", "#fff", "#ffffff", "#ffffff80", "rgb(255, 140, 168)", "rgba(255, 140, 168, 0.5)", "hsl(345, 100%, 78%)", "linear-gradient(to right, #ff8ca8 0%, #2a2a2f 100%)"],
	color: ["transparent", "#fff", "#ffffff", "#ffffff80", "rgb(255, 140, 168)", "rgba(255, 140, 168, 0.5)", "hsl(345, 100%, 78%)", "red", "rebeccapurple"],
	"font-size": ["12px", "14px", "16px", "24px"],
	overflow: ["hidden", "visible"],
        "font-family": ["Gotham", "Arial", "SourceSansPro", "BuilderSans", "FredokaOne", "LuckiestGuy", "Bangers", "GothamBold", "GothamBlack", "Arcade", "Cartoon"],
};

const lumlAttributeValues = {
	enabled: ["true", "false"],
	"reset-on-spawn": ["true", "false"],
	"ignore-inset": ["true", "false"],
	"z-index-behavior": ["Sibling", "Global"],
	"auto-localize": ["true", "false"],
	"clips-descendants": ["true", "false"],
	visible: ["true", "false"],
	active: ["true", "false"],
	selectable: ["true", "false"],
	interactable: ["true", "false"],
	rotation: ["0", "45", "90", "-45"],
	"z-index": ["0", "1", "10"],
	"rich-text": ["true", "false"],
	"text-wrapped": ["true", "false"],
	"text-scaled": ["true", "false"],
	"text-truncate": ["None", "AtEnd", "SplitWord"],
	"text-editable": ["true", "false"],
	"clear-text-on-focus": ["true", "false"],
	"multi-line": ["true", "false"],
	"scrolling-enabled": ["true", "false"],
	"scroll-bar-thickness": ["6", "12"],
	"elastic-behavior": ["Never", "Always", "WhenScrollable"],
	"automatic-canvas-size": ["None", "X", "Y", "XY"],
	"scroll-direction": ["XY", "X", "Y"],
	"scale-type": ["Stretch", "Slice", "Tile", "Fit", "Crop"],
};

function activate(context) {
	const diagnostics = vscode.languages.createDiagnosticCollection("mochi");
	context.subscriptions.push(diagnostics);

	const runCheck = (document) => {
		if (!["luml", "luss"].includes(document.languageId)) return;
		if (!vscode.workspace.getConfiguration("mochi").get("checkOnSave", true)) return;
		const folder = vscode.workspace.getWorkspaceFolder(document.uri);
		if (!folder) return;
		const command = vscode.workspace.getConfiguration("mochi").get("command", "mochi");
		cp.execFile(command, ["check", folder.uri.fsPath], { cwd: folder.uri.fsPath, shell: process.platform === "win32" }, (error, stdout, stderr) => {
			const output = `${stdout}\n${stderr}`;
			const documentDiagnostics = [];
			for (const line of output.split(/\r?\n/)) {
				const match = line.match(/(?:^|[\s])(.+?):(\d+):(\d+)\s+(.*)$/);
				if (!match) continue;
				const absolute = path.isAbsolute(match[1]) ? match[1] : path.resolve(folder.uri.fsPath, match[1]);
				if (path.normalize(absolute).toLowerCase() !== path.normalize(document.uri.fsPath).toLowerCase()) continue;
				documentDiagnostics.push(new vscode.Diagnostic(
					new vscode.Range(Number(match[2]) - 1, Number(match[3]) - 1, Number(match[2]) - 1, Number(match[3]) + 100),
					match[4],
					vscode.DiagnosticSeverity.Error,
				));
			}
			diagnostics.set(document.uri, documentDiagnostics);
		});
	};

	context.subscriptions.push(vscode.workspace.onDidSaveTextDocument(runCheck));
	context.subscriptions.push(vscode.workspace.onDidOpenTextDocument((document) => runCheck(document)));

	context.subscriptions.push(vscode.languages.registerCompletionItemProvider("luml", {
		provideCompletionItems(document, position) {
			const linePrefix = document.lineAt(position).text.slice(0, position.character);
			const shortcut = linePrefix.match(/([.#])([A-Za-z_][A-Za-z0-9_-]*)$/);
			if (shortcut) {
				const kind = shortcut[1];
				const name = shortcut[2];
				const item = new vscode.CompletionItem(kind === "." ? `frame class="${name}"` : `frame id="${name}"`, vscode.CompletionItemKind.Snippet);
				const start = position.character - shortcut[0].length;
				item.range = new vscode.Range(position.line, start, position.line, position.character);
				item.insertText = kind === "."
					? new vscode.SnippetString(`<frame class="${name}">$1</frame>`)
					: new vscode.SnippetString(`<frame id="${name}">$1</frame>`);
				item.documentation = kind === "."
					? "Create a Frame and assign the Mochi class."
					: "Create a Frame and assign the Mochi id.";
				return [item];
			}

			const attributeValue = linePrefix.match(/([A-Za-z][A-Za-z0-9_-]*)="([^"]*)$/);
			if (attributeValue) {
				const attribute = attributeValue[1];
				const values = richReference.attributes[attribute]?.values ?? lumlAttributeValues[attribute];
				if (values) {
					const valueStart = position.character - attributeValue[2].length;
					return values.map((value) => {
						const item = new vscode.CompletionItem(value, vscode.CompletionItemKind.Value);
						item.range = new vscode.Range(position.line, valueStart, position.line, position.character);
						item.insertText = value;
						return item;
					});
				}
			}

			const insideTag = /<[A-Za-z][A-Za-z0-9_-]*[^>]*$/.test(linePrefix);
			if (insideTag) {
				return lumlAttributes.map((name) => {
					const item = new vscode.CompletionItem(name, vscode.CompletionItemKind.Property);
					item.insertText = new vscode.SnippetString(`${name}="$1"`);
					item.documentation = richReference.attributes[name]?.documentation ?? "Mochi LUML attribute.";
					return item;
				});
			}
			return lumlTags.map((name) => {
				const item = new vscode.CompletionItem(name, vscode.CompletionItemKind.Class);
				const rich = richReference.elements[name];
				item.documentation = new vscode.MarkdownString(`${rich.documentation}\n\nExample:\n\n\`\`\`luml\n${rich.example}\n\`\`\``);
				item.insertText = new vscode.SnippetString(rich.example?.replace("$0", "$0") ?? `<${name}>$0</${name}>`);
				return item;
			});
		},
	}, "<", ".", "#", "\""));

	context.subscriptions.push(vscode.languages.registerCompletionItemProvider("luss", {
		provideCompletionItems(document, position) {
			const linePrefix = document.lineAt(position).text.slice(0, position.character);
			const valueContext = linePrefix.match(/([A-Za-z][A-Za-z0-9-]*)\s*:\s*([^;}]*)$/);
			if (valueContext) {
				const property = valueContext[1];
				const valuePrefix = valueContext[2];
				const values = richReference.lussProperties[property]?.values ?? lussValues[property] ?? [];
				const generic = ["0", "1px", "8px", "16px", "100%", "calc(100% - 20px)", "transparent", "#ffffff"];
				const candidates = values.length > 0 ? values : generic;
				const start = position.character - valuePrefix.length;
				return candidates.map((value) => {
					const item = new vscode.CompletionItem(value, vscode.CompletionItemKind.Value);
					item.range = new vscode.Range(position.line, start, position.line, position.character);
					item.insertText = value;
					item.documentation = lussValueDocs[value] ?? `Mochi value for ${property}.`;
					return item;
				});
			}
			return lussProperties.map((name) => {
				const item = new vscode.CompletionItem(name, vscode.CompletionItemKind.Property);
				item.insertText = new vscode.SnippetString(`${name}: $1;`);
				const rich = richReference.lussProperties[name];
				item.documentation = new vscode.MarkdownString(
					`${rich?.documentation ?? lussPropertyDocs[name] ?? ""}\n\n` +
					`Context: ${rich?.context ?? "Mochi LUSS"}\n\n` +
					`Example: \`${rich?.example ?? ""}\`\n\n` +
					(rich?.values?.length ? `Values:\n\n${rich.values.map((value) => `- \`${value}\``).join("\n")}` : ""),
				);
				return item;
			});
		},
	}, "-", " ", ":"));

	context.subscriptions.push(vscode.languages.registerHoverProvider("luss", {
		provideHover(document, position) {
			const range = document.getWordRangeAtPosition(position, /[A-Za-z][A-Za-z0-9_-]*|#[0-9A-Fa-f]{6}/);
			if (!range) return undefined;
			const word = document.getText(range);
			const property = (richReference.lussProperties[word] || lussPropertyDocs[word]) ? word : null;
			if (property) {
				const rich = richReference.lussProperties[property];
				const markdown = rich
					? `**Mochi ${property}**\n\n${rich.documentation}\n\nContext: ${rich.context}\n\nExample: \`${rich.example}\`\n\nValues:\n\n${rich.values.map((value) => `- \`${value}\``).join("\n")}`
					: lussPropertyDocs[property];
				return new vscode.Hover(new vscode.MarkdownString(markdown), range);
			}

			const line = document.lineAt(position).text;
			const propertyMatch = line.match(/([A-Za-z][A-Za-z0-9-]*)\s*:/);
			if (!propertyMatch) return undefined;
			const valueProperty = propertyMatch[1];
			const accepted = richReference.lussProperties[valueProperty]?.values ?? lussValues[valueProperty];
			const valueDoc = lussValueDocs[word];
			const markdown = [
				`**Mochi value for \`${valueProperty}\`: \`${word}\`**`,
				valueDoc ?? "",
				accepted ? `\nAccepted suggestions:\n\n${accepted.map((value) => `- \`${value}\``).join("\n")}` : "",
			].filter(Boolean).join("\n\n");
			return new vscode.Hover(new vscode.MarkdownString(markdown), range);
		},
	}));

	context.subscriptions.push(vscode.languages.registerHoverProvider("luml", {
		provideHover(document, position) {
			const range = document.getWordRangeAtPosition(position, /[A-Za-z][A-Za-z0-9_-]*/);
			if (!range) return undefined;
			const word = document.getText(range);
			const element = richReference.elements[word];
			if (element) {
				const markdown = `**Mochi <${word}>**\n\n${element.documentation}\n\nAttributes:\n\n${element.attributes.map((attribute) => `- \`${attribute}\``).join("\n")}\n\nExample:\n\n\`\`\`luml\n${element.example}\n\`\`\``;
				return new vscode.Hover(new vscode.MarkdownString(markdown), range);
			}
			const descriptions = {
				name: "Mochi module name. Required on ui and used as the Luau module identifier.",
				enabled: "Initial ScreenGui Enabled state. Accepted values: true or false.",
				visible: "Initial GuiObject Visible state. Accepted values: true or false.",
				active: "Initial GuiObject Active state. Accepted values: true or false.",
				interactable: "Initial GuiButton Interactable state.",
				rotation: "Initial GuiObject rotation in degrees.",
				"z-index": "Initial GuiObject ZIndex.",
				"rich-text": "Initial TextLabel/TextButton RichText state.",
				"text-wrapped": "Initial text wrapping state.",
				"text-scaled": "Initial text scaling state.",
				"text-truncate": "Text truncation mode: None, AtEnd, or SplitWord.",
				"scale-type": "Image scale mode: Stretch, Slice, Tile, Fit, or Crop.",
				src: "Required image source. For Roblox assets, use rbxassetid:// followed by an asset id.",
			};
			if (!descriptions[word] && !lumlAttributes.includes(word)) return undefined;
			const values = lumlAttributeValues[word];
			const richAttribute = richReference.attributes[word];
			const markdown = `**Mochi LUML attribute \`${word}\`**\n\n${richAttribute?.documentation ?? descriptions[word] ?? "Supported Mochi LUML attribute."}${(richAttribute?.values ?? values) ? `\n\nValues:\n\n${(richAttribute?.values ?? values).map((value) => `- \`${value}\``).join("\n")}` : ""}`;
			return new vscode.Hover(new vscode.MarkdownString(markdown), range);
		},
	}));

	context.subscriptions.push(vscode.languages.registerDocumentFormattingEditProvider(["luml", "luss"], {
		provideDocumentFormattingEdits(document) {
			const text = document.getText();
			if (document.languageId === "luml") return formatLuml(document, text);
			return formatLuss(document, text);
		},
	}));
}

function formatLuml(document, text) {
	const lines = text.replace(/>\s*</g, ">\n<").split(/\r?\n/);
	let depth = 0;
	const formatted = lines.map((raw) => {
		const line = raw.trim();
		if (!line) return "";
		if (/^<\//.test(line)) depth = Math.max(0, depth - 1);
		const output = `${"\t".repeat(depth)}${line}`;
		if (/^<[A-Za-z][^>]*>$/.test(line) && !/^<[/!?]/.test(line) && !/<\/[A-Za-z]/.test(line) && !/\/>$/.test(line)) depth += 1;
		return output;
	});
	return [vscode.TextEdit.replace(fullRange(document), formatted.join("\n").replace(/\n{3,}/g, "\n\n"))];
}

function formatLuss(document, text) {
	const lines = text.split(/\r?\n/);
	let indent = 0;
	const formatted = lines.map((raw) => {
		const line = raw.trim();
		if (!line) return "";
		if (/^}/.test(line)) indent = Math.max(0, indent - 1);
		const output = `${"\t".repeat(indent)}${line}`;
		if (/{[^}]*$/.test(line)) indent += 1;
		return output;
	});
	return [vscode.TextEdit.replace(fullRange(document), formatted.join("\n"))];
}

function fullRange(document) {
	const last = document.lineCount - 1;
	return new vscode.Range(0, 0, last, document.lineAt(last).text.length);
}

function deactivate() {}

module.exports = { activate, deactivate };
