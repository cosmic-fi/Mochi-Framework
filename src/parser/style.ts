/**
 * @author Cosmic-fi
 * @file src/parser/style.ts
 * @module Mochi Style
 * @description Style implementation for the Mochi Framework.
 * @license MIT
 */

import type { LumlDiagnostic, LumlPosition } from "./markup.ts";

export interface StyleDeclaration {
	file: string;
	property: string;
	value: string;
	position: LumlPosition;
}

export interface StyleRule {
	file: string;
	selector: string;
	position: LumlPosition;
	declarations: StyleDeclaration[];
}

export interface StyleSheet {
	variables: Record<string, StyleDeclaration>;
	rules: StyleRule[];
}

export interface StyleParseResult {
	styleSheet: StyleSheet | null;
	diagnostics: LumlDiagnostic[];
}

export function parseStyles(source: string, fileName: string): StyleParseResult {
	return new StyleParser(source, fileName).parse();
}

class StyleParser {
	private index = 0;
	private line = 1;
	private column = 1;
	private readonly diagnostics: LumlDiagnostic[] = [];
	private readonly variables: Record<string, StyleDeclaration> = {};
	private readonly rules: StyleRule[] = [];
	private readonly source: string;
	private readonly fileName: string;

	constructor(source: string, fileName: string) {
		this.source = source;
		this.fileName = fileName;
	}

	parse(): StyleParseResult {
		while (true) {
			this.skipSpaceAndComments();
			if (this.atEnd()) {
				break;
			}

			const selectorPosition = this.position();
			const selector = this.readUntil("{").trim();
			if (this.atEnd()) {
				this.report(selectorPosition, "Style selector is missing an opening {.", "Add { after the selector.");
				break;
			}
			this.advance();
			if (selector.length === 0) {
				this.report(selectorPosition, "Style selector cannot be empty.", "Add a tag, class, id, or supported selector.");
				this.skipBlock();
				continue;
			}

			const declarations: StyleDeclaration[] = [];
			let closed = false;
			while (!this.atEnd()) {
				this.skipSpaceAndComments();
				if (this.atEnd()) {
					break;
				}
				if (this.consume("}")) {
					closed = true;
					break;
				}

				const declarationPosition = this.position();
				const property = this.readProperty();
				if (!property) {
					this.report(
						declarationPosition,
						"Expected a style property name.",
						"Write a supported property such as width, height, background, or color.",
					);
					this.skipDeclaration();
					continue;
				}
				this.skipSpaceAndComments();
				if (!this.consume(":")) {
					this.report(declarationPosition, `Style property "${property}" is missing a colon.`, `Write ${property}: value;`);
					this.skipDeclaration();
					continue;
				}

				this.skipSpaceAndComments();
				const valuePosition = this.position();
				const value = this.readValue().trim();
				if (value.length === 0) {
					this.report(valuePosition, `Style property "${property}" has an empty value.`, `Provide a value after ${property}:.`);
					continue;
				}
				if (!this.consume(";") && !this.consume("}")) {
					this.report(valuePosition, `Style property "${property}" must end with ; or }.`, "Terminate the declaration with a semicolon.");
					this.skipDeclaration();
					continue;
				}
				const declaration = { file: this.fileName, property, value, position: declarationPosition };
				if (selector === ":root") {
					if (property.startsWith("--mochi-")) {
						this.report(
							declarationPosition,
							`The "--mochi-" namespace is reserved for registered Mochi extensions.`,
							"Use a design token name such as --accent.",
						);
					} else if (!property.startsWith("--")) {
						this.report(
							declarationPosition,
							`Only custom properties are allowed in :root; found "${property}".`,
							"Declare a variable beginning with -- inside :root.",
						);
					} else {
						this.variables[property] = declaration;
					}
				} else {
					if (property.startsWith("--") && !property.startsWith("--mochi-")) {
						this.report(
							declarationPosition,
							`Custom property "${property}" must be declared inside :root.`,
							`Move ${property} into a :root block.`,
						);
					}
					declarations.push(declaration);
				}
				if (this.source[this.index - 1] === "}") {
					closed = true;
					break;
				}
			}

			if (!closed) {
				this.report(selectorPosition, `Missing closing } for selector "${selector}".`, "Add } after its declarations.");
			}
			if (selector !== ":root") {
				this.rules.push({ file: this.fileName, selector, position: selectorPosition, declarations });
			}
		}

		return {
			styleSheet: this.diagnostics.length === 0
				? { variables: this.variables, rules: this.rules }
				: null,
			diagnostics: this.diagnostics,
		};
	}

	private readProperty(): string {
		const start = this.index;
		if (this.startsWith("--")) {
			this.advance();
			this.advance();
		}
		while (!this.atEnd() && /[A-Za-z0-9_-]/.test(this.current() ?? "")) {
			this.advance();
		}
		return this.source.slice(start, this.index);
	}

	private readValue(): string {
		const start = this.index;
		while (!this.atEnd() && this.current() !== ";" && this.current() !== "}") {
			if (this.current() === "{") {
				break;
			}
			this.advance();
		}
		return this.source.slice(start, this.index);
	}

	private readUntil(delimiter: string): string {
		const start = this.index;
		while (!this.atEnd() && this.current() !== delimiter) {
			this.advance();
		}
		return this.source.slice(start, this.index);
	}

	private skipSpaceAndComments(): void {
		while (!this.atEnd()) {
			if (/\s/.test(this.current() ?? "")) {
				this.advance();
				continue;
			}
			if (this.startsWith("/*")) {
				const position = this.position();
				this.advance();
				this.advance();
				while (!this.atEnd() && !this.startsWith("*/")) {
					this.advance();
				}
				if (this.atEnd()) {
					this.report(position, "Unterminated style comment.", "Close the comment with */.");
					return;
				}
				this.advance();
				this.advance();
				continue;
			}
			break;
		}
	}

	private skipBlock(): void {
		let depth = 1;
		while (!this.atEnd() && depth > 0) {
			if (this.consume("{")) {
				depth += 1;
			} else if (this.consume("}")) {
				depth -= 1;
			} else {
				this.advance();
			}
		}
	}

	private skipDeclaration(): void {
		while (!this.atEnd() && this.current() !== ";" && this.current() !== "}") {
			this.advance();
		}
		if (this.current() === ";") {
			this.advance();
		}
	}

	private consume(value: string): boolean {
		if (!this.startsWith(value)) {
			return false;
		}
		for (let i = 0; i < value.length; i += 1) {
			this.advance();
		}
		return true;
	}

	private startsWith(value: string): boolean {
		return this.source.startsWith(value, this.index);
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
		this.diagnostics.push({
			file: this.fileName,
			position,
			message,
			suggestedFix,
		});
	}
}
