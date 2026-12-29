import { m as clsx, p as attr, r as attr_class, u as spread_props } from "./navigation2.js";
import { t as Icon } from "./Icon.js";
import { i as External_link, n as ThemeToggle, r as Menu } from "./SiteFooter.js";
import { t as Brand } from "./Brand.js";
// node_modules/@lucide/svelte/dist/icons/chevron-down.svelte
var __iconData = {
	"name": "chevron-down",
	"size": 24,
	"node": [["path", { "d": "m6 9 6 6 6-6" }]]
};
__iconData.node;
function Chevron_down($$renderer, $$props) {
	let { $$slots, $$events, ...props } = $$props;
	Icon($$renderer, spread_props([props, { icon: __iconData }]));
}
// src/lib/components/SiteHeader.svelte
function SiteHeader($$renderer, $$props) {
	$$renderer.component(($$renderer) => {
		let menuOpen = false;
		$$renderer.push(`<header class="svelte-a8kxe2"><nav aria-label="Primary navigation" class="svelte-a8kxe2">`);
		Brand($$renderer, { href: "/" });
		$$renderer.push(`<!----> <div${attr_class(clsx(["nav-links", null]), "svelte-a8kxe2")} id="primary-nav-links"><a href="/#get-started" class="svelte-a8kxe2">Setup</a> <details class="nav-guides svelte-a8kxe2"><summary class="svelte-a8kxe2">Guides `);
		Chevron_down($$renderer, {
			size: 16,
			strokeWidth: 2,
			"aria-hidden": "true"
		});
		$$renderer.push(`<!----></summary> <div class="guides-menu svelte-a8kxe2"><a href="/docs/quick-start" class="svelte-a8kxe2">Quick Start</a> <a href="/docs/installation" class="svelte-a8kxe2">Installation</a> <a href="/docs/reference/roblox-ui" class="svelte-a8kxe2">UI Reference</a> <a href="/docs" class="svelte-a8kxe2">All docs</a></div></details> <a href="https://github.com/cosmic-fi/Mochi-Framework" target="_blank" rel="noopener noreferrer" class="svelte-a8kxe2">GitHub `);
		External_link($$renderer, {
			size: 14,
			strokeWidth: 1.8,
			"aria-hidden": "true"
		});
		$$renderer.push(`<!----></a> <a href="/downloads" class="svelte-a8kxe2">Get Mochi</a> <a class="nav-cta svelte-a8kxe2" href="/docs/quick-start">Start a project</a></div> <div class="nav-actions svelte-a8kxe2">`);
		ThemeToggle($$renderer, {});
		$$renderer.push(`<!----> <button class="menu-button svelte-a8kxe2" type="button"${attr("aria-label", "Open navigation")}${attr("aria-expanded", menuOpen)} aria-controls="primary-nav-links">`);
		$$renderer.push("<!--[-1-->");
		Menu($$renderer, {
			size: 20,
			strokeWidth: 1.8,
			"aria-hidden": "true"
		});
		$$renderer.push(`<!--]--></button></div></nav></header>`);
	});
}
export { SiteHeader as t };

//# sourceMappingURL=SiteHeader.js.map