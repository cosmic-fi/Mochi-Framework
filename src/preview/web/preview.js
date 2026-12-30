const previewRenderer = globalThis.MochiPreviewRenderer;

const VIEWPORTS = {
	Phone: { width: 844, height: 390 },
	Tablet: { width: 1024, height: 768 },
	Desktop: { width: 1365, height: 768 },
};

const ICON_PATHS = {
	ScreenGui: "M2 3.5h12v9H2z M5 2h6",
	SurfaceGui: "M3 2.5h10v9H3z M1.5 14h13 M6 11.5v2.5",
	BillboardGui: "M3 2h10v9H3z M8 11v3 M6 14h4",
	Frame: "M2.5 2.5h11v11h-11z",
	ScrollingFrame: "M2.5 2.5h9v11h-9z M12.5 4v8 M11.5 5l1 1 1-1 M11.5 10l1-1 1 1",
	TextLabel: "M2.5 4h11 M8 4v9 M5.5 13h5",
	TextButton: "M2.5 3h11v9h-11z M5 7.5h6",
	TextBox: "M2.5 3h11v9h-11z M5 7.5h3 M10.5 6v3",
	ImageLabel: "M2.5 3h11v10h-11z M3.5 10l3-3 2.2 2.2 2-2 2.8 3.3",
	ImageButton: "M2.5 3h9v8h-9z M8.5 9.5l2.7 4 1-2 2 .2-2.8-4",
	unsupported: "M3 3h10v10H3z M5.5 5.5h5 M5.5 8h5 M5.5 10.5h3",
};

const projectName = document.querySelector("#project-name");
const status = document.querySelector("#preview-status");
const statusMessage = document.querySelector("#status-message");
const moduleList = document.querySelector("#module-list");
const moduleCount = document.querySelector("#module-count");
const layerTree = document.querySelector("#layer-tree");
const viewportSize = document.querySelector("#preview-size");
const zoomReadout = document.querySelector("#zoom-readout");
const fitButton = document.querySelector("#fit-canvas");
const canvasViewport = document.querySelector("#canvas-viewport");
const canvasWorld = document.querySelector("#canvas-world");
const emptyState = document.querySelector("#preview-empty");
const inspector = document.querySelector("#preview-inspector");
const diagnosticsPanel = document.querySelector("#preview-diagnostics");
const diagnosticList = document.querySelector("#diagnostic-list");
let currentRendered;
const warningsPanel = document.querySelector("#preview-warnings");
const warningList = document.querySelector("#warning-list");

let state = {
	revision: 0,
	serverSessionId: "",
	projectId: null,
	projectName: null,
	uis: [],
	diagnostics: [],
};
let selectedUiName = null;
let selectedNodeKey = null;
let selectedViewport = "Phone";
let canvasTransform = { x: 0, y: 0, scale: 1 };
let activePan = null;
let requestInFlight = false;

moduleList.addEventListener("click", (event) => {
	const button = event.target.closest("[data-ui-name]");
	if (!button) return;
	selectedUiName = button.dataset.uiName;
	selectedNodeKey = null;
	renderSelectedUi(true);
});

layerTree.addEventListener("click", (event) => {
	const button = event.target.closest("[data-preview-node-key]");
	if (!button) return;
	selectedNodeKey = button.dataset.previewNodeKey;
	renderSelectedUi();
});

canvasViewport.addEventListener("click", (event) => {
	if (activePan) return;
	const node = event.target.closest("[data-preview-node-key]");
	if (!node) return;
	selectedNodeKey = node.dataset.previewNodeKey;
	renderSelectedUi();
});

for (const button of document.querySelectorAll("[data-viewport]")) {
	button.addEventListener("click", () => {
		const nextViewport = button.dataset.viewport;
		if (!VIEWPORTS[nextViewport]) return;
		selectedViewport = nextViewport;
		for (const item of document.querySelectorAll("[data-viewport]")) {
			item.setAttribute("aria-pressed", String(item === button));
		}
		updateViewportLabel();
		renderSelectedUi(true);
	});
}

fitButton.addEventListener("click", fitCanvas);

canvasViewport.addEventListener("contextmenu", (event) => {
	event.preventDefault();
});

canvasViewport.addEventListener("pointerdown", (event) => {
	if (event.button !== 2 && !(event.button === 0 && event.altKey)) return;
	event.preventDefault();
	activePan = {
		pointerId: event.pointerId,
		startX: event.clientX,
		startY: event.clientY,
		originX: canvasTransform.x,
		originY: canvasTransform.y,
	};
	canvasViewport.style.cursor = "grabbing";
	canvasViewport.setPointerCapture(event.pointerId);
});

canvasViewport.addEventListener("pointermove", (event) => {
	if (!activePan || event.pointerId !== activePan.pointerId) return;
	applyCanvasTransform({
		...canvasTransform,
		x: activePan.originX + event.clientX - activePan.startX,
		y: activePan.originY + event.clientY - activePan.startY,
	});
});

function finishPan(event) {
	if (activePan && event.pointerId === activePan.pointerId) {
		activePan = null;
		canvasViewport.style.cursor = "";
	}
}

canvasViewport.addEventListener("pointerup", finishPan);
canvasViewport.addEventListener("pointercancel", finishPan);

canvasViewport.addEventListener("wheel", (event) => {
	event.preventDefault();
	const bounds = canvasViewport.getBoundingClientRect();
	const point = {
		x: event.clientX - bounds.left,
		y: event.clientY - bounds.top,
	};
	const multiplier = Math.exp(-event.deltaY * 0.001);
	applyCanvasTransform(previewRenderer.zoomCanvasAtPoint(
		canvasTransform,
		point,
		canvasTransform.scale * multiplier,
	));
}, { passive: false });

function updateViewportLabel() {
	const viewport = VIEWPORTS[selectedViewport];
	viewportSize.textContent = `${viewport.width} × ${viewport.height}`;
}

function createTypeIcon(type, className) {
	const namespace = "http://www.w3.org/2000/svg";
	const icon = document.createElementNS(namespace, "svg");
	icon.setAttribute("class", className);
	icon.setAttribute("viewBox", "0 0 16 16");
	icon.setAttribute("fill", "none");
	icon.setAttribute("stroke", "currentColor");
	icon.setAttribute("stroke-width", "1.25");
	icon.setAttribute("stroke-linecap", "round");
	icon.setAttribute("stroke-linejoin", "round");
	icon.setAttribute("aria-hidden", "true");
	icon.dataset.iconType = type;

	const path = document.createElementNS(namespace, "path");
	path.setAttribute("d", ICON_PATHS[type] ?? ICON_PATHS.unsupported);
	icon.append(path);
	return icon;
}

function updateModuleList() {
	moduleList.replaceChildren();
	moduleCount.textContent = String(state.uis.length);
	if (state.uis.length === 0) {
		const empty = document.createElement("p");
		empty.className = "module-empty";
		empty.textContent = "No compiled UI modules.";
		moduleList.append(empty);
	}
	for (const ui of state.uis) {
		const button = document.createElement("button");
		button.type = "button";
		button.className = "module-item";
		button.dataset.uiName = ui.name;
		button.setAttribute("aria-pressed", String(ui.name === selectedUiName));
		button.title = ui.sourceFile ?? ui.name;

		button.append(createTypeIcon(ui.root.className, "module-item__icon"));

		const label = document.createElement("span");
		label.className = "module-item__label";
		label.textContent = ui.name;
		button.append(label);
		moduleList.append(button);
	}
}

function updateLayerTree(ui) {
	layerTree.replaceChildren();
	if (!ui) {
		const empty = document.createElement("p");
		empty.className = "layer-empty";
		empty.textContent = "Choose a UI module to view its layers.";
		layerTree.append(empty);
		return;
	}
	appendLayer(ui.root, [], 0);
}

function appendLayer(node, path, depth) {
	const key = previewRenderer.previewNodeKey(node, path);
	const button = document.createElement("button");
	button.type = "button";
	button.className = "layer-item";
	button.dataset.previewNodeKey = key;
	button.style.paddingLeft = `${6 + depth * 12}px`;
	button.setAttribute("aria-pressed", String(key === selectedNodeKey));

	button.append(createTypeIcon(node.className, "layer-item__icon"));

	const label = document.createElement("span");
	label.className = "layer-item__label";
	label.textContent = node.properties.Name ?? node.id ?? node.className;
	button.append(label);
	layerTree.append(button);

	for (const [index, child] of node.children.entries()) {
		if (["UICorner", "UIStroke", "UIGradient"].includes(child.className)) continue;
		appendLayer(child, [...path, index], depth + 1);
	}
}

function findPreviewNode(node, targetKey, path = []) {
	if (previewRenderer.previewNodeKey(node, path) === targetKey) return node;
	for (const [index, child] of node.children.entries()) {
		const found = findPreviewNode(child, targetKey, [...path, index]);
		if (found) return found;
	}
	return null;
}

function formatProperty(value) {
	if (typeof value === "string") return value;
	if (value === null || typeof value !== "object") return String(value);
	return JSON.stringify(value);
}

function appendProperty(properties, name, value) {
	const label = document.createElement("dt");
	label.textContent = name;
	const detail = document.createElement("dd");
	detail.textContent = formatProperty(value);
	properties.append(label, detail);
}

function renderInspector(ui, node) {
	inspector.replaceChildren();
	if (!ui || !node) {
		const empty = document.createElement("p");
		empty.className = "inspector-empty";
		empty.textContent = "Select a layer to inspect its properties.";
		inspector.append(empty);
		return;
	}

	const title = document.createElement("h3");
	title.className = "inspector-node-title";
	title.textContent = node.properties.Name ?? node.id ?? node.className;
	inspector.append(title);

	const className = document.createElement("p");
	className.className = "inspector-node-class";
	className.textContent = node.className;
	inspector.append(className);

	const properties = document.createElement("dl");
	properties.className = "inspector-properties";
	if (node.id) appendProperty(properties, "id", node.id);
	for (const [name, value] of Object.entries(node.properties)) {
		appendProperty(properties, name, value);
	}
	inspector.append(properties);
}

function renderSelectedUi(shouldFit = false) {
	const ui = previewRenderer.selectPreviewUi(state.uis, selectedUiName);
	if (!ui) {
		selectedUiName = null;
		selectedNodeKey = null;
		updateModuleList();
		updateLayerTree(null);
		canvasWorld.replaceChildren();
		emptyState.hidden = false;
		emptyState.textContent = state.diagnostics.length > 0
			? "No compiled UI is available yet."
			: "No compiled UI modules are available.";
		renderInspector(null, null);
		renderWarnings([]);
		return;
	}

	selectedUiName = ui.name;
	const rootKey = previewRenderer.previewNodeKey(ui.root, []);
	if (!selectedNodeKey || !findPreviewNode(ui.root, selectedNodeKey)) {
		selectedNodeKey = rootKey;
	}
	const viewport = VIEWPORTS[selectedViewport];
	const rendered = previewRenderer.renderPreviewUi(
		ui,
		viewport,
		document,
		selectedNodeKey,
	);
	canvasWorld.replaceChildren(rendered.element);
	currentRendered = rendered.element;
	const clipped = previewRenderer.fitPreviewText(rendered.element);
	if (clipped > 0) rendered.warnings.push(`${clipped} text element(s) do not fit their box. Roblox hides the extra lines.`);
	emptyState.hidden = true;
	updateModuleList();
	updateLayerTree(ui);
	renderInspector(ui, findPreviewNode(ui.root, selectedNodeKey));
	renderWarnings(rendered.warnings);
	if (shouldFit) fitCanvas();
}

// Web fonts load late and change text widths, so measure again when they arrive.
document.fonts?.addEventListener("loadingdone", () => {
	if (currentRendered) previewRenderer.fitPreviewText(currentRendered);
});

function fitCanvas() {
	const ui = previewRenderer.selectPreviewUi(state.uis, selectedUiName);
	if (!ui) return;
	const kind = previewRenderer.previewGuiKind(ui.root.className);
	const artboard = previewRenderer.artboardDimensions(
		ui.root,
		kind,
		VIEWPORTS[selectedViewport],
	);
	applyCanvasTransform(previewRenderer.fitCanvasToViewport(artboard, {
		width: canvasViewport.clientWidth,
		height: canvasViewport.clientHeight,
	}));
}

function applyCanvasTransform(transform) {
	canvasTransform = transform;
	canvasWorld.style.transform = `translate(${transform.x}px, ${transform.y}px) scale(${transform.scale})`;
	zoomReadout.textContent = `${Math.round(transform.scale * 100)}%`;
	const minor = previewRenderer.gridStepForZoom(transform.scale) * transform.scale;
	canvasViewport.style.setProperty("--grid-minor", `${minor}px`);
	canvasViewport.style.setProperty("--grid-major", `${minor * 8}px`);
	canvasViewport.style.setProperty("--canvas-x", `${transform.x}px`);
	canvasViewport.style.setProperty("--canvas-y", `${transform.y}px`);
}

function renderDiagnostics() {
	diagnosticList.replaceChildren();
	for (const diagnostic of state.diagnostics) {
		const item = document.createElement("li");
		item.textContent = `${diagnostic.file}:${diagnostic.line}:${diagnostic.column} ${diagnostic.message} Suggested fix: ${diagnostic.suggestedFix}`;
		diagnosticList.append(item);
	}
	diagnosticsPanel.hidden = state.diagnostics.length === 0;
}

function renderWarnings(warnings) {
	warningList.replaceChildren();
	for (const warning of warnings) {
		const item = document.createElement("li");
		item.textContent = warning;
		warningList.append(item);
	}
	warningsPanel.hidden = warnings.length === 0;
}

function setStatus(message) {
	status.hidden = message.length === 0;
	statusMessage.textContent = message;
}

async function pollPreview() {
	if (requestInFlight) return;
	requestInFlight = true;
	try {
		const url = new URL("/v2/preview", window.location.href);
		url.searchParams.set("revision", String(state.revision));
		url.searchParams.set("serverSessionId", state.serverSessionId);
		const response = await fetch(url, { cache: "no-store" });
		if (!response.ok) throw new Error(`Preview server returned HTTP ${response.status}.`);
		const payload = await response.json();
		const changed = payload.changed;
		state = previewRenderer.updatePreviewState(state, payload);
		projectName.textContent = state.projectName ?? "Mochi project";
		if (changed) {
			const previousUiName = selectedUiName;
			selectedUiName = previewRenderer.selectPreviewUi(state.uis, previousUiName)?.name ?? null;
			selectedNodeKey = selectedUiName === previousUiName ? selectedNodeKey : null;
			renderSelectedUi(true);
		}
		renderDiagnostics();
		setStatus("");
	} catch (error) {
		const message = error instanceof Error ? error.message : String(error);
		setStatus(`Preview request failed: ${message}. Retrying...`);
	} finally {
		requestInFlight = false;
		window.setTimeout(pollPreview, 1000);
	}
}

updateViewportLabel();
updateModuleList();
updateLayerTree(null);
renderInspector(null, null);
void pollPreview();
