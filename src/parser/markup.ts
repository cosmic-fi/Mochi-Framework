/**
 * @author Cosmic-fi
 * @file src/parser/markup.ts
 * @module Mochi Markup
 * @description Markup implementation for the Mochi Framework.
 * @license MIT
 */

export interface LumlPosition {
	line: number;
	column: number;
}

export interface LumlDiagnostic {
	file: string;
	position: LumlPosition;
	message: string;
	suggestedFix: string;
}

export type LumlTag =
	| "ui"
	| "frame"
	| "scroll"
	| "text"
	| "button"
	| "input"
	| "image"
	| "canvas"
	| "viewport"
	| "video"
	| "billboard"
	| "surface"
	| "grid"
	| "table"
	| "pages"
	| "corner"
	| "stroke"
	| "gradient"
	| "padding"
	| "aspect-ratio"
	| "size-constraint"
	| "text-size-constraint"
	| "flex-item"
	| "property"
	| "link"
	| "template"
	| "component"
	| "import"
	| "slot";

export interface LumlElement {
	tag: LumlTag;
	/** Set for capitalized tags, which refer to an imported component. */
	component?: string;
	position: LumlPosition;
	attributes: Record<string, string>;
	attributePositions: Record<string, LumlPosition>;
	text: string | null;
	children: LumlElement[];
}

export interface LumlDocument {
	root: LumlElement;
}

export interface ParseResult {
	document: LumlDocument | null;
	diagnostics: LumlDiagnostic[];
}

interface Attribute {
	name: string;
	value: string;
	position: LumlPosition;
}

const TAGS: readonly LumlTag[] = [
	"ui",
	"frame",
	"scroll",
	"text",
	"button",
	"input",
	"image",
		"canvas",
	"viewport",
	"video",
	"billboard",
	"surface",
	"grid",
	"table",
	"pages",
	"corner",
	"stroke",
	"gradient",
	"padding",
	"aspect-ratio",
	"size-constraint",
	"text-size-constraint",
	"flex-item",
	"property",
	"link",
	"template",
	"component",
	"import",
	"slot",
];

const ATTRIBUTES: Record<LumlTag, readonly string[]> = {
	ui: ["name", "enabled", "reset-on-spawn", "ignore-inset", "z-index-behavior", "display-order", "auto-localize", "clips-descendants"],
	frame: ["id", "class", "visible", "active", "selectable", "interactable", "clips-descendants", "rotation", "z-index", "auto-localize"],
	scroll: ["id", "class", "visible", "active", "selectable", "interactable", "clips-descendants", "rotation", "z-index", "auto-localize", "scrolling-enabled", "scroll-bar-thickness", "elastic-behavior", "automatic-canvas-size", "scroll-direction"],
	text: ["id", "class", "visible", "active", "selectable", "interactable", "clips-descendants", "rotation", "z-index", "auto-localize", "rich-text", "text-wrapped", "text-scaled", "text-truncate"],
	button: ["id", "class", "visible", "active", "selectable", "interactable", "clips-descendants", "rotation", "z-index", "auto-localize", "rich-text", "text-wrapped", "text-scaled", "text-truncate"],
	input: ["id", "class", "visible", "active", "selectable", "interactable", "clips-descendants", "rotation", "z-index", "auto-localize", "rich-text", "text-wrapped", "text-scaled", "text-editable", "clear-text-on-focus", "multi-line"],
	image: ["id", "class", "src", "visible", "active", "selectable", "interactable", "clips-descendants", "rotation", "z-index", "auto-localize", "scale-type"],
	canvas: ["id", "class", "visible", "active", "selectable", "interactable", "clips-descendants", "rotation", "z-index", "auto-localize", "group-color", "opacity"],
	viewport: ["id", "class", "visible", "active", "selectable", "interactable", "clips-descendants", "rotation", "z-index", "auto-localize"],
	video: ["id", "class", "src", "visible", "active", "selectable", "interactable", "clips-descendants", "rotation", "z-index", "auto-localize", "looped", "playing", "volume"],
	billboard: ["id", "class", "adornee", "enabled", "active", "always-on-top", "brightness", "max-distance", "light-influence", "clips-descendants"],
	surface: ["id", "class", "adornee", "enabled", "always-on-top", "brightness", "canvas-size", "clips-descendants", "light-influence", "max-distance", "pixels-per-stud", "sizing-mode", "tool-punch-through-distance", "z-offset"],
	grid: ["id", "class", "fill-direction", "horizontal-alignment", "vertical-alignment", "sort-order", "cell-size", "cell-padding", "fill-direction-max-cells", "start-corner"],
	table: ["id", "class", "fill-direction", "horizontal-alignment", "vertical-alignment", "sort-order", "fill-empty-space-columns", "fill-empty-space-rows", "major-axis", "padding"],
	pages: ["id", "class", "fill-direction", "horizontal-alignment", "vertical-alignment", "sort-order", "animated", "circular", "easing-direction", "easing-style", "gamepad-input-enabled", "padding", "scroll-wheel-input-enabled", "touch-input-enabled", "tween-time"],
	corner: ["id", "class", "radius", "top-left-radius", "top-right-radius", "bottom-left-radius", "bottom-right-radius"],
	stroke: ["id", "class", "color", "enabled", "thickness", "transparency", "apply-stroke-mode", "line-join-mode", "stroke-sizing-mode", "z-index"],
	gradient: ["id", "class", "enabled", "rotation", "scale", "offset", "tile-mode", "type"],
	padding: ["id", "class", "top", "right", "bottom", "left"],
	"aspect-ratio": ["id", "class", "ratio", "aspect-type", "dominant-axis"],
	"size-constraint": ["id", "class", "min-size", "max-size"],
	"text-size-constraint": ["id", "class", "min-text-size", "max-text-size"],
	"flex-item": ["id", "class", "flex-mode", "grow-ratio", "shrink-ratio", "item-line-alignment"],
	property: ["name", "type", "enum", "value", "id"],
	link: ["href"],
	template: ["name"],
	component: ["name", "props"],
	import: ["name", "from"],
	slot: [],
};

export function parseMarkup(source: string, fileName: string): ParseResult {
	return new MarkupParser(source, fileName).parse();
}

class MarkupParser {
	private index = 0;
	private line = 1;
	private column = 1;
	private readonly diagnostics: LumlDiagnostic[] = [];
	private readonly ids = new Map<string, LumlPosition>();
	private readonly source: string;
	private readonly fileName: string;

	constructor(source: string, fileName: string) {
		this.source = source;
		this.fileName = fileName;
	}

	parse(): ParseResult {
		this.skipWhitespaceAndComments();
		if (this.atEnd()) {
			this.report(this.position(), "Missing root <ui> element.", 'Add an <ui name="Name">...</ui> root element.');
			return { document: null, diagnostics: this.diagnostics };
		}

		const root = this.parseElement();
		this.skipWhitespaceAndComments();
		if (!this.atEnd()) {
			this.report(
				this.position(),
				"Unexpected content after the root element.",
				"Place exactly one <ui>...</ui> element at the document root.",
			);
		}
		if (root.tag !== "ui" && root.tag !== "component") {
			this.report(root.position, 'The document root must be "ui".', "Wrap the document in <ui>...</ui>.");
		}
		if (this.diagnostics.length > 0) {
			return { document: null, diagnostics: this.diagnostics };
		}
		return { document: { root }, diagnostics: [] };
	}

	private parseElement(): LumlElement {
		const position = this.position();
		this.advance();
		const tagPosition = this.position();
		const tagName = this.readName();
		const isComponent = /^[A-Z]/.test(tagName);
		if (!isComponent && !TAGS.includes(tagName as LumlTag)) {
			this.report(
				tagPosition,
				`Unknown tag "${tagName}". Supported tags: ${TAGS.join(", ")}.`,
				`Use one of ${TAGS.join(", ")}, or remove the unsupported element.`,
			);
		}
		const tag = (isComponent ? "frame" : TAGS.includes(tagName as LumlTag) ? tagName : "ui") as LumlTag;

		const attributes: Attribute[] = [];
		let selfClosing = false;
		let openingComplete = false;

		while (!this.atEnd()) {
			this.skipWhitespace();
			if (this.consume("/>")) {
				selfClosing = true;
				openingComplete = true;
				break;
			}
			if (this.consume(">")) {
				openingComplete = true;
				break;
			}
			if (this.atEnd()) {
				break;
			}

			const attributePosition = this.position();
			const name = this.readName();
			if (name.length === 0) {
				this.report(
					this.position(),
					`Malformed opening tag for "${tagName}".`,
					`Finish the opening tag for "${tagName}" with > or />.`,
				);
				this.advanceUntilTagEnd();
				break;
			}
			this.skipWhitespace();
			if (!this.consume("=")) {
				this.report(attributePosition, `Attribute "${name}" on tag "${tagName}" must have a value.`, `Write ${name}="value".`);
				this.advanceUntilTagEnd();
				break;
			}
			this.skipWhitespace();
			const quote = this.current();
			if (quote !== '"' && quote !== "'") {
				this.report(attributePosition, `Attribute "${name}" on tag "${tagName}" must use quotes.`, `Write ${name}="value".`);
				this.advanceUntilTagEnd();
				break;
			}
			this.advance();
			const valueStart = this.index;
			while (!this.atEnd() && this.current() !== quote) {
				this.advance();
			}
			if (this.atEnd()) {
				this.report(attributePosition, `Missing closing quote for attribute "${name}".`, `Add ${quote} after the attribute value.`);
				break;
			}
			const value = this.source.slice(valueStart, this.index);
			this.advance();
			attributes.push({ name, value, position: attributePosition });
		}

		if (!openingComplete) {
			this.report(position, `Unterminated opening tag "<${tagName}".`, `Finish it with > or />.`);
		}

		const values: Record<string, string> = {};
		const attributePositions: Record<string, LumlPosition> = {};
		for (const attribute of attributes) {
			if (!isComponent && !ATTRIBUTES[tag].includes(attribute.name)) {
				const allowed = ATTRIBUTES[tag];
				this.report(
					attribute.position,
					`Unsupported attribute "${attribute.name}" on tag "${tagName}".`,
					allowed.length > 0
						? `Remove it or use ${allowed.map((name) => `"${name}"`).join(" or ")}.`
						: "Remove it.",
				);
				continue;
			}
			if (Object.hasOwn(values, attribute.name)) {
				this.report(
					attribute.position,
					`Duplicate attribute "${attribute.name}" on tag "${tagName}".`,
					`Keep only one "${attribute.name}" attribute.`,
				);
				continue;
			}
			values[attribute.name] = attribute.value;
			attributePositions[attribute.name] = attribute.position;
		}

		const id = values.id;
		if (id !== undefined) {
			const first = this.ids.get(id);
			if (first) {
				this.report(
					attributePositions.id,
					`Duplicate id "${id}" (first declared at line ${first.line}, column ${first.column}).`,
					"Rename the duplicate id or remove it.",
				);
			} else {
				this.ids.set(id, attributePositions.id);
			}
		}

		const element: LumlElement = {
			tag,
			...(isComponent ? { component: tagName } : {}),
			position,
			attributes: values,
			attributePositions,
			text: null,
			children: [],
		};

		if (selfClosing) {
			return element;
		}

		let closed = false;
		while (!this.atEnd()) {
			if (this.startsWith("<!--")) {
				this.skipMarkupComment();
				continue;
			}
			if (this.startsWith("</")) {
				const closePosition = this.position();
				this.advance();
				this.advance();
				const closeName = this.readName();
				this.skipWhitespace();
				if (!this.consume(">")) {
					this.report(this.position(), `Malformed closing tag for "${closeName}".`, `Write </${closeName}>.`);
					this.advanceUntilTagEnd();
				}
				if (closeName !== tagName) {
					this.report(closePosition, `Closing tag "</${closeName}>" does not match "<${tagName}>".`, `Use </${tagName}>.`);
				}
				closed = true;
				break;
			}

			if (this.current() === "<") {
				if (tag === "text" || tag === "input" || tag === "image" || tag === "video" || tag === "link" || tag === "property" || tag === "import" || tag === "slot") {
					this.report(
						this.position(),
						`Tag "${tag}" cannot contain child elements.`,
						`Use a self-closing <${tag} ... /> tag or remove the child element.`,
					);
					this.advanceUntilTagEnd();
					continue;
				}
				element.children.push(this.parseElement());
				continue;
			}

			const textPosition = this.position();
			const text = this.readText();
			if (tag === "text" || tag === "button") {
				element.text = (element.text ?? "") + text;
			} else if (text.trim().length > 0) {
				this.report(
					textPosition,
					`Unexpected text outside a text element (found inside "${tag}").`,
					"Move the text inside a <text> element.",
				);
			}
		}

		if (!closed) {
			this.report(position, `Missing closing tag "</${tagName}>".`, `Add </${tagName}> after the element contents.`);
		}
		return element;
	}

	private readText(): string {
		const start = this.index;
		while (!this.atEnd() && this.current() !== "<") {
			this.advance();
		}
		return this.source.slice(start, this.index);
	}

	private readName(): string {
		const start = this.index;
		if (!/[A-Za-z]/.test(this.current() ?? "")) {
			return "";
		}
		this.advance();
		while (!this.atEnd() && /[A-Za-z0-9_-]/.test(this.current() ?? "")) {
			this.advance();
		}
		return this.source.slice(start, this.index);
	}

	private skipWhitespace(): void {
		while (!this.atEnd() && /\s/.test(this.current() ?? "")) {
			this.advance();
		}
	}

	private skipWhitespaceAndComments(): void {
		while (!this.atEnd()) {
			this.skipWhitespace();
			if (!this.startsWith("<!--")) return;
			this.skipMarkupComment();
		}
	}

	private skipMarkupComment(): void {
		const position = this.position();
		const end = this.source.indexOf("-->", this.index + 4);
		if (end < 0) {
			this.report(position, "Unterminated LUML comment.", "Close the comment with -->.");
			while (!this.atEnd()) this.advance();
			return;
		}
		while (this.index < end + 3) this.advance();
	}

	private advanceUntilTagEnd(): void {
		while (!this.atEnd() && this.current() !== ">") {
			this.advance();
		}
		if (this.current() === ">") {
			this.advance();
		}
	}

	private consume(text: string): boolean {
		if (!this.startsWith(text)) {
			return false;
		}
		for (let count = 0; count < text.length; count += 1) {
			this.advance();
		}
		return true;
	}

	private startsWith(text: string): boolean {
		return this.source.startsWith(text, this.index);
	}

	private current(): string | undefined {
		return this.source[this.index];
	}

	private atEnd(): boolean {
		return this.index >= this.source.length;
	}

	private position(): LumlPosition {
		return { line: this.line, column: this.column };
	}

	private advance(): void {
		if (this.atEnd()) {
			return;
		}
		if (this.current() === "\r" && this.source[this.index + 1] === "\n") {
			this.index += 2;
			this.line += 1;
			this.column = 1;
		} else if (this.current() === "\n") {
			this.index += 1;
			this.line += 1;
			this.column = 1;
		} else {
			this.index += 1;
			this.column += 1;
		}
	}

	private report(position: LumlPosition, message: string, suggestedFix: string): void {
		this.diagnostics.push({ file: this.fileName, position, message, suggestedFix });
	}
}
