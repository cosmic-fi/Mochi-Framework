import { c as spread_props, d as attr } from "./server.js";
import { t as Icon } from "./Icon.js";
import "./index-server.js";
// node_modules/@lucide/svelte/dist/icons/menu.svelte
var __iconData$2 = {
	"name": "menu",
	"size": 24,
	"node": [
		["path", { "d": "M4 5h16" }],
		["path", { "d": "M4 12h16" }],
		["path", { "d": "M4 19h16" }]
	]
};
__iconData$2.node;
function Menu($$renderer, $$props) {
	let { $$slots, $$events, ...props } = $$props;
	Icon($$renderer, spread_props([props, { icon: __iconData$2 }]));
}
// node_modules/@lucide/svelte/dist/icons/moon.svelte
var __iconData$1 = {
	"name": "moon",
	"size": 24,
	"node": [["path", { "d": "M20.985 12.486a9 9 0 1 1-9.473-9.472c.405-.022.617.46.402.803a6 6 0 0 0 8.268 8.268c.344-.215.825-.004.803.401" }]]
};
__iconData$1.node;
function Moon($$renderer, $$props) {
	let { $$slots, $$events, ...props } = $$props;
	Icon($$renderer, spread_props([props, { icon: __iconData$1 }]));
}
({
	"name": "sun",
	"size": 24,
	"node": [
		["circle", {
			"cx": "12",
			"cy": "12",
			"r": "4"
		}],
		["path", { "d": "M12 2v2" }],
		["path", { "d": "M12 20v2" }],
		["path", { "d": "m4.93 4.93 1.41 1.41" }],
		["path", { "d": "m17.66 17.66 1.41 1.41" }],
		["path", { "d": "M2 12h2" }],
		["path", { "d": "M20 12h2" }],
		["path", { "d": "m6.34 17.66-1.41 1.41" }],
		["path", { "d": "m19.07 4.93-1.41 1.41" }]
	]
}).node;
// src/lib/components/ThemeToggle.svelte
function ThemeToggle($$renderer, $$props) {
	$$renderer.component(($$renderer) => {
		$$renderer.push(`<button class="theme-toggle svelte-1cmi4dh" type="button"${attr("aria-label", "Switch to dark theme")}${attr("aria-pressed", false)}>`);
		$$renderer.push("<!--[-1-->");
		Moon($$renderer, {
			size: 19,
			strokeWidth: 1.7,
			"aria-hidden": "true"
		});
		$$renderer.push(`<!--]--></button>`);
	});
}
export { Menu as n, ThemeToggle as t };

//# sourceMappingURL=ThemeToggle.js.map