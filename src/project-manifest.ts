/**
 * @author Cosmic-fi
 * @file src/project-manifest.ts
 * @module Mochi Project Manifest
 * @description Project Manifest implementation for the Mochi Framework.
 * @license MIT
 */

import { readFile } from "node:fs/promises";
import path from "node:path";

export type RobloxPropertyValue =
	| string
	| number
	| boolean
	| { $type: "Color3"; r: number; g: number; b: number }
	| { $type: "Vector2"; x: number; y: number }
	| { $type: "Vector3"; x: number; y: number; z: number }
	| { $type: "UDim"; scale: number; offset: number }
	| {
			$type: "UDim2";
			x: { scale: number; offset: number };
			y: { scale: number; offset: number };
	  }
	| { $type: "EnumItem"; enumType: string; name: string };

export interface ProjectNodeDefinition {
	name: string;
	className: string;
	sourcePath?: string;
	properties: Record<string, RobloxPropertyValue>;
	children: ProjectNodeDefinition[];
}

export interface MochiProjectManifest {
	id: string;
	name: string;
	uiTarget: string;
	tree: ProjectNodeDefinition;
}

export interface ProjectDiagnostic {
	file: string;
	position: { line: number; column: number };
	message: string;
	suggestedFix: string;
}

export interface ManifestResult {
	manifest?: MochiProjectManifest;
	diagnostics: ProjectDiagnostic[];
}

const MANIFEST_FILE = "mochi.project.json";
const DEFAULT_UI_TARGET = "ReplicatedStorage/MochiUI";
const UUID_PATTERN = /^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;
const SERVICE_NAMES = new Set([
	"Workspace",
	"Players",
	"Lighting",
	"MaterialService",
	"ReplicatedFirst",
	"ReplicatedStorage",
	"ServerScriptService",
	"ServerStorage",
	"StarterGui",
	"StarterPack",
	"StarterPlayer",
	"Teams",
	"SoundService",
	"Chat",
	"TextChatService",
	"LocalizationService",
	"HttpService",
	"RunService",
	"CollectionService",
	"TeleportService",
	"TweenService",
	"UserInputService",
	"ContextActionService",
	"MarketplaceService",
	"DataStoreService",
	"MemoryStoreService",
	"MessagingService",
	"PolicyService",
	"AnalyticsService",
	"TestService",
	"BadgeService",
	"ContentProvider",
	"Debris",
	"GuiService",
	"HapticService",
	"InsertService",
	"PathfindingService",
	"PhysicsService",
	"ProximityPromptService",
	"TextService",
	"UserService",
	"VRService",
]);

export function isRobloxServiceName(name: string): boolean {
	return SERVICE_NAMES.has(name);
}

type JsonObject = Record<string, unknown>;

class ManifestValidationError extends Error {
	readonly pointer: string;
	readonly suggestedFix: string;

	constructor(message: string, pointer: string, suggestedFix: string) {
		super(message);
		this.pointer = pointer;
		this.suggestedFix = suggestedFix;
	}
}

class DuplicateJsonKeyError extends Error {
	readonly key: string;
	readonly offset: number;

	constructor(key: string, offset: number) {
		super(`Duplicate JSON field "${key}".`);
		this.key = key;
		this.offset = offset;
	}
}

function isObject(value: unknown): value is JsonObject {
	return typeof value === "object" && value !== null && !Array.isArray(value);
}

function fail(pointer: string, message: string, suggestedFix: string): never {
	throw new ManifestValidationError(message, pointer, suggestedFix);
}

function pointerChild(pointer: string, key: string): string {
	const escaped = key.replaceAll("~", "~0").replaceAll("/", "~1");
	return `${pointer}/${escaped}`;
}

function readJsonValueOffsets(source: string): Map<string, number> {
	const offsets = new Map<string, number>();
	let index = 0;

	function skipWhitespace(): void {
		while (/\s/.test(source[index] ?? "")) {
			index++;
		}
	}

	function readString(): string {
		const start = index;
		index++;
		while (index < source.length) {
			if (source[index] === "\\") {
				index += 2;
			} else if (source[index++] === '"') {
				return JSON.parse(source.slice(start, index)) as string;
			}
		}
		return "";
	}

	function readValue(pointer: string): void {
		skipWhitespace();
		offsets.set(pointer, index);

		if (source[index] === "{") {
			index++;
			skipWhitespace();
			const keys = new Set<string>();
			while (source[index] !== "}") {
				const keyOffset = index;
				const key = readString();
				if (keys.has(key)) {
					throw new DuplicateJsonKeyError(key, keyOffset);
				}
				keys.add(key);
				skipWhitespace();
				index++;
				readValue(pointerChild(pointer, key));
				skipWhitespace();
				if (source[index] === ",") {
					index++;
					skipWhitespace();
				}
			}
			index++;
			return;
		}

		if (source[index] === "[") {
			index++;
			skipWhitespace();
			let item = 0;
			while (source[index] !== "]") {
				readValue(pointerChild(pointer, String(item++)));
				skipWhitespace();
				if (source[index] === ",") {
					index++;
					skipWhitespace();
				}
			}
			index++;
			return;
		}

		if (source[index] === '"') {
			readString();
			return;
		}

		while (index < source.length && !/[\s,}\]]/.test(source[index])) {
			index++;
		}
	}

	readValue("");
	return offsets;
}

function positionAt(source: string, offset: number): { line: number; column: number } {
	const safeOffset = Math.max(0, Math.min(offset, source.length));
	const prefix = source.slice(0, safeOffset);
	const lineBreak = prefix.lastIndexOf("\n");
	return {
		line: prefix.split("\n").length,
		column: safeOffset - lineBreak,
	};
}

function syntaxErrorOffset(error: SyntaxError, source: string): number {
	const position = error.message.match(/position\s+(\d+)/i);
	if (position) {
		return Number(position[1]);
	}

	const lineAndColumn = error.message.match(/line\s+(\d+)\s+column\s+(\d+)/i);
	if (lineAndColumn) {
		const targetLine = Number(lineAndColumn[1]);
		const targetColumn = Number(lineAndColumn[2]);
		let offset = 0;
		for (let line = 1; line < targetLine; line++) {
			const nextLineBreak = source.indexOf("\n", offset);
			if (nextLineBreak < 0) {
				return source.length;
			}
			offset = nextLineBreak + 1;
		}
		return Math.min(source.length, offset + targetColumn - 1);
	}

	return findJsonSyntaxErrorOffset(source);
}

function findJsonSyntaxErrorOffset(source: string): number {
	let index = 0;

	function skipWhitespace(): void {
		while (source[index] === " " || source[index] === "\t" || source[index] === "\n" || source[index] === "\r") {
			index++;
		}
	}

	function parseString(): boolean {
		if (source[index] !== '"') {
			return false;
		}
		index++;
		while (index < source.length) {
			const characterIndex = index;
			const character = source[index++];
			if (character === '"') {
				return true;
			}
			if (character.charCodeAt(0) < 0x20) {
				index = characterIndex;
				return false;
			}
			if (character === "\\") {
				const escapeIndex = index;
				const escape = source[index++];
				if (escape === "u") {
					for (let count = 0; count < 4; count++) {
						if (!/[0-9a-f]/i.test(source[index] ?? "")) {
							return false;
						}
						index++;
					}
				} else if (!'"\\/bfnrt'.includes(escape ?? "")) {
					index = escapeIndex;
					return false;
				}
			}
		}
		return false;
	}

	function parseNumber(): boolean {
		if (source[index] === "-") {
			index++;
		}
		if (source[index] === "0") {
			index++;
			if (/[0-9]/.test(source[index] ?? "")) {
				return false;
			}
		} else if (/[1-9]/.test(source[index] ?? "")) {
			while (/[0-9]/.test(source[index] ?? "")) {
				index++;
			}
		} else {
			return false;
		}

		if (source[index] === ".") {
			index++;
			if (!/[0-9]/.test(source[index] ?? "")) {
				return false;
			}
			while (/[0-9]/.test(source[index] ?? "")) {
				index++;
			}
		}
		if (source[index] === "e" || source[index] === "E") {
			index++;
			if (source[index] === "+" || source[index] === "-") {
				index++;
			}
			if (!/[0-9]/.test(source[index] ?? "")) {
				return false;
			}
			while (/[0-9]/.test(source[index] ?? "")) {
				index++;
			}
		}
		return true;
	}

	function parseValue(): boolean {
		skipWhitespace();
		const start = index;
		if (source[index] === "{") {
			index++;
			skipWhitespace();
			if (source[index] === "}") {
				index++;
				return true;
			}
			while (index < source.length) {
				const keyStart = index;
				if (!parseString()) {
					index = keyStart;
					return false;
				}
				skipWhitespace();
				if (source[index] !== ":") {
					return false;
				}
				index++;
				if (!parseValue()) {
					return false;
				}
				skipWhitespace();
				if (source[index] === "}") {
					index++;
					return true;
				}
				if (source[index] !== ",") {
					return false;
				}
				index++;
				skipWhitespace();
			}
			return false;
		}
		if (source[index] === "[") {
			index++;
			skipWhitespace();
			if (source[index] === "]") {
				index++;
				return true;
			}
			while (index < source.length) {
				if (!parseValue()) {
					return false;
				}
				skipWhitespace();
				if (source[index] === "]") {
					index++;
					return true;
				}
				if (source[index] !== ",") {
					return false;
				}
				index++;
				skipWhitespace();
			}
			return false;
		}
		if (source[index] === '"') {
			return parseString();
		}
		for (const literal of ["true", "false", "null"]) {
			if (source.startsWith(literal, index)) {
				index += literal.length;
				return true;
			}
		}
		if (source[index] === "-" || /[0-9]/.test(source[index] ?? "")) {
			return parseNumber();
		}
		index = start;
		return false;
	}

	if (!parseValue()) {
		return index;
	}
	skipWhitespace();
	return index;
}

function requireFiniteNumber(value: unknown, pointer: string, name: string): number {
	if (typeof value !== "number" || !Number.isFinite(value)) {
		fail(pointer, `Property component "${name}" must be a finite number.`, "Use a finite JSON number.");
	}
	return value;
}

function hasExactKeys(value: JsonObject, expected: string[]): boolean {
	const actual = Object.keys(value);
	return actual.length === expected.length && expected.every((key) => Object.hasOwn(value, key));
}

function parseAxis(value: unknown, pointer: string): { scale: number; offset: number } {
	if (!isObject(value) || !hasExactKeys(value, ["scale", "offset"])) {
		fail(pointer, "UDim2 axes must contain exactly scale and offset.", 'Use { "scale": 0, "offset": 0 }.');
	}
	return {
		scale: requireFiniteNumber(value.scale, pointerChild(pointer, "scale"), "scale"),
		offset: requireFiniteNumber(value.offset, pointerChild(pointer, "offset"), "offset"),
	};
}

function parsePropertyValue(value: unknown, pointer: string): RobloxPropertyValue {
	if (typeof value === "string" || typeof value === "boolean") {
		return value;
	}
	if (typeof value === "number" && Number.isFinite(value)) {
		return value;
	}
	if (!isObject(value)) {
		fail(pointer, "Property values must be strings, finite numbers, booleans, or supported tagged values.", "Use a supported JSON primitive or tagged Roblox value.");
	}

	const type = value.$type;
	if (typeof type !== "string") {
		fail(pointer, "Object property values must use a supported $type tag.", 'Add a supported "$type" tag.');
	}

	switch (type) {
		case "Color3":
			if (!hasExactKeys(value, ["$type", "r", "g", "b"])) {
				fail(pointer, "Color3 values must contain exactly r, g, and b.", 'Use { "$type": "Color3", "r": 0, "g": 0, "b": 0 }.');
			}
			return {
				$type: type,
				r: requireFiniteNumber(value.r, pointerChild(pointer, "r"), "r"),
				g: requireFiniteNumber(value.g, pointerChild(pointer, "g"), "g"),
				b: requireFiniteNumber(value.b, pointerChild(pointer, "b"), "b"),
			};
		case "Vector2":
			if (!hasExactKeys(value, ["$type", "x", "y"])) {
				fail(pointer, "Vector2 values must contain exactly x and y.", 'Use { "$type": "Vector2", "x": 0, "y": 0 }.');
			}
			return {
				$type: type,
				x: requireFiniteNumber(value.x, pointerChild(pointer, "x"), "x"),
				y: requireFiniteNumber(value.y, pointerChild(pointer, "y"), "y"),
			};
		case "Vector3":
			if (!hasExactKeys(value, ["$type", "x", "y", "z"])) {
				fail(pointer, "Vector3 values must contain exactly x, y, and z.", 'Use { "$type": "Vector3", "x": 0, "y": 0, "z": 0 }.');
			}
			return {
				$type: type,
				x: requireFiniteNumber(value.x, pointerChild(pointer, "x"), "x"),
				y: requireFiniteNumber(value.y, pointerChild(pointer, "y"), "y"),
				z: requireFiniteNumber(value.z, pointerChild(pointer, "z"), "z"),
			};
		case "UDim":
			if (!hasExactKeys(value, ["$type", "scale", "offset"])) {
				fail(pointer, "UDim values must contain exactly scale and offset.", 'Use { "$type": "UDim", "scale": 0, "offset": 0 }.');
			}
			return {
				$type: type,
				scale: requireFiniteNumber(value.scale, pointerChild(pointer, "scale"), "scale"),
				offset: requireFiniteNumber(value.offset, pointerChild(pointer, "offset"), "offset"),
			};
		case "UDim2":
			if (!hasExactKeys(value, ["$type", "x", "y"])) {
				fail(pointer, "UDim2 values must contain exactly x and y.", 'Use { "$type": "UDim2", "x": { "scale": 0, "offset": 0 }, "y": { "scale": 0, "offset": 0 } }.');
			}
			return {
				$type: type,
				x: parseAxis(value.x, pointerChild(pointer, "x")),
				y: parseAxis(value.y, pointerChild(pointer, "y")),
			};
		case "EnumItem":
			if (!hasExactKeys(value, ["$type", "enumType", "name"])
				|| typeof value.enumType !== "string"
				|| !value.enumType.trim()
				|| typeof value.name !== "string"
				|| !value.name.trim()) {
				fail(pointer, "EnumItem values must contain non-empty enumType and name strings.", 'Use { "$type": "EnumItem", "enumType": "Font", "name": "Gotham" }.');
			}
			return { $type: type, enumType: value.enumType, name: value.name };
		default:
			fail(pointer, `Unsupported Roblox property type "${type}".`, "Use Color3, Vector2, Vector3, UDim, UDim2, or EnumItem.");
	}
}

function normalizeProjectPath(value: unknown, pointer: string, label: string): string {
	if (typeof value !== "string"
		|| value.length === 0
		|| value.startsWith("/")
		|| /^[a-z]:/i.test(value)
		|| value.includes("\\")) {
		fail(pointer, `${label} must be a non-empty relative path using forward slashes.`, 'Use a project-relative path such as "src/ReplicatedStorage".');
	}

	const segments = value.split("/");
	if (segments.some((segment) => segment.length === 0 || segment === "." || segment === "..")) {
		fail(pointer, `${label} cannot contain empty, "." or ".." path segments.`, 'Use a normalized relative path such as "src/ReplicatedStorage".');
	}
	return segments.join("/");
}

function normalizeNode(
	name: string,
	value: unknown,
	pointer: string,
	isRoot: boolean,
	isRootChild: boolean,
	paths: Set<string>,
): ProjectNodeDefinition {
	if (!isObject(value)) {
		fail(pointer, "Project tree nodes must be JSON objects.", "Use an object with optional $className, $path, and $properties fields.");
	}

	for (const key of Object.keys(value)) {
		if (key.startsWith("$") && !["$className", "$path", "$properties"].includes(key)) {
			fail(pointerChild(pointer, key), `Unsupported project node field "${key}".`, "Remove the unsupported field or use $className, $path, or $properties.");
		}
	}

	if (!name.trim() || name === "." || name === ".." || name.includes("/") || name.includes("\\")) {
		fail(pointer, `Invalid project tree node name "${name}".`, "Use a non-empty instance name that is not a dot segment and contains no path separators.");
	}

	const classNameValue = value.$className;
	if (classNameValue !== undefined && (typeof classNameValue !== "string" || !classNameValue.trim())) {
		fail(pointerChild(pointer, "$className"), "$className must be a non-empty string.", "Use a valid Roblox class name.");
	}
	if (isRoot && classNameValue !== "DataModel") {
		fail(pointerChild(pointer, "$className"), 'The project tree root must have "$className": "DataModel".', 'Set the root "$className" to "DataModel".');
	}

	const className = isRoot
		? "DataModel"
		: typeof classNameValue === "string"
			? classNameValue
			: isRootChild && SERVICE_NAMES.has(name)
				? name
				: "Folder";

	let sourcePath: string | undefined;
	if (value.$path !== undefined) {
		sourcePath = normalizeProjectPath(value.$path, pointerChild(pointer, "$path"), "$path");
		if (paths.has(sourcePath)) {
			fail(pointerChild(pointer, "$path"), `Duplicate source mapping "${sourcePath}".`, "Give each mapped node a unique source path.");
		}
		paths.add(sourcePath);
	}

	if (isRoot && sourcePath !== undefined) {
		fail(pointerChild(pointer, "$path"), "The DataModel root cannot map to a filesystem path.", "Put $path on a service or folder beneath the DataModel root.");
	}

	const properties: Record<string, RobloxPropertyValue> = {};
	if (value.$properties !== undefined) {
		if (!isObject(value.$properties)) {
			fail(pointerChild(pointer, "$properties"), "$properties must be an object.", "Use an object containing supported Roblox properties.");
		}
		for (const [propertyName, propertyValue] of Object.entries(value.$properties)) {
			if (!propertyName.trim()) {
				fail(pointerChild(pointerChild(pointer, "$properties"), propertyName), "Property names cannot be empty.", "Use a Roblox property name.");
			}
			properties[propertyName] = parsePropertyValue(
				propertyValue,
				pointerChild(pointerChild(pointer, "$properties"), propertyName),
			);
		}
	}

	const children: ProjectNodeDefinition[] = [];
	for (const [childName, childValue] of Object.entries(value)) {
		if (childName.startsWith("$")) {
			continue;
		}
		children.push(normalizeNode(
			childName,
			childValue,
			pointerChild(pointer, childName),
			false,
			isRoot,
			paths,
		));
	}

	const node: ProjectNodeDefinition = { name, className, properties, children };
	if (sourcePath !== undefined) {
		node.sourcePath = sourcePath;
	}
	return node;
}

function diagnostic(source: string, offset: number, message: string, suggestedFix: string): ProjectDiagnostic {
	return {
		file: MANIFEST_FILE,
		position: positionAt(source, offset),
		message,
		suggestedFix,
	};
}

function pointerOffset(pointer: string, offsets: Map<string, number>): number {
	let current = pointer;
	while (!offsets.has(current) && current !== "") {
		current = current.slice(0, current.lastIndexOf("/"));
	}
	return offsets.get(current) ?? 0;
}

function parseManifest(value: unknown): MochiProjectManifest {
	if (!isObject(value)) {
		fail("", "The project manifest must be a JSON object.", "Use a JSON object with id, name, and tree fields.");
	}

	for (const key of Object.keys(value)) {
		if (!["id", "name", "uiTarget", "tree"].includes(key)) {
			fail(pointerChild("", key), `Unsupported manifest field "${key}".`, "Remove the unsupported field or use id, name, uiTarget, or tree.");
		}
	}

	if (typeof value.id !== "string" || !UUID_PATTERN.test(value.id)) {
		fail("/id", "Project id must be a UUID.", "Set id to a UUID generated for this project.");
	}
	if (typeof value.name !== "string" || !value.name.trim()) {
		fail("/name", "Project name must be a non-empty string.", "Set name to a non-empty project name.");
	}

	const uiTarget = value.uiTarget === undefined
		? DEFAULT_UI_TARGET
		: normalizeProjectPath(value.uiTarget, "/uiTarget", "uiTarget");

	const tree = normalizeNode("DataModel", value.tree, "/tree", true, false, new Set());
	return {
		id: value.id,
		name: value.name,
		uiTarget,
		tree,
	};
}

function isMissingFileError(error: unknown): boolean {
	return isObject(error) && error.code === "ENOENT";
}

export async function readMochiProject(root: string): Promise<ManifestResult> {
	let source: string;
	try {
		source = await readFile(path.join(root, MANIFEST_FILE), "utf8");
	} catch (error) {
		if (isMissingFileError(error)) {
			return {
				diagnostics: [diagnostic(
					"",
					0,
					`Project manifest "${MANIFEST_FILE}" was not found.`,
					"Create a mochi.project.json file in the project root.",
				)],
			};
		}
		throw error;
	}

	let parsed: unknown;
	try {
		parsed = JSON.parse(source) as unknown;
	} catch (error) {
		if (!(error instanceof SyntaxError)) {
			throw error;
		}
		return {
			diagnostics: [diagnostic(
				source,
				syntaxErrorOffset(error, source),
				`Invalid JSON: ${error.message}`,
				"Fix the JSON syntax in mochi.project.json.",
			)],
		};
	}

	let offsets: Map<string, number>;
	try {
		offsets = readJsonValueOffsets(source);
	} catch (error) {
		if (!(error instanceof DuplicateJsonKeyError)) {
			throw error;
		}
		return {
			diagnostics: [diagnostic(
				source,
				error.offset,
				error.message,
				`Remove the repeated "${error.key}" field from mochi.project.json.`,
			)],
		};
	}

	try {
		return { manifest: parseManifest(parsed), diagnostics: [] };
	} catch (error) {
		if (!(error instanceof ManifestValidationError)) {
			throw error;
		}
		return {
			diagnostics: [diagnostic(
				source,
				pointerOffset(error.pointer, offsets),
				error.message,
				error.suggestedFix,
			)],
		};
	}
}
