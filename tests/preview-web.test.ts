import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";
import { createContext, runInContext, runInNewContext } from "node:vm";

interface PreviewUi {
	name: string;
	root?: PreviewNode;
	styleRules?: { selector: string }[];
	sourceFile?: string;
}

interface PreviewNode {
	id?: string;
	className: string;
	classes: string[];
	children: PreviewNode[];
	properties: Record<string, unknown>;
	layout?: Record<string, unknown>;
}

interface CanvasTransform {
	x: number;
	y: number;
	scale: number;
}

interface FakePreviewEvent {
	target: FakePreviewElement;
	currentTarget: FakePreviewElement;
	defaultPrevented: boolean;
	button?: number;
	altKey?: boolean;
	deltaY?: number;
	pointerId?: number;
	clientX?: number;
	clientY?: number;
	bubbles?: boolean;
	preventDefault(): void;
	stopPropagation(): void;
}

class FakePreviewElement {
	className = "";
	dataset: Record<string, string> = {};
	children: FakePreviewElement[] = [];
	attributes = new Map<string, string>();
	listeners = new Map<string, ((event: FakePreviewEvent) => void)[]>();
	style: { [key: string]: unknown; setProperty(name: string, value: string): void } = {
		setProperty(name, value) { this[name] = value; },
	};
	textContent = "";
	value = "";
	placeholder = "";
	readOnly = false;
	title = "";
	hidden = false;
	disabled = false;
	clientWidth = 800;
	clientHeight = 600;
	parentElement: FakePreviewElement | null = null;

	append(...children: FakePreviewElement[]): void {
		for (const child of children) child.parentElement = this;
		this.children.push(...children);
	}

	replaceChildren(...children: FakePreviewElement[]): void {
		this.children = [];
		this.append(...children);
	}

	addEventListener(name: string, listener: (event: FakePreviewEvent) => void): void {
		const listeners = this.listeners.get(name) ?? [];
		listeners.push(listener);
		this.listeners.set(name, listeners);
	}

	setAttribute(name: string, value: string): void {
		this.attributes.set(name, value);
	}

	dispatchEvent(name: string, values: Partial<FakePreviewEvent> = {}): FakePreviewEvent {
		let propagationStopped = false;
		const event: FakePreviewEvent = {
			...values,
			target: values.target ?? this,
			currentTarget: this,
			defaultPrevented: false,
			preventDefault() { this.defaultPrevented = true; },
			stopPropagation() { propagationStopped = true; },
		};
		for (let current: FakePreviewElement | null = this; current; current = values.bubbles && !propagationStopped
			? current.parentElement
			: null) {
			event.currentTarget = current;
			for (const listener of current.listeners.get(name) ?? []) listener(event);
		}
		return event;
	}

	click(): void {
		this.dispatchEvent("click", { bubbles: true });
	}

	setPointerCapture(): void {}

	getBoundingClientRect(): { left: number; top: number; width: number; height: number } {
		return { left: 0, top: 0, width: this.clientWidth, height: this.clientHeight };
	}

	closest(selector: string): FakePreviewElement | null {
		for (let element: FakePreviewElement | null = this; element; element = element.parentElement) {
			if ((selector === "[data-preview-node-key]" && element.dataset.previewNodeKey !== undefined)
				|| (selector === "[data-ui-name]" && element.dataset.uiName !== undefined)) {
				return element;
			}
		}
		return null;
	}

	querySelectorAll(selector: string): FakePreviewElement[] {
		const matches: FakePreviewElement[] = [];
		const visit = (element: FakePreviewElement): void => {
			if ((selector === "[data-preview-node-key]" && element.dataset.previewNodeKey !== undefined)
				|| (selector === "[data-viewport]" && element.dataset.viewport !== undefined)
				|| (selector === "[data-ui-name]" && element.dataset.uiName !== undefined)) {
				matches.push(element);
			}
			for (const child of element.children) visit(child);
		};
		visit(this);
		return matches;
	}
}

interface FakePreviewDocument {
	createElement(tagName: string): FakePreviewElement;
	createElementNS?(namespace: string, tagName: string): FakePreviewElement;
}

interface PreviewDiagnostic {
	file: string;
	line: number;
	column: number;
	message: string;
	suggestedFix: string;
}

interface PreviewClientState {
	revision: number;
	serverSessionId: string;
	projectId: string | null;
	projectName: string | null;
	uis: PreviewUi[];
	diagnostics: PreviewDiagnostic[];
}

interface PreviewResponse {
	previewProtocol: 2;
	revision: number;
	changed: boolean;
	serverSessionId?: string;
	projectId: string | null;
	projectName: string | null;
	uis: PreviewUi[];
	diagnostics: PreviewDiagnostic[];
}

interface BrowserPreviewRenderer {
	selectPreviewUi(uis: PreviewUi[], selectedName: string | null): PreviewUi | null;
	previewGuiKind(className: string): string;
	udimToCss(value: { scale: number; offset: number }): string;
	zoomCanvasAtPoint(
		current: CanvasTransform,
		point: { x: number; y: number },
		requestedScale: number,
	): CanvasTransform;
	fitCanvasToViewport(
		artboard: { width: number; height: number },
		canvas: { width: number; height: number },
	): CanvasTransform;
	gridStepForZoom(scale: number): number;
	previewNodeKey(node: { id?: string }, path: number[]): string;
	artboardDimensions(
		root: PreviewNode,
		kind: string,
		viewport: { width: number; height: number },
	): { width: number; height: number };
	renderPreviewUi(
		ui: PreviewUi,
		viewport: { width: number; height: number },
		documentRef?: FakePreviewDocument,
		selectedNodeKey?: string | null,
	): { element: FakePreviewElement; warnings: string[] };
	updatePreviewState(current: PreviewClientState, response: PreviewResponse): PreviewClientState;
}

async function loadRenderer() {
	const source = await readFile(new URL("../src/preview/web/renderer.js", import.meta.url), "utf8");
	const scope: { MochiPreviewRenderer?: BrowserPreviewRenderer } = {};
	runInNewContext(source, scope);
	return scope.MochiPreviewRenderer;
}

function createPreviewUi(name: string, text: string): PreviewUi {
	return {
		name,
		sourceFile: `src/UI/${name.toLowerCase()}.luml`,
		styleRules: [],
		root: {
			className: "ScreenGui",
			classes: [],
			children: [{
				id: "card",
				className: "Frame",
				classes: [],
				children: [{
					id: "title",
					className: "TextLabel",
					classes: [],
					children: [],
					properties: { Name: "Title", Text: text },
				}],
				properties: { Name: "Card" },
			}],
			properties: { Name: name },
		},
	};
}

function createPreviewResponse(
	uis: PreviewUi[],
	revision = 1,
	projectName = "Example",
	diagnostics: PreviewDiagnostic[] = [],
	changed = true,
): PreviewResponse {
	return {
		previewProtocol: 2,
		revision,
		changed,
		serverSessionId: "session-1",
		projectId: "project",
		projectName,
		uis,
		diagnostics,
	};
}

async function startPreviewClient(responses: PreviewResponse[], responseStatus = 200) {
	const rendererSource = await readFile(new URL("../src/preview/web/renderer.js", import.meta.url), "utf8");
	const clientSource = await readFile(new URL("../src/preview/web/preview.js", import.meta.url), "utf8");
	const selectors = [
		"#project-name", "#preview-status", "#status-message", "#module-list", "#module-count", "#layer-tree",
		"#preview-size", "#zoom-readout", "#canvas-viewport", "#canvas-world", "#preview-empty",
		"#preview-inspector", "#fit-canvas", "#preview-diagnostics", "#diagnostic-list",
		"#preview-warnings", "#warning-list",
	];
	const elements = new Map<string, FakePreviewElement>(
		selectors.map((selector) => [selector, new FakePreviewElement()]),
	);
	elements.get("#canvas-viewport")!.append(
		elements.get("#preview-empty")!,
		elements.get("#canvas-world")!,
	);
	const viewportButtons = ["Phone", "Tablet", "Desktop"].map((viewport) => {
		const button = new FakePreviewElement();
		button.dataset.viewport = viewport;
		return button;
	});
	const timers: (() => void)[] = [];
	let fetchCount = 0;
	const context = createContext({
		document: {
			querySelector: (selector: string) => elements.get(selector),
			querySelectorAll: (selector: string) => selector === "[data-viewport]" ? viewportButtons : [],
			createElement: () => new FakePreviewElement(),
			createElementNS: () => new FakePreviewElement(),
		},
		window: {
			location: { href: "http://127.0.0.1:34900/preview" },
			setTimeout: (callback: () => void) => {
				timers.push(callback);
				return timers.length;
			},
		},
		URL,
		fetch: async () => {
			const response = responses[Math.min(fetchCount, responses.length - 1)];
			fetchCount += 1;
			return { ok: responseStatus < 400, status: responseStatus, json: async () => response };
		},
	});
	runInContext(rendererSource, context);
	runInContext(clientSource, context);
	await new Promise<void>((resolve) => setImmediate(resolve));
	return { elements, timers, viewportButtons, fetchCount: () => fetchCount };
}

function findByDataset(element: FakePreviewElement, key: string, value: string): FakePreviewElement | undefined {
	if (element.dataset[key] === value) return element;
	for (const child of element.children) {
		const found = findByDataset(child, key, value);
		if (found) return found;
	}
	return undefined;
}

function collectText(element: FakePreviewElement): string {
	return element.textContent + element.children.map(collectText).join(" ");
}

test("keeps the selected UI or selects a remaining UI after it disappears", async () => {
	const renderer = await loadRenderer();
	assert.ok(renderer, "browser renderer module should be available");
	const first = { name: "First" };
	const selected = { name: "Selected" };

	assert.equal(renderer.selectPreviewUi([first, selected], "Selected"), selected);
	assert.equal(renderer.selectPreviewUi([first], "Selected"), first);
	assert.equal(renderer.selectPreviewUi([], "Selected"), null);
});

test("classifies screen and world-space GUI nodes for flat preview", async () => {
	const renderer = await loadRenderer();
	assert.ok(renderer, "browser renderer module should be available");
	assert.equal(renderer.previewGuiKind("ScreenGui"), "screen");
	assert.equal(renderer.previewGuiKind("SurfaceGui"), "surface");
	assert.equal(renderer.previewGuiKind("BillboardGui"), "billboard");
	assert.equal(renderer.previewGuiKind("ViewportFrame"), "unsupported");
});

test("converts a Roblox UDim length to CSS percentage and pixel components", async () => {
	const renderer = await loadRenderer();
	assert.ok(renderer, "browser renderer module should be available");
	assert.equal(renderer.udimToCss({ scale: 0.5, offset: 12 }), "calc(50% + 12px)");
});

test("zoomCanvasAtPoint preserves the pointer position and clamps zoom", async () => {
	const renderer = await loadRenderer();
	assert.ok(renderer, "browser renderer module should be available");
	const current = { x: 20, y: 30, scale: 2 };
	const point = { x: 100, y: 80 };
	const zoomed = renderer.zoomCanvasAtPoint(current, point, 4);

	assert.equal(zoomed.x, -60);
	assert.equal(zoomed.y, -20);
	assert.equal(zoomed.scale, 4);
	const minimumZoom = renderer.zoomCanvasAtPoint(current, point, 0);
	assert.equal(minimumZoom.x, 96);
	assert.equal(minimumZoom.y, 77.5);
	assert.equal(minimumZoom.scale, 0.1);
	assert.equal(renderer.zoomCanvasAtPoint(current, point, 100).scale, 8);
});

test("fitCanvasToViewport centers the artboard with padding", async () => {
	const renderer = await loadRenderer();
	assert.ok(renderer, "browser renderer module should be available");
	const fitted = renderer.fitCanvasToViewport(
		{ width: 100, height: 100 },
		{ width: 300, height: 300 },
	);

	assert.equal(fitted.scale, 2.04);
	assert.equal(fitted.x, 48);
	assert.equal(fitted.y, 48);
});

test("gridStepForZoom reveals pixel subdivisions at 4x", async () => {
	const renderer = await loadRenderer();
	assert.ok(renderer, "browser renderer module should be available");
	assert.equal(renderer.gridStepForZoom(0.49), 32);
	assert.equal(renderer.gridStepForZoom(0.5), 8);
	assert.equal(renderer.gridStepForZoom(3.99), 8);
	assert.equal(renderer.gridStepForZoom(4), 1);
});

test("uses viewport dimensions for ScreenGui and represented sizes for world GUI roots", async () => {
	const renderer = await loadRenderer();
	assert.ok(renderer, "browser renderer module should be available");
	const viewport = { width: 390, height: 844 };
	const surfaceRoot: PreviewNode = {
		className: "SurfaceGui",
		classes: [],
		children: [],
		properties: {
			PixelsPerStud: 50,
			Size: {
				$type: "UDim2",
				x: { scale: 2, offset: 10 },
				y: { scale: 1, offset: 20 },
			},
		},
	};

	assert.deepEqual(renderer.artboardDimensions(
		{ className: "ScreenGui", classes: [], children: [], properties: {} },
		"screen",
		viewport,
	), viewport);
	const surfaceSize = renderer.artboardDimensions(surfaceRoot, "surface", viewport);
	assert.equal(surfaceSize.width, 110);
	assert.equal(surfaceSize.height, 70);
});

test("previewNodeKey distinguishes explicit IDs from structural paths", async () => {
	const renderer = await loadRenderer();
	assert.ok(renderer, "browser renderer module should be available");
	assert.equal(renderer.previewNodeKey({ id: "card" }, [2, 1]), "id:card");
	assert.equal(renderer.previewNodeKey({}, []), "path:root");
	assert.equal(renderer.previewNodeKey({}, [2, 1]), "path:2.1");
});

test("rendered nodes expose stable layer keys and the selected canvas node", async () => {
	const renderer = await loadRenderer();
	assert.ok(renderer, "browser renderer module should be available");
	const ui: PreviewUi = {
		name: "Shop",
		root: {
			className: "ScreenGui",
			classes: [],
			children: [{
				id: "card",
				className: "Frame",
				classes: [],
				children: [{
					className: "TextLabel",
					classes: [],
					children: [],
					properties: { Name: "Title", Text: "Shop title" },
				}],
				properties: {},
			}],
			properties: {},
		},
		styleRules: [],
	};
	const documentRef: FakePreviewDocument = {
		createElement: () => new FakePreviewElement(),
	};
	const rendered = renderer.renderPreviewUi(ui, { width: 390, height: 844 }, documentRef, "id:card");
	const findNode = (element: FakePreviewElement, key: string): FakePreviewElement | undefined =>
		element.dataset.previewNodeKey === key
			? element
			: element.children.map((child) => findNode(child, key)).find(Boolean);
	const card = findNode(rendered.element, "id:card");
	const text = findNode(rendered.element, "path:0.0");

	assert.ok(card);
	assert.match(card.className, /preview-node--selected/);
	assert.ok(text);
	assert.equal(text.dataset.className, "TextLabel");
});

test("retains UI trees and refreshes diagnostics for an unchanged preview", async () => {
	const renderer = await loadRenderer();
	assert.ok(renderer, "browser renderer module should be available");
	const previousUis = [{ name: "Shop" }];
	const current = {
		revision: 4,
		serverSessionId: "session-1",
		projectId: "project-1",
		projectName: "Shop",
		uis: previousUis,
		diagnostics: [],
	};
	const diagnostic = {
		file: "src/UI/shop.luml",
		line: 3,
		column: 5,
		message: "Invalid value.",
		suggestedFix: "Fix the value.",
	};

	const next = renderer.updatePreviewState(current, {
		previewProtocol: 2,
		revision: 4,
		changed: false,
		serverSessionId: "session-1",
		projectId: "project-1",
		projectName: "Shop",
		uis: [],
		diagnostics: [diagnostic],
	});

	assert.equal(next.uis, previousUis);
	assert.deepEqual(next.diagnostics, [diagnostic]);
	assert.equal(next.revision, 4);
});

test("replaces UI trees when the preview revision changes", async () => {
	const renderer = await loadRenderer();
	assert.ok(renderer, "browser renderer module should be available");
	const current = {
		revision: 1,
		serverSessionId: "session-1",
		projectId: "project-1",
		projectName: "Shop",
		uis: [{ name: "Old" }],
		diagnostics: [],
	};
	const nextUis = [{ name: "New" }];

	const next = renderer.updatePreviewState(current, {
		previewProtocol: 2,
		revision: 2,
		changed: true,
		serverSessionId: "session-1",
		projectId: "project-1",
		projectName: "Shop",
		uis: nextUis,
		diagnostics: [],
	});

	assert.equal(next.uis, nextUis);
	assert.equal(next.revision, 2);
});

test("loads the workspace without a success badge and applies viewport presets", async () => {
	const preview = await startPreviewClient([createPreviewResponse([])]);
	const status = preview.elements.get("#preview-status");
	assert.equal(preview.fetchCount(), 1);
	assert.equal(preview.elements.get("#project-name")?.textContent, "Example");
	assert.equal(status?.hidden, true);
	assert.equal(preview.elements.get("#preview-empty")?.hidden, false);

	assert.equal(preview.elements.get("#preview-size")?.textContent, "844 × 390");
	preview.viewportButtons[1].click();
	assert.equal(preview.elements.get("#preview-size")?.textContent, "1024 × 768");
	preview.viewportButtons[2].click();
	assert.equal(preview.elements.get("#preview-size")?.textContent, "1365 × 768");
});

test("fits and centers the artboard on load and viewport preset changes", async () => {
	const preview = await startPreviewClient([
		createPreviewResponse([createPreviewUi("Shop", "Hello")]),
	]);
	const world = preview.elements.get("#canvas-world")!;
	const initialScale = Number(String(world.style.transform).match(/scale\(([^)]+)\)/)?.[1]);
	assert.ok(Math.abs(initialScale - 704 / 844) < 0.001);

	preview.viewportButtons[2].click();
	const desktopScale = Number(String(world.style.transform).match(/scale\(([^)]+)\)/)?.[1]);
	assert.ok(Math.abs(desktopScale - 704 / 1365) < 0.001);
});

test("keeps layer and canvas selection synchronized with read-only inspector values", async () => {
	const preview = await startPreviewClient([
		createPreviewResponse([createPreviewUi("Shop", "Hello from Shop")]),
	]);
	const layerTree = preview.elements.get("#layer-tree")!;
	const canvasWorld = preview.elements.get("#canvas-world")!;
	const inspector = preview.elements.get("#preview-inspector")!;
	const cardLayer = findByDataset(layerTree, "previewNodeKey", "id:card");
	assert.ok(cardLayer);

	cardLayer.click();
	const cardCanvas = findByDataset(canvasWorld, "previewNodeKey", "id:card");
	assert.ok(cardCanvas);
	assert.match(cardCanvas.className, /preview-node--selected/);
	assert.match(collectText(inspector), /Card/);

	const titleCanvas = findByDataset(canvasWorld, "previewNodeKey", "id:title");
	assert.ok(titleCanvas);
	titleCanvas.click();
	const titleLayer = findByDataset(layerTree, "previewNodeKey", "id:title");
	assert.ok(titleLayer);
	assert.equal(titleLayer.attributes.get("aria-pressed"), "true");
	assert.match(collectText(inspector), /Hello from Shop/);
});

test("uses distinct stroke-only icons for pages, modules, and layer types", async () => {
	const preview = await startPreviewClient([
		createPreviewResponse([createPreviewUi("Shop", "Hello")]),
	]);
	const moduleIcon = findByDataset(preview.elements.get("#module-list")!, "iconType", "ScreenGui");
	const frameIcon = findByDataset(preview.elements.get("#layer-tree")!, "iconType", "Frame");
	const textIcon = findByDataset(preview.elements.get("#layer-tree")!, "iconType", "TextLabel");

	assert.ok(moduleIcon);
	assert.ok(frameIcon);
	assert.ok(textIcon);
	assert.equal(frameIcon.attributes.get("fill"), "none");
	assert.equal(frameIcon.attributes.get("stroke"), "currentColor");
	assert.notEqual(frameIcon.children[0].attributes.get("d"), textIcon.children[0].attributes.get("d"));
});

test("pans with right mouse and zooms at the wheel pointer without default actions", async () => {
	const preview = await startPreviewClient([
		createPreviewResponse([createPreviewUi("Shop", "Hello")]),
	]);
	const canvas = preview.elements.get("#canvas-viewport")!;
	const world = preview.elements.get("#canvas-world")!;
	const initialTransform = world.style.transform;

	const pointerDown = canvas.dispatchEvent("pointerdown", {
		button: 2,
		pointerId: 7,
		clientX: 100,
		clientY: 120,
	});
	canvas.dispatchEvent("pointermove", {
		pointerId: 7,
		clientX: 125,
		clientY: 150,
	});
	canvas.dispatchEvent("pointerup", { pointerId: 7 });
	assert.equal(pointerDown.defaultPrevented, true);
	assert.notEqual(world.style.transform, initialTransform);
	assert.equal(canvas.dispatchEvent("contextmenu").defaultPrevented, true);

	const transformBeforeZoom = String(world.style.transform).match(
		/translate\(([-\d.]+)px, ([-\d.]+)px\) scale\(([-\d.]+)\)/,
	)!;
	const beforeZoom = {
		x: Number(transformBeforeZoom[1]),
		y: Number(transformBeforeZoom[2]),
		scale: Number(transformBeforeZoom[3]),
	};
	const initialZoom = preview.elements.get("#zoom-readout")?.textContent;
	const wheel = canvas.dispatchEvent("wheel", {
		clientX: 400,
		clientY: 300,
		deltaY: -120,
	});
	assert.equal(wheel.defaultPrevented, true);
	assert.notEqual(preview.elements.get("#zoom-readout")?.textContent, initialZoom);
	const transformAfterZoom = String(world.style.transform).match(
		/translate\(([-\d.]+)px, ([-\d.]+)px\) scale\(([-\d.]+)\)/,
	)!;
	const afterZoom = {
		x: Number(transformAfterZoom[1]),
		y: Number(transformAfterZoom[2]),
		scale: Number(transformAfterZoom[3]),
	};
	assert.ok(Math.abs((400 - beforeZoom.x) / beforeZoom.scale - (400 - afterZoom.x) / afterZoom.scale) < 0.001);
	assert.ok(Math.abs((300 - beforeZoom.y) / beforeZoom.scale - (300 - afterZoom.y) / afterZoom.scale) < 0.001);
	assert.notEqual(canvas.style["--grid-minor"], undefined);
});

test("pans with Alt+left-drag while an unmodified left drag does not pan", async () => {
	const preview = await startPreviewClient([
		createPreviewResponse([createPreviewUi("Shop", "Hello")]),
	]);
	const canvas = preview.elements.get("#canvas-viewport")!;
	const world = preview.elements.get("#canvas-world")!;
	const initial = String(world.style.transform).match(
		/translate\(([-\d.]+)px, ([-\d.]+)px\) scale\(([-\d.]+)\)/,
	)!;

	const altDown = canvas.dispatchEvent("pointerdown", {
		button: 0,
		altKey: true,
		pointerId: 8,
		clientX: 100,
		clientY: 120,
	});
	canvas.dispatchEvent("pointermove", { pointerId: 8, clientX: 130, clientY: 145 });
	canvas.dispatchEvent("pointerup", { pointerId: 8 });
	assert.equal(altDown.defaultPrevented, true);

	const afterAltPan = String(world.style.transform).match(
		/translate\(([-\d.]+)px, ([-\d.]+)px\) scale\(([-\d.]+)\)/,
	)!;
	assert.equal(Number(afterAltPan[1]) - Number(initial[1]), 30);
	assert.equal(Number(afterAltPan[2]) - Number(initial[2]), 25);

	const beforePlainDrag = world.style.transform;
	const plainDown = canvas.dispatchEvent("pointerdown", {
		button: 0,
		altKey: false,
		pointerId: 9,
		clientX: 100,
		clientY: 120,
	});
	canvas.dispatchEvent("pointermove", { pointerId: 9, clientX: 150, clientY: 170 });
	canvas.dispatchEvent("pointerup", { pointerId: 9 });
	assert.equal(plainDown.defaultPrevented, false);
	assert.equal(world.style.transform, beforePlainDrag);
});

test("falls back when the selected module disappears on a later poll", async () => {
	const firstUi = createPreviewUi("First", "First UI");
	const secondUi = createPreviewUi("Second", "Second UI");
	const preview = await startPreviewClient([
		createPreviewResponse([firstUi, secondUi]),
		createPreviewResponse([firstUi], 2),
	]);
	const moduleList = preview.elements.get("#module-list")!;
	const secondButton = findByDataset(moduleList, "uiName", "Second");
	assert.ok(secondButton);
	secondButton.click();
	assert.equal(findByDataset(moduleList, "uiName", "Second")?.attributes.get("aria-pressed"), "true");

	const nextPoll = preview.timers.shift();
	assert.ok(nextPoll);
	nextPoll();
	await new Promise<void>((resolve) => setImmediate(resolve));

	assert.equal(preview.fetchCount(), 2);
	assert.equal(findByDataset(moduleList, "uiName", "Second"), undefined);
	assert.equal(findByDataset(moduleList, "uiName", "First")?.attributes.get("aria-pressed"), "true");
});

test("retains the last good UI and displays compile diagnostics", async () => {
	const ui = createPreviewUi("Shop", "Last good tree");
	const diagnostic = {
		file: "src/UI/shop.luml",
		line: 3,
		column: 5,
		message: "Invalid value.",
		suggestedFix: "Fix the value.",
	};
	const preview = await startPreviewClient([
		createPreviewResponse([ui]),
		createPreviewResponse([], 1, "Example", [diagnostic], false),
	]);

	const nextPoll = preview.timers.shift();
	assert.ok(nextPoll);
	nextPoll();
	await new Promise<void>((resolve) => setImmediate(resolve));

	assert.equal(preview.elements.get("#preview-diagnostics")?.hidden, false);
	assert.match(collectText(preview.elements.get("#diagnostic-list")!), /Fix the value/);
	assert.ok(findByDataset(preview.elements.get("#layer-tree")!, "previewNodeKey", "id:card"));
});

test("shows request failures instead of a connected success indicator", async () => {
	const preview = await startPreviewClient([createPreviewResponse([])], 503);

	assert.equal(preview.elements.get("#preview-status")?.hidden, false);
	assert.match(preview.elements.get("#status-message")?.textContent ?? "", /HTTP 503/);
});
