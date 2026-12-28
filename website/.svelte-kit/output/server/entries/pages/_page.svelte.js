import { c as spread_props, d as attr, f as clsx, o as head, t as attr_class } from "../../chunks/server.js";
import { t as Icon } from "../../chunks/Icon.js";
import { n as Menu, t as ThemeToggle } from "../../chunks/ThemeToggle.js";
import { t as Brand } from "../../chunks/Brand.js";
// node_modules/@lucide/svelte/dist/icons/arrow-right.svelte
var __iconData$4 = {
	"name": "arrow-right",
	"size": 24,
	"node": [["path", { "d": "M5 12h14" }], ["path", { "d": "m12 5 7 7-7 7" }]]
};
__iconData$4.node;
function Arrow_right($$renderer, $$props) {
	let { $$slots, $$events, ...props } = $$props;
	Icon($$renderer, spread_props([props, { icon: __iconData$4 }]));
}
// node_modules/@lucide/svelte/dist/icons/code.svelte
var __iconData$3 = {
	"name": "code",
	"size": 24,
	"node": [["path", { "d": "m16 18 6-6-6-6" }], ["path", { "d": "m8 6-6 6 6 6" }]]
};
__iconData$3.node;
function Code($$renderer, $$props) {
	let { $$slots, $$events, ...props } = $$props;
	Icon($$renderer, spread_props([props, { icon: __iconData$3 }]));
}
// node_modules/@lucide/svelte/dist/icons/external-link.svelte
var __iconData$2 = {
	"name": "external-link",
	"size": 24,
	"node": [
		["path", { "d": "M15 3h6v6" }],
		["path", { "d": "M10 14 21 3" }],
		["path", { "d": "M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6" }]
	]
};
__iconData$2.node;
function External_link($$renderer, $$props) {
	let { $$slots, $$events, ...props } = $$props;
	Icon($$renderer, spread_props([props, { icon: __iconData$2 }]));
}
// node_modules/@lucide/svelte/dist/icons/package.svelte
var __iconData$1 = {
	"name": "package",
	"size": 24,
	"node": [
		["path", { "d": "M11 21.73a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73z" }],
		["path", { "d": "M12 22V12" }],
		["polyline", { "points": "3.29 7 12 12 20.71 7" }],
		["path", { "d": "m7.5 4.27 9 5.15" }]
	]
};
__iconData$1.node;
function Package($$renderer, $$props) {
	let { $$slots, $$events, ...props } = $$props;
	Icon($$renderer, spread_props([props, { icon: __iconData$1 }]));
}
// node_modules/@lucide/svelte/dist/icons/puzzle.svelte
var __iconData = {
	"name": "puzzle",
	"size": 24,
	"node": [["path", { "d": "M15.39 4.39a1 1 0 0 0 1.68-.474 2.5 2.5 0 1 1 3.014 3.015 1 1 0 0 0-.474 1.68l1.683 1.682a2.414 2.414 0 0 1 0 3.414L19.61 15.39a1 1 0 0 1-1.68-.474 2.5 2.5 0 1 0-3.014 3.015 1 1 0 0 1 .474 1.68l-1.683 1.682a2.414 2.414 0 0 1-3.414 0L8.61 19.61a1 1 0 0 0-1.68.474 2.5 2.5 0 1 1-3.014-3.015 1 1 0 0 0 .474-1.68l-1.683-1.682a2.414 2.414 0 0 1 0-3.414L4.39 8.61a1 1 0 0 1 1.68.474 2.5 2.5 0 1 0 3.014-3.015 1 1 0 0 1-.474-1.68l1.683-1.682a2.414 2.414 0 0 1 3.414 0z" }]]
};
__iconData.node;
function Puzzle($$renderer, $$props) {
	let { $$slots, $$events, ...props } = $$props;
	Icon($$renderer, spread_props([props, { icon: __iconData }]));
}
// src/lib/components/SiteHeader.svelte
function SiteHeader($$renderer) {
	let menuOpen = false;
	$$renderer.push(`<header class="svelte-a8kxe2"><nav aria-label="Primary navigation" class="svelte-a8kxe2">`);
	Brand($$renderer, { href: "/" });
	$$renderer.push(`<!----> <div${attr_class(clsx(["nav-links", null]), "svelte-a8kxe2")} id="primary-nav-links"><a href="/#files" class="svelte-a8kxe2">File formats</a> <a href="/#get-started" class="svelte-a8kxe2">Setup</a> <a href="/docs" class="svelte-a8kxe2">Docs</a></div> <div class="nav-actions svelte-a8kxe2">`);
	ThemeToggle($$renderer, {});
	$$renderer.push(`<!----> <button class="menu-button svelte-a8kxe2" type="button"${attr("aria-label", "Open navigation")}${attr("aria-expanded", menuOpen)} aria-controls="primary-nav-links">`);
	$$renderer.push("<!--[-1-->");
	Menu($$renderer, {
		size: 20,
		strokeWidth: 1.8,
		"aria-hidden": "true"
	});
	$$renderer.push(`<!--]--></button></div></nav></header>`);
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
	$$renderer.push(`<!----></a>.</p></div> <nav aria-label="Footer navigation" class="svelte-4jwo3w"><a href="/docs" class="svelte-4jwo3w">Documentation</a> <a href="/docs/installation" class="svelte-4jwo3w">Installation</a> <a href="/docs/quick-start" class="svelte-4jwo3w">Quick Start</a> <a href="/docs/reference/roblox-ui" class="svelte-4jwo3w">UI Reference</a></nav></div></footer>`);
}
// src/routes/+page.svelte
function _page($$renderer) {
	head("1uha8ag", $$renderer, ($$renderer) => {
		$$renderer.push(`<meta name="description" content="A file-driven Roblox UI framework with .luml markup, .luss styles, a Luau runtime, an npm CLI, and Studio sync."/>`);
		$$renderer.title(($$renderer) => {
			$$renderer.push(`<title>Mochi — Roblox UI Framework</title>`);
		});
	});
	SiteHeader($$renderer, {});
	$$renderer.push(`<!----> <main><section class="hero svelte-1uha8ag" aria-labelledby="hero-title"><div class="hero-inner svelte-1uha8ag"><div class="hero-copy svelte-1uha8ag"><h1 id="hero-title" class="svelte-1uha8ag">Build Roblox UI from files.</h1> <p class="hero-description svelte-1uha8ag">Mochi is a file-driven UI framework for Roblox. Keep game scripts, UI layouts, and styles in one project: describe interfaces with .luml, style them with .luss, and compile them to Luau. The CLI checks and syncs your project with Roblox Studio. Game logic stays in Luau.</p> <div class="hero-actions svelte-1uha8ag"><a class="hero-cta svelte-1uha8ag" href="/docs/quick-start"><span>Start a project</span> `);
	Arrow_right($$renderer, {
		size: 18,
		strokeWidth: 1.9,
		"aria-hidden": "true"
	});
	$$renderer.push(`<!----></a></div></div></div></section> <section id="files" class="file-roles svelte-1uha8ag" aria-labelledby="files-title"><div class="content svelte-1uha8ag"><header class="section-heading svelte-1uha8ag"><h2 id="files-title" class="svelte-1uha8ag">Each file has one job.</h2> <p class="svelte-1uha8ag">Keep gameplay, screen layout, and visual style separate, so the right change is easy to find.</p></header> <div class="role-list svelte-1uha8ag"><article class="svelte-1uha8ag"><span class="file-extension svelte-1uha8ag">.luau</span> <h3 class="svelte-1uha8ag">Game behavior</h3> <p class="svelte-1uha8ag">Write the rules, interactions, and other gameplay code in regular Luau.</p></article> <article class="svelte-1uha8ag"><span class="file-extension svelte-1uha8ag">.luml</span> <h3 class="svelte-1uha8ag">Screen layout</h3> <p class="svelte-1uha8ag">Describe what appears on screen: text, buttons, images, and where they go.</p></article> <article class="svelte-1uha8ag"><span class="file-extension svelte-1uha8ag">.luss</span> <h3 class="svelte-1uha8ag">Appearance</h3> <p class="svelte-1uha8ag">Set colors, sizes, and spacing without mixing style decisions into game logic.</p></article></div></div></section> <section id="workflow" class="workflow svelte-1uha8ag" aria-labelledby="workflow-title"><div class="content svelte-1uha8ag"><header class="section-heading svelte-1uha8ag"><h2 id="workflow-title" class="svelte-1uha8ag">A short path to a working project.</h2> <p class="svelte-1uha8ag">Mochi sets up the project, checks your files, and keeps Studio in sync while you work.</p></header> <ol class="workflow-steps svelte-1uha8ag"><li class="svelte-1uha8ag"><span class="step-number svelte-1uha8ag">01</span> <h3 class="svelte-1uha8ag">Start a project</h3> <p class="svelte-1uha8ag">Mochi creates the folders for your scripts and UI files.</p> <code class="svelte-1uha8ag">mochi init -y</code></li> <li class="svelte-1uha8ag"><span class="step-number svelte-1uha8ag">02</span> <h3 class="svelte-1uha8ag">Check and build</h3> <p class="svelte-1uha8ag">Catch mistakes early and prepare the project for Studio.</p> <code class="svelte-1uha8ag">mochi check<br/>mochi build</code></li> <li class="svelte-1uha8ag"><span class="step-number svelte-1uha8ag">03</span> <h3 class="svelte-1uha8ag">Sync with Studio</h3> <p class="svelte-1uha8ag">Run the local server; the plugin updates Mochi’s objects and leaves the rest of your game alone.</p> <code class="svelte-1uha8ag">mochi serve</code></li></ol></div></section> <section id="get-started" class="get-started svelte-1uha8ag" aria-labelledby="get-started-title"><div class="content get-started-inner svelte-1uha8ag"><div class="svelte-1uha8ag"><h2 id="get-started-title" class="svelte-1uha8ag">Get the tools you need.</h2> <p class="svelte-1uha8ag">Set up Mochi for your command line, Roblox Studio, and editor.</p></div> <nav aria-label="Mochi installation options" class="svelte-1uha8ag"><a href="/docs/installation" class="svelte-1uha8ag"><span class="tool-icon svelte-1uha8ag">`);
	Package($$renderer, {
		size: 19,
		strokeWidth: 1.8,
		"aria-hidden": "true"
	});
	$$renderer.push(`<!----></span> <strong class="svelte-1uha8ag">Install the CLI with npm</strong> <span class="svelte-1uha8ag">Install mochi-roblox-ui v0.1.0 and run mochi.</span></a> <a href="/docs/studio-plugin" class="svelte-1uha8ag"><span class="tool-icon svelte-1uha8ag">`);
	Puzzle($$renderer, {
		size: 19,
		strokeWidth: 1.8,
		"aria-hidden": "true"
	});
	$$renderer.push(`<!----></span> <strong class="svelte-1uha8ag">Install the Studio plugin</strong> <span class="svelte-1uha8ag">Add Mochi to Roblox Studio.</span></a> <a href="/docs/vscode-extension" class="svelte-1uha8ag"><span class="tool-icon svelte-1uha8ag">`);
	Code($$renderer, {
		size: 19,
		strokeWidth: 1.8,
		"aria-hidden": "true"
	});
	$$renderer.push(`<!----></span> <strong class="svelte-1uha8ag">Install the VS Code extension</strong> <span class="svelte-1uha8ag">Install the published extension from the Marketplace.</span></a></nav></div></section></main> `);
	SiteFooter($$renderer, {});
	$$renderer.push(`<!---->`);
}
export { _page as default };

//# sourceMappingURL=_page.svelte.js.map