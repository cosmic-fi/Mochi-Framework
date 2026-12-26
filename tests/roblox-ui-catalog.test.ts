import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

test("Roblox UI catalog is complete for core Mochi surfaces", async () => {
	const source = await readFile(new URL("../docs/roblox-ui-property-catalog.json", import.meta.url), "utf8");
	const catalog = JSON.parse(source);
	const requiredClasses = [
		"GuiBase2d",
		"GuiObject",
		"LayerCollector",
		"ScreenGui",
		"BillboardGui",
		"SurfaceGui",
		"Frame",
		"ScrollingFrame",
		"TextLabel",
		"TextButton",
		"TextBox",
		"ImageLabel",
		"ImageButton",
		"CanvasGroup",
		"ViewportFrame",
		"VideoFrame",
	];
	for (const className of requiredClasses) {
		assert.ok(catalog.classes[className], `missing ${className}`);
	}

	assert.ok(catalog.helpers.UICorner);
	assert.ok(catalog.helpers.UIStroke);
	assert.ok(catalog.helpers.UIGradient);
	assert.ok(catalog.helpers.UIPadding);
	assert.ok(catalog.helpers.UIAspectRatioConstraint);
	assert.ok(catalog.helpers.UISizeConstraint);
	assert.ok(catalog.helpers.UITextSizeConstraint);
	assert.ok(catalog.helpers.UIFlexItem);
	assert.ok(catalog.helpers.UIShadow);
	assert.ok(catalog.layouts.UIListLayout);
	assert.ok(catalog.layouts.UIGridLayout);
	assert.ok(catalog.layouts.UITableLayout);
	assert.ok(catalog.layouts.UIPageLayout);
});

test("catalog properties have valid access and Mochi ownership", async () => {
	const source = await readFile(new URL("../docs/roblox-ui-property-catalog.json", import.meta.url), "utf8");
	const catalog = JSON.parse(source);
	const validAccess = new Set(["readWrite", "readOnly", "deprecated", "runtimeOnly"]);
	const validOwners = new Set(["luss", "luml", "runtime", "advanced", "excluded"]);

	for (const [className, definition] of Object.entries(catalog.classes) as Array<[string, { properties: Array<{ name: string; access: string; owner: string }> }]>) {
		for (const property of definition.properties) {
			assert.ok(validAccess.has(property.access), `${className}.${property.name} has invalid access`);
			assert.ok(validOwners.has(property.owner), `${className}.${property.name} has invalid owner`);
			if (property.access === "deprecated" || property.access === "readOnly") {
				assert.notEqual(property.owner, "luml", `${className}.${property.name} must not be a LUML property`);
				assert.notEqual(property.owner, "luss", `${className}.${property.name} must not be a LUSS property`);
			}
		}
	}
});
