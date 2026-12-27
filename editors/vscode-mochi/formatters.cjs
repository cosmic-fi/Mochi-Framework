function indentation(options) {
	if (!options?.insertSpaces) return "\t";
	const tabSize = Number.isInteger(options.tabSize) && options.tabSize > 0 ? options.tabSize : 4;
	return " ".repeat(tabSize);
}

function lineEnding(text) {
	return text.includes("\r\n") ? "\r\n" : "\n";
}

function formatLuml(text, options) {
	const tokens = tokenizeLuml(text);
	const cursor = { index: 0 };
	const parsed = parseLumlNodes(tokens, cursor, null, [], text);
	const eol = lineEnding(text);
	const unit = indentation(options);
	const lines = [];

	for (const node of parsed.nodes) {
		if (node.type === "text" && !node.raw.trim()) continue;
		lines.push(renderLumlNode(node, 0, unit, eol));
	}

	const result = lines.join(eol);
	return result && /(?:\r\n|\n)$/.test(text) ? result + eol : result;
}

function tokenizeLuml(text) {
	const tokens = [];
	let index = 0;

	while (index < text.length) {
		if (text.startsWith("<!--", index)) {
			const end = text.indexOf("-->", index + 4);
			const tokenEnd = end < 0 ? text.length : end + 3;
			tokens.push({ type: "comment", raw: text.slice(index, tokenEnd), start: index, end: tokenEnd });
			index = tokenEnd;
			continue;
		}

		if (isLumlTagStart(text, index)) {
			const end = findTagEnd(text, index);
			if (end >= 0) {
				const raw = text.slice(index, end + 1);
				const match = raw.match(/^<\s*(\/?)\s*([A-Za-z][A-Za-z0-9_-]*)/);
				if (match) {
					tokens.push({
						type: "tag",
						raw,
						name: match[2],
						closing: match[1] === "/",
						selfClosing: match[1] !== "/" && /\/\s*>$/.test(raw),
						start: index,
						end: end + 1,
					});
					index = end + 1;
					continue;
				}
			}
		}

		let next = index + 1;
		while (next < text.length && !text.startsWith("<!--", next) && !isLumlTagStart(text, next)) next += 1;
		tokens.push({ type: "text", raw: text.slice(index, next), start: index, end: next });
		index = next;
	}

	return tokens;
}

function isLumlTagStart(text, index) {
	if (text[index] !== "<") return false;
	const next = text[index + 1];
	return /[A-Za-z]/.test(next ?? "") || (next === "/" && /[A-Za-z]/.test(text[index + 2] ?? ""));
}

function findTagEnd(text, start) {
	let quote = "";
	for (let index = start + 1; index < text.length; index += 1) {
		const character = text[index];
		if (quote) {
			if (character === "\\") {
				index += 1;
			} else if (character === quote) {
				quote = "";
			}
		} else if (character === "\"" || character === "'") {
			quote = character;
		} else if (character === ">") {
			return index;
		}
	}
	return -1;
}

function parseLumlNodes(tokens, cursor, expectedTag, ancestors, source) {
	const nodes = [];

	while (cursor.index < tokens.length) {
		const token = tokens[cursor.index];
		if (token.type === "tag" && token.closing) {
			if (token.name === expectedTag) {
				cursor.index += 1;
				return { nodes, closingTag: token };
			}
			if (ancestors.includes(token.name)) return { nodes, closingTag: null };
			nodes.push({ type: "raw", raw: token.raw, start: token.start, end: token.end });
			cursor.index += 1;
			continue;
		}

		if (token.type !== "tag" || token.selfClosing) {
			nodes.push(token);
			cursor.index += 1;
			continue;
		}

		cursor.index += 1;
		const nested = parseLumlNodes(tokens, cursor, token.name, [...ancestors, ...(expectedTag ? [expectedTag] : [])], source);
		const end = nested.closingTag?.end ?? nested.nodes.at(-1)?.end ?? token.end;
		nodes.push({
			type: "element",
			openingTag: token,
			closingTag: nested.closingTag,
			children: nested.nodes,
			raw: source.slice(token.start, end),
		});
	}

	return { nodes, closingTag: null };
}

function renderLumlNode(node, depth, unit, eol) {
	const prefix = unit.repeat(depth);
	if (node.type !== "element") return prefix + node.raw;

	const children = node.children;
	const hasMarkup = children.some((child) => child.type === "element" || child.type === "comment" || child.type === "raw");
	const hasText = children.some((child) => child.type === "text" && /\S/.test(child.raw));
	if (hasMarkup && hasText) return prefix + node.raw;

	if (!hasMarkup) {
		const content = children.map((child) => child.raw).join("");
		return prefix + node.openingTag.raw + content + (node.closingTag?.raw ?? "");
	}

	const lines = [prefix + node.openingTag.raw];
	for (const child of children) {
		if (child.type === "text" && !child.raw.trim()) continue;
		lines.push(renderLumlNode(child, depth + 1, unit, eol));
	}
	if (node.closingTag) lines.push(prefix + node.closingTag.raw);
	return lines.join(eol);
}

function formatLuss(text, options) {
	const eol = lineEnding(text);
	const unit = indentation(options);
	const lines = [];
	let segment = "";
	let depth = 0;
	let quote = "";
	let escaped = false;
	let comment = false;
	let parentheses = 0;

	const pushSegment = (suffix, declaration) => {
		let value = segment.trim();
		segment = "";
		if (!value) {
			if (suffix === ";") lines.push(unit.repeat(Math.max(depth, 0)) + suffix);
			return;
		}
		if (declaration && depth > 0) value = normalizeDeclaration(value);
		lines.push(unit.repeat(Math.max(depth, 0)) + value + suffix);
	};

	for (let index = 0; index < text.length; index += 1) {
		const character = text[index];
		const next = text[index + 1];

		if (comment) {
			segment += character;
			if (character === "*" && next === "/") {
				segment += next;
				index += 1;
				comment = false;
			}
			continue;
		}
		if (quote) {
			segment += character;
			if (escaped) escaped = false;
			else if (character === "\\") escaped = true;
			else if (character === quote) quote = "";
			continue;
		}
		if (character === "/" && next === "*") {
			segment += "/*";
			index += 1;
			comment = true;
			continue;
		}
		if (character === "\"" || character === "'") {
			segment += character;
			quote = character;
			continue;
		}
		if (character === "(") parentheses += 1;
		else if (character === ")") parentheses = Math.max(0, parentheses - 1);

		if (parentheses === 0 && character === "{") {
			const selector = segment.trim();
			segment = "";
			lines.push(unit.repeat(Math.max(depth, 0)) + (selector ? `${selector} {` : "{"));
			depth += 1;
		} else if (parentheses === 0 && character === ";") {
			pushSegment(";", true);
		} else if (parentheses === 0 && character === "}") {
			pushSegment("", depth > 0);
			depth = Math.max(depth - 1, 0);
			lines.push(unit.repeat(depth) + "}");
		} else {
			segment += character;
		}
	}

	pushSegment("", depth > 0);
	const result = lines.join(eol);
	return result && /(?:\r\n|\n)$/.test(text) ? result + eol : result;
}

function normalizeDeclaration(value) {
	let quote = "";
	let escaped = false;
	let comment = false;
	let parentheses = 0;

	for (let index = 0; index < value.length; index += 1) {
		const character = value[index];
		const next = value[index + 1];
		if (comment) {
			if (character === "*" && next === "/") {
				index += 1;
				comment = false;
			}
			continue;
		}
		if (quote) {
			if (escaped) escaped = false;
			else if (character === "\\") escaped = true;
			else if (character === quote) quote = "";
			continue;
		}
		if (character === "/" && next === "*") {
			index += 1;
			comment = true;
		} else if (character === "\"" || character === "'") {
			quote = character;
		} else if (character === "(") {
			parentheses += 1;
		} else if (character === ")") {
			parentheses = Math.max(0, parentheses - 1);
		} else if (character === ":" && parentheses === 0) {
			return `${value.slice(0, index).trim()}: ${value.slice(index + 1).trim()}`;
		}
	}
	return value;
}

module.exports = { formatLuml, formatLuss };
