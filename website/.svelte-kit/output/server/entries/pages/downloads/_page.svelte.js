import { c as head } from "../../../chunks/navigation2.js";
import { i as External_link, t as SiteFooter } from "../../../chunks/SiteFooter.js";
import { t as Brand } from "../../../chunks/Brand.js";
import { t as SiteHeader } from "../../../chunks/SiteHeader.js";
// src/routes/downloads/+page.svelte
function _page($$renderer) {
	head("19lfojq", $$renderer, ($$renderer) => {
		$$renderer.push(`<meta name="description" content="Install the Mochi CLI, Studio plugin, VS Code extension, or use Mochi source."/>`);
		$$renderer.title(($$renderer) => {
			$$renderer.push(`<title>Get Mochi - Mochi</title>`);
		});
	});
	SiteHeader($$renderer, {});
	$$renderer.push(`<!----> <main class="svelte-19lfojq"><section class="intro svelte-19lfojq"><p class="eyebrow svelte-19lfojq">Get Mochi</p> <h1 class="svelte-19lfojq">Choose how you want to build.</h1> <p class="svelte-19lfojq">Install Mochi from npm, set up Studio sync, or use the VS Code extension and source directly.</p></section> <section class="links svelte-19lfojq" aria-label="Mochi download and source links"><article class="svelte-19lfojq"><span class="number svelte-19lfojq">01</span> <h2 class="svelte-19lfojq">Mochi CLI</h2> <p class="svelte-19lfojq">Install the published npm package globally, then create or check a project.</p> <pre class="svelte-19lfojq"><code>npm install --global mochi-roblox-ui</code></pre> <a href="https://www.npmjs.com/package/mochi-roblox-ui" target="_blank" rel="noopener noreferrer" class="svelte-19lfojq">View npm package `);
	External_link($$renderer, {
		size: 15,
		"aria-hidden": "true"
	});
	$$renderer.push(`<!----></a></article> <article class="svelte-19lfojq"><span class="number svelte-19lfojq">02</span> <h2 class="svelte-19lfojq">Studio plugin</h2> <p class="svelte-19lfojq">Install the plugin and connect it to a Mochi project server.</p> <a href="https://create.roblox.com/store/asset/78442838543392/Mochi-Sync" target="_blank" rel="noopener noreferrer" class="svelte-19lfojq">Install Mochi Sync `);
	External_link($$renderer, {
		size: 15,
		"aria-hidden": "true"
	});
	$$renderer.push(`<!----></a> <a href="/docs/studio-plugin" class="svelte-19lfojq">Read plugin setup</a></article> <article class="svelte-19lfojq"><span class="number svelte-19lfojq">03</span> <h2 class="svelte-19lfojq">VS Code extension</h2> <p class="svelte-19lfojq">Get Mochi language support from the Visual Studio Marketplace.</p> <a href="https://marketplace.visualstudio.com/items?itemName=Cosmicfi.mochi-lang-tool" target="_blank" rel="noopener noreferrer" class="svelte-19lfojq">Open Marketplace `);
	External_link($$renderer, {
		size: 15,
		"aria-hidden": "true"
	});
	$$renderer.push(`<!----></a></article> <article class="svelte-19lfojq"><span class="number svelte-19lfojq">04</span> <h2 class="svelte-19lfojq">Source and releases</h2> <p class="svelte-19lfojq">Inspect the source, follow development, or review published releases.</p> <a href="https://github.com/cosmic-fi/Mochi-Framework" target="_blank" rel="noopener noreferrer" class="svelte-19lfojq">View source `);
	External_link($$renderer, {
		size: 15,
		"aria-hidden": "true"
	});
	$$renderer.push(`<!----></a> <a href="https://github.com/cosmic-fi/Mochi-Framework/releases" target="_blank" rel="noopener noreferrer" class="svelte-19lfojq">View releases `);
	External_link($$renderer, {
		size: 15,
		"aria-hidden": "true"
	});
	$$renderer.push(`<!----></a></article></section> <section class="next svelte-19lfojq">`);
	Brand($$renderer, { href: "/" });
	$$renderer.push(`<!----> <p class="svelte-19lfojq">New to Mochi? Start with the quick-start guide.</p> <a href="/docs/quick-start" class="svelte-19lfojq">Quick Start</a></section></main> `);
	SiteFooter($$renderer, {});
	$$renderer.push(`<!---->`);
}
export { _page as default };

//# sourceMappingURL=_page.svelte.js.map