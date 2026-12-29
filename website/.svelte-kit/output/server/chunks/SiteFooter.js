import { p as attr, u as spread_props } from "./navigation2.js";
import { t as Icon } from "./Icon.js";
import "./index-server.js";
import { t as Brand } from "./Brand.js";
// node_modules/@lucide/svelte/dist/icons/external-link.svelte
var __iconData$3 = {
	"name": "external-link",
	"size": 24,
	"node": [
		["path", { "d": "M15 3h6v6" }],
		["path", { "d": "M10 14 21 3" }],
		["path", { "d": "M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6" }]
	]
};
__iconData$3.node;
function External_link($$renderer, $$props) {
	let { $$slots, $$events, ...props } = $$props;
	Icon($$renderer, spread_props([props, { icon: __iconData$3 }]));
}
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
// src/lib/components/SiteFooter.svelte
function SiteFooter($$renderer) {
	$$renderer.push(`<footer class="svelte-4jwo3w"><div class="footer-inner svelte-4jwo3w"><div>`);
	Brand($$renderer, {
		href: "/",
		footer: true
	});
	$$renderer.push(`<!----> <p class="svelte-4jwo3w">Project organization and UI tools for Roblox Studio.</p> <p class="credit svelte-4jwo3w">Created by <a href="https://github.com/cosmic-fi" target="_blank" rel="noopener noreferrer" class="svelte-4jwo3w">cosmic-fi on GitHub `);
	External_link($$renderer, {
		size: 14,
		strokeWidth: 1.8,
		"aria-hidden": "true"
	});
	$$renderer.push(`<!----></a>.</p></div> <nav aria-label="Footer navigation" class="svelte-4jwo3w"><a href="/docs" class="svelte-4jwo3w">Documentation</a> <a href="/docs/installation" class="svelte-4jwo3w">Installation</a> <a href="/docs/quick-start" class="svelte-4jwo3w">Quick Start</a> <a href="/docs/reference/roblox-ui" class="svelte-4jwo3w">UI Reference</a> <a href="/downloads" class="svelte-4jwo3w">Get Mochi</a></nav></div></footer>`);
}
export { External_link as i, ThemeToggle as n, Menu as r, SiteFooter as t };

//# sourceMappingURL=SiteFooter.js.map