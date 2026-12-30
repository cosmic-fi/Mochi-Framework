const PREVIEW_GUI_TYPES = new Map([
	["ScreenGui", "screen"],
	["SurfaceGui", "surface"],
	["BillboardGui", "billboard"],
]);

const ELEMENT_TAGS = new Map([
	["Frame", "div"],
	["ScrollingFrame", "div"],
	["TextLabel", "div"],
	["TextButton", "button"],
	["TextBox", "textarea"],
]);

const SUPPORTED_PROPERTIES = new Set([
	"Name", "Size", "Position", "AnchorPoint", "BackgroundColor3",
	"BackgroundTransparency", "BorderColor3", "BorderSizePixel", "ClipsDescendants",
	"Rotation", "ZIndex", "Visible", "Enabled", "PixelsPerStud", "Text",
	"TextColor3", "TextTransparency", "TextSize", "Font", "TextWrapped",
	"TextXAlignment", "PlaceholderText", "PlaceholderColor3", "TextEditable",
	"MultiLine", "Image", "ImageColor3", "ImageTransparency", "CornerRadius",
	"Thickness", "Color", "Transparency", "BackgroundGradient", "TextScaled", "BackgroundImage", "BackgroundImageFit", "ScaleType",
]);

// Same virtual design resolution as runtime/MochiRuntime.luau.
const DESIGN = { width: 960, height: 500 };

// The preview cannot know the size of a part face, so these are stand-ins.
const WORLD_SIZES = {
	surface: { width: 800, height: 500 },
	billboard: { width: 320, height: 220 },
};

function screenScale(viewport) {
	return Math.min(viewport.width / DESIGN.width, viewport.height / DESIGN.height, 2.5);
}

// The preview server looks the asset up on Roblox and redirects to the picture.
function assetImageUrl(asset) {
	const id = /^rbxassetid:\/\/([1-9]\d*)$/.exec(String(asset ?? ""))?.[1];
	return id ? `/v2/preview-image?id=${id}` : undefined;
}

function placeholderImage(documentRef) {
	const image = documentRef.createElement("span");
	image.className = "preview-image-placeholder";
	image.textContent = "Image asset";
	return image;
}

// Roblox TextSize is the height of a line; a CSS font-size of the same number draws larger.
const FONT_PER_TEXT_SIZE = 0.85;
const MAX_SCALED_TEXT_SIZE = 100;

function setTextSize(span, size) {
	span.style.fontSize = `${size * FONT_PER_TEXT_SIZE}px`;
	span.style.lineHeight = `${size}px`;
}

/** Sizes and clips text the way Roblox does. Needs real layout, so call it after insertion. */
function fitPreviewText(rootElement, documentRef = document) {
	let clipped = 0;
	for (const element of rootElement.querySelectorAll?.("[data-text-fit]") ?? []) {
		let span = element.querySelector(":scope > .preview-text");
		if (!span) {
			const textNode = [...element.childNodes].find((child) => child.nodeType === 3);
			if (!textNode) continue;
			span = documentRef.createElement("span");
			span.className = "preview-text";
			span.textContent = textNode.textContent;
			element.replaceChild(span, textNode);
		}
		const width = element.clientWidth;
		const height = element.clientHeight;
		if (!width || !height) continue;
		const fit = element.dataset.textFit;
		span.style.maxHeight = "";
		span.style.overflow = "visible";
		span.style.whiteSpace = fit === "single" ? "pre" : "pre-wrap";
		span.style.width = fit === "single" ? "auto" : "100%";
		if (fit === "scaled") {
			let low = 1;
			let high = Math.min(MAX_SCALED_TEXT_SIZE, height);
			while (low < high) {
				const size = Math.ceil((low + high) / 2);
				setTextSize(span, size);
				if (span.scrollHeight <= height && span.scrollWidth <= width) low = size;
				else high = size - 1;
			}
			setTextSize(span, low);
			continue;
		}
		const size = Number(element.dataset.textSize);
		setTextSize(span, size);
		// Roblox does not draw wrapped lines that do not fit.
		if (fit === "wrapped" && span.scrollHeight > height + 1) {
			span.style.maxHeight = `${Math.max(1, Math.floor(height / size)) * size}px`;
			span.style.overflow = "hidden";
			clipped += 1;
		}
	}
	return clipped;
}

function selectPreviewUi(uis, selectedName) {
	return uis.find((ui) => ui.name === selectedName) ?? uis[0] ?? null;
}

function previewGuiKind(className) {
	return PREVIEW_GUI_TYPES.get(className) ?? "unsupported";
}

function udimToCss(value) {
	if (!value || !Number.isFinite(value.scale) || !Number.isFinite(value.offset)) {
		throw new Error("UDim values must contain finite scale and offset numbers.");
	}
	const percent = `${value.scale * 100}%`;
	if (value.offset === 0) return percent;
	const offset = value.offset > 0
		? ` + ${value.offset}px`
		: ` - ${Math.abs(value.offset)}px`;
	return `calc(${percent}${offset})`;
}

function clampCanvasScale(scale) {
	return Math.max(0.1, Math.min(8, scale));
}

function zoomCanvasAtPoint(current, point, requestedScale) {
	const scale = clampCanvasScale(requestedScale);
	const canvasX = (point.x - current.x) / current.scale;
	const canvasY = (point.y - current.y) / current.scale;
	return {
		x: point.x - canvasX * scale,
		y: point.y - canvasY * scale,
		scale,
	};
}

function fitCanvasToViewport(artboard, canvas) {
	const availableWidth = Math.max(1, canvas.width - 96);
	const availableHeight = Math.max(1, canvas.height - 96);
	const scale = clampCanvasScale(Math.min(
		availableWidth / artboard.width,
		availableHeight / artboard.height,
	));
	return {
		x: (canvas.width - artboard.width * scale) / 2,
		y: (canvas.height - artboard.height * scale) / 2,
		scale,
	};
}

function gridStepForZoom(scale) {
	if (scale < 0.5) return 32;
	if (scale < 4) return 8;
	return 1;
}

function previewNodeKey(node, path) {
	if (typeof node.id === "string" && node.id.length > 0) return `id:${node.id}`;
	return path.length === 0 ? "path:root" : `path:${path.join(".")}`;
}

function updatePreviewState(current, response) {
	if (response?.previewProtocol !== 2
		|| !Number.isSafeInteger(response.revision)
		|| response.revision < 0
		|| typeof response.changed !== "boolean"
		|| !Array.isArray(response.uis)
		|| !Array.isArray(response.diagnostics)) {
		throw new Error("The live preview returned an invalid protocol-v2 response.");
	}
	return {
		revision: response.revision,
		serverSessionId: response.serverSessionId ?? current.serverSessionId,
		projectId: response.projectId,
		projectName: response.projectName,
		uis: response.changed ? response.uis : current.uis,
		diagnostics: response.diagnostics,
	};
}

function renderPreviewUi(ui, viewport, documentRef = document, selectedNodeKey = null) {
	const kind = previewGuiKind(ui.root.className);
	const warnings = new Set();
	const artboard = documentRef.createElement("section");
	artboard.className = `preview-artboard preview-artboard--${kind}`;

	const title = documentRef.createElement("h2");
	title.className = "preview-artboard__title";
	title.textContent = `${ui.root.className} - ${ui.name}`;
	artboard.append(title);

	const frame = documentRef.createElement("div");
	frame.className = "preview-frame";
	const dimensions = artboardDimensions(ui.root, kind, viewport);
	frame.style.width = `${dimensions.width}px`;
	frame.style.height = `${dimensions.height}px`;
	frame.dataset.rootClass = ui.root.className;
	artboard.append(frame);

	if (kind === "unsupported") {
		warnings.add(`Root class ${ui.root.className} is shown as a flat 2D approximation.`);
	}
	if (ui.root.properties.Enabled === false) {
		const disabled = documentRef.createElement("span");
		disabled.className = "preview-artboard__badge";
		disabled.textContent = "Disabled root shown for inspection";
		artboard.append(disabled);
	}

	const rootElement = documentRef.createElement("div");
	rootElement.className = "preview-node preview-node--root";
	rootElement.dataset.className = ui.root.className;
	markPreviewNode(rootElement, ui.root, [], selectedNodeKey);
	applyNodeProperties(rootElement, ui.root, warnings, false);
	const holdsOnlyWorldGui = soleWorldGui(ui.root) !== undefined;
	if (kind === "screen" && !holdsOnlyWorldGui) {
		// Lay out at the design resolution, then scale, like the runtime does.
		const factor = screenScale(dimensions);
		rootElement.style.width = `${dimensions.width / factor}px`;
		rootElement.style.height = `${dimensions.height / factor}px`;
		rootElement.style.transform = `scale(${factor})`;
		rootElement.style.transformOrigin = "0 0";
	}
	renderChildren(rootElement, ui.root, warnings, documentRef, [], selectedNodeKey);
	frame.append(rootElement);

	for (const rule of ui.styleRules) {
		if (/:hover|:active/.test(rule.selector)) {
			warnings.add(`Style selector "${rule.selector}" may differ from Roblox StyleSheets.`);
		}
	}
	return { element: artboard, warnings: [...warnings] };
}

function markPreviewNode(element, node, path, selectedNodeKey) {
	const key = previewNodeKey(node, path);
	element.dataset.previewNodeKey = key;
	if (key === selectedNodeKey) element.className += " preview-node--selected";
}

function soleWorldGui(root) {
	if (root.children.length !== 1) return undefined;
	const kind = previewGuiKind(root.children[0].className);
	return kind === "surface" || kind === "billboard" ? kind : undefined;
}

function artboardDimensions(root, kind, viewport) {
	if (kind === "screen") {
		const world = soleWorldGui(root);
		return world ? WORLD_SIZES[world] : viewport;
	}
	const size = root.properties.Size;
	if (!size || size.$type !== "UDim2") return viewport;
	const scaleFactor = Number(root.properties.PixelsPerStud) > 0
		? Number(root.properties.PixelsPerStud)
		: 100;
	const dimension = (axis, fallback) => {
		const value = size[axis];
		if (!value || !Number.isFinite(value.scale) || !Number.isFinite(value.offset)) return fallback;
		const pixels = Math.round(value.scale * scaleFactor + value.offset);
		return pixels > 0 ? pixels : fallback;
	};
	return {
		width: dimension("x", viewport.width),
		height: dimension("y", viewport.height),
	};
}

function renderChildren(element, node, warnings, documentRef, path, selectedNodeKey) {
	for (const [index, child] of node.children.entries()) {
		if (child.className === "UICorner") {
			const radius = child.properties.CornerRadius;
			if (radius?.$type === "UDim") element.style.borderRadius = udimToCss(radius);
			else warnings.add("UICorner radius is not supported by the browser preview.");
		} else if (child.className === "UIStroke") {
			const thickness = Number(child.properties.Thickness ?? 1);
			const color = cssColor(child.properties.Color);
			// UIStroke is drawn outside the element and takes no layout space.
			element.style.boxShadow = `0 0 0 ${Math.max(0, thickness)}px ${color ?? "#ffffff"}`;
		} else if (child.className === "UIGradient") {
			warnings.add("UIGradient is not rendered by the browser preview.");
		} else {
			element.append(renderPreviewNode(
				child,
				Boolean(node.layout?.direction),
				warnings,
				documentRef,
				[...path, index],
				selectedNodeKey,
			));
		}
	}
}

function renderPreviewNode(node, parentIsFlex, warnings, documentRef, path, selectedNodeKey) {
	const guiKind = previewGuiKind(node.className);
	if (guiKind === "surface" || guiKind === "billboard") {
		const panel = documentRef.createElement("div");
		panel.className = `preview-world-gui preview-world-gui--${guiKind}`;
		panel.dataset.className = node.className;
		markPreviewNode(panel, node, path, selectedNodeKey);
		applyNodeProperties(panel, { ...node, layout: undefined }, warnings, parentIsFlex);
		if (node.properties.Size?.$type !== "UDim2") {
			panel.style.width = `${WORLD_SIZES[guiKind].width}px`;
			panel.style.height = `${WORLD_SIZES[guiKind].height}px`;
		}

		const title = documentRef.createElement("div");
		title.className = "preview-world-gui__title";
		title.textContent = `${node.className} - flat preview`;
		panel.append(title);

		const content = documentRef.createElement("div");
		content.className = "preview-world-gui__content";
		content.style.position = "relative";
		content.style.width = "100%";
		content.style.height = "100%";
		applyLayout(content, node);
		panel.append(content);
		warnings.add(`${node.className} is shown as a flat panel without world placement.`);
		renderChildren(content, node, warnings, documentRef, path, selectedNodeKey);
		return panel;
	}

	const tagName = node.className === "TextBox"
		? (node.properties.MultiLine === true ? "textarea" : "input")
		: ELEMENT_TAGS.get(node.className);
	if (!tagName && !["ImageLabel", "ImageButton"].includes(node.className)) {
		warnings.add(`Unsupported UI class ${node.className} is shown as a placeholder.`);
		const placeholder = documentRef.createElement("div");
		placeholder.className = "preview-unsupported";
		placeholder.textContent = `Unsupported UI class: ${node.className}`;
		placeholder.dataset.className = node.className;
		markPreviewNode(placeholder, node, path, selectedNodeKey);
		return placeholder;
	}

	const isImage = node.className === "ImageLabel" || node.className === "ImageButton";
	const isButton = node.className === "ImageButton";
	const element = documentRef.createElement(isImage ? (isButton ? "button" : "div") : tagName);
	element.className = `preview-node preview-node--${node.className.toLowerCase()}`;
	element.dataset.className = node.className;
	if (node.id) element.dataset.id = node.id;
	if (node.classes.length > 0) element.dataset.classes = node.classes.join(" ");
	markPreviewNode(element, node, path, selectedNodeKey);
	applyNodeProperties(element, node, warnings, parentIsFlex);

	if (isImage) {
		const url = assetImageUrl(node.properties.Image);
		if (url) {
			const image = documentRef.createElement("img");
			image.className = "preview-image";
			image.alt = "";
			const scaleType = node.properties.ScaleType?.name;
			image.style.objectFit = scaleType === "Fit" ? "contain" : scaleType === "Crop" ? "cover" : "fill";
			// Private and moderated assets have no public picture.
			image.onerror = () => image.replaceWith(placeholderImage(documentRef));
			image.src = url;
			element.append(image);
		} else {
			element.append(placeholderImage(documentRef));
			warnings.add("Only rbxassetid:// images can be shown in the browser preview.");
		}
	}
	if (node.properties.Text !== undefined && !isImage) {
		const text = String(node.properties.Text);
		if ("value" in element && node.className === "TextBox") element.value = text;
		else element.textContent = text;
	}
	renderChildren(element, node, warnings, documentRef, path, selectedNodeKey);
	return element;
}

function applyNodeProperties(element, node, warnings, parentIsFlexContainer) {
	const parentIsFlex = parentIsFlexContainer && node.absolute !== true;
	const properties = node.properties;
	for (const property of Object.keys(properties)) {
		if (!SUPPORTED_PROPERTIES.has(property)) {
			warnings.add(`Property ${property} on ${node.className} is not rendered by the browser preview.`);
		}
	}
	element.style.position = parentIsFlex ? "relative" : "absolute";
	element.style.boxSizing = "border-box";
	// Hidden windows are still shown so they can be designed. Hidden single elements stay hidden.
	element.style.visibility = "";
	if (properties.Visible === false) {
		if (node.children.some((child) => !child.className.startsWith("UI"))) {
			warnings.add("Hidden containers are shown so you can inspect them.");
		} else {
			element.style.visibility = "hidden";
		}
	}
	element.style.zIndex = Number(properties.ZIndex ?? 1);
	element.style.transform = `rotate(${Number(properties.Rotation ?? 0)}deg)`;
	// A ScrollingFrame always clips to its own window.
	element.style.overflow = node.className === "ScrollingFrame" ? "auto"
		: properties.ClipsDescendants === true ? "hidden" : "visible";

	const size = properties.Size;
	if (size?.$type === "UDim2") {
		element.style.width = udimToCss(size.x);
		element.style.height = udimToCss(size.y);
	}
	// Roblox defaults to the top left corner; CSS would otherwise pick its own spot.
	if (!parentIsFlex) {
		element.style.left = "0";
		element.style.top = "0";
	}
	const position = properties.Position;
	if (!parentIsFlex && position?.$type === "UDim2") {
		element.style.left = udimToCss(position.x);
		element.style.top = udimToCss(position.y);
	}
	const anchor = properties.AnchorPoint;
	if (!parentIsFlex && anchor?.$type === "Vector2") {
		element.style.transform += ` translate(${-anchor.x * 100}%, ${-anchor.y * 100}%)`;
	}

	const background = cssColor(properties.BackgroundColor3);
	if (background) {
		element.style.backgroundColor = withOpacity(background, 1 - Number(properties.BackgroundTransparency ?? 0));
	}
	if (typeof properties.BackgroundGradient === "string") {
		element.style.backgroundImage = properties.BackgroundGradient;
	}
	const backgroundUrl = assetImageUrl(properties.BackgroundImage);
	if (backgroundUrl) {
		const layers = [`url("${backgroundUrl}")`, properties.BackgroundGradient].filter(Boolean);
		element.style.backgroundImage = layers.join(", ");
		const fit = properties.BackgroundImageFit;
		element.style.backgroundSize = fit === "Crop" ? "cover" : fit === "Fit" ? "contain" : "100% 100%";
		element.style.backgroundPosition = "center";
		element.style.backgroundRepeat = "no-repeat";
	}
	const borderColor = cssColor(properties.BorderColor3);
	const borderSize = Number(properties.BorderSizePixel ?? 0);
	if (borderColor && borderSize > 0) {
		element.style.border = `${borderSize}px solid ${borderColor}`;
	}
	const textColor = cssColor(properties.TextColor3);
	if (textColor) element.style.color = textColor;
	if (Number.isFinite(Number(properties.TextSize))) {
		element.style.fontSize = `${Number(properties.TextSize)}px`;
	}
	element.style.textAlign = alignment(properties.TextXAlignment);
	const isText = ["TextLabel", "TextButton"].includes(node.className);
	if (isText) {
		// Roblox centres text both ways unless told otherwise.
		element.style.display = "flex";
		element.style.alignItems = "center";
		element.style.justifyContent = flexJustification(
			{ left: "start", center: "center", right: "end" }[alignment(properties.TextXAlignment)],
		);
	}
	if (isText) {
		// fitPreviewText() measures these once they are on screen.
		element.dataset.textFit = properties.TextScaled === true ? "scaled"
			: properties.TextWrapped === true ? "wrapped" : "single";
		element.dataset.textSize = String(Number(properties.TextSize ?? 14));
	}
	element.style.whiteSpace = properties.TextWrapped === true ? "normal" : "pre";
	if (properties.TextTransparency !== undefined) {
		const color = cssColor(properties.TextColor3) ?? "rgb(0 0 0)";
		element.style.color = withOpacity(color, 1 - Number(properties.TextTransparency));
	}
	if (["TextLabel", "TextButton", "TextBox"].includes(node.className)) {
		applyFont(element, properties.Font, element.ownerDocument ?? globalThis.document);
	}
	if (properties.PlaceholderText !== undefined && "placeholder" in element) {
		element.placeholder = String(properties.PlaceholderText);
	}
	const placeholderColor = cssColor(properties.PlaceholderColor3);
	if (placeholderColor) element.style.setProperty("--placeholder-color", placeholderColor);
	if ("readOnly" in element && properties.TextEditable === false) {
		element.readOnly = true;
	}
	if (properties.Name !== undefined) element.title = String(properties.Name);
	if (properties.ImageTransparency !== undefined) {
		element.style.opacity = String(Math.max(0, Math.min(1, 1 - Number(properties.ImageTransparency))));
	}
	const imageColor = cssColor(properties.ImageColor3);
	if (imageColor) element.style.color = imageColor;

	applyLayout(element, node);
	// UIListLayout never squashes items unless a UIFlexItem asks for it.
	if (parentIsFlex) element.style.flexShrink = 0;
	if (parentIsFlex && node.layout) {
		element.style.order = Number(node.layout.order ?? 0);
		element.style.flexGrow = Number(node.layout.grow ?? 0);
		element.style.flexShrink = Number(node.layout.shrink ?? 0);
	}
}

function applyLayout(element, node) {
	if (node.layout?.direction) {
		element.style.display = "flex";
		element.style.flexDirection = node.layout.direction;
		element.style.gap = udimToCss(node.layout.gap);
		element.style.justifyContent = flexJustification(node.layout.justify);
		element.style.alignItems = flexAlignment(node.layout.align);
		for (const side of ["top", "right", "bottom", "left"]) {
			const value = node.layout.padding?.[side];
			if (value) element.style[`padding${side[0].toUpperCase()}${side.slice(1)}`] = udimToCss(value);
		}
	}
}

function cssColor(value) {
	if (!value || value.$type !== "Color3"
		|| ![value.r, value.g, value.b].every(Number.isFinite)) return undefined;
	return `rgb(${Math.round(value.r * 255)} ${Math.round(value.g * 255)} ${Math.round(value.b * 255)})`;
}

function withOpacity(color, opacity) {
	return color.replace(/^rgb\((.*)\)$/, `rgb($1 / ${Math.max(0, Math.min(1, opacity))})`);
}

function alignment(value) {
	if (value?.$type === "EnumItem") {
		if (value.name === "Left") return "left";
		if (value.name === "Right") return "right";
	}
	return "center";
}

// Roblox font -> [web font, weight]. Fonts that are not free get a close stand-in.
const WEB_FONTS = {
	SourceSans: ["Source Sans 3", 400], SourceSansLight: ["Source Sans 3", 300],
	SourceSansSemibold: ["Source Sans 3", 600], SourceSansBold: ["Source Sans 3", 700],
	SourceSansItalic: ["Source Sans 3", 400],
	Gotham: ["Montserrat", 400], GothamMedium: ["Montserrat", 500], GothamSemibold: ["Montserrat", 600],
	GothamBold: ["Montserrat", 700], GothamBlack: ["Montserrat", 900],
	BuilderSans: ["Figtree", 400], BuilderSansMedium: ["Figtree", 500],
	BuilderSansBold: ["Figtree", 700], BuilderSansExtraBold: ["Figtree", 800],
	Arial: ["Arimo", 400], ArialBold: ["Arimo", 700], Legacy: ["Arimo", 400],
	Roboto: ["Roboto", 400], RobotoCondensed: ["Roboto Condensed", 400], RobotoMono: ["Roboto Mono", 400],
	Code: ["Inconsolata", 400], Arcade: ["Press Start 2P", 400], Cartoon: ["Comic Neue", 700],
	FredokaOne: ["Fredoka", 600], LuckiestGuy: ["Luckiest Guy", 400], Bangers: ["Bangers", 400],
	Nunito: ["Nunito", 400], Ubuntu: ["Ubuntu", 400], Oswald: ["Oswald", 400],
	Merriweather: ["Merriweather", 400], Michroma: ["Michroma", 400], TitilliumWeb: ["Titillium Web", 400],
	JosefinSans: ["Josefin Sans", 400], Jura: ["Jura", 400], Kalam: ["Kalam", 400],
	PatrickHand: ["Patrick Hand", 400], PermanentMarker: ["Permanent Marker", 400],
	IndieFlower: ["Indie Flower", 400], AmaticSC: ["Amatic SC", 400], Creepster: ["Creepster", 400],
	DenkOne: ["Denk One", 400], Fondamento: ["Fondamento", 400], GrenzeGotisch: ["Grenze Gotisch", 400],
	Sarpanch: ["Sarpanch", 400], SpecialElite: ["Special Elite", 400], Garamond: ["EB Garamond", 400],
	Bodoni: ["Libre Bodoni", 400], Highway: ["Overpass", 400], SciFi: ["Orbitron", 400],
	Fantasy: ["Balthazar", 400], Antique: ["Almendra", 400],
};

// One stylesheet per font, added only when a UI uses it.
function loadWebFont(family, weight, documentRef) {
	const head = documentRef?.head;
	if (!head?.querySelector) return;
	const name = `${family}:${weight}`;
	if (head.querySelector(`link[data-preview-font="${name}"]`)) return;
	const link = documentRef.createElement("link");
	link.rel = "stylesheet";
	link.dataset.previewFont = name;
	const axis = weight === 400 ? "" : `:wght@${weight}`;
	link.href = `https://fonts.googleapis.com/css2?family=${family.replaceAll(" ", "+")}${axis}&display=swap`;
	head.append(link);
}

// Sets the typeface of a text element. Roblox text is SourceSans unless told otherwise.
function applyFont(element, value, documentRef) {
	const name = value?.$type === "EnumItem" ? value.name : "SourceSans";
	const [family, weight] = WEB_FONTS[name] ?? WEB_FONTS.SourceSans;
	element.style.fontFamily = `"${family}", Arial, sans-serif`;
	element.style.fontWeight = String(weight);
	if (name.endsWith("Italic")) element.style.fontStyle = "italic";
	loadWebFont(family, weight, documentRef);
}

function flexJustification(value) {
	return ({
		start: "flex-start",
		center: "center",
		end: "flex-end",
		"space-between": "space-between",
	})[value] ?? "flex-start";
}

function flexAlignment(value) {
	return ({
		start: "flex-start",
		center: "center",
		end: "flex-end",
		stretch: "stretch",
	})[value] ?? "stretch";
}

globalThis.MochiPreviewRenderer = {
	renderPreviewUi,
	fitPreviewText,
	selectPreviewUi,
	updatePreviewState,
	previewGuiKind,
	udimToCss,
	zoomCanvasAtPoint,
	fitCanvasToViewport,
	gridStepForZoom,
	previewNodeKey,
	artboardDimensions,
};
