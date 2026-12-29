import { c as head, p as attr } from "../../chunks/navigation2.js";
import { t as Search } from "../../chunks/search.js";
import "../../chunks/index-server.js";
import "minisearch";
// src/lib/components/SearchDialog.svelte
function SearchDialog($$renderer, $$props) {
	$$renderer.component(($$renderer) => {
		/** @type {{ documents?: Array<{title:string,description:string,headings:Array<{text:string}>,searchSections:Array<{heading:string,id:string|null,text:string}>,url:string,slug:string}> }} */
		let { documents = [] } = $$props;
		let query = "";
		$$renderer.push(`<dialog aria-label="Search Mochi documentation" class="svelte-jfym0o"><form method="dialog" class="svelte-jfym0o"><label class="svelte-jfym0o">`);
		Search($$renderer, {
			size: 19,
			strokeWidth: 1.8,
			"aria-hidden": "true"
		});
		$$renderer.push(`<!----> <span class="visually-hidden">Search documentation</span> <input type="search"${attr("value", query)} placeholder="Search documentation" class="svelte-jfym0o"/></label></form> <div class="search-results svelte-jfym0o" aria-live="polite">`);
		query.trim();
		$$renderer.push(`<!--[0--><p class="svelte-jfym0o">Search article titles, headings, and body text.</p>`);
		$$renderer.push(`<!--]--></div> <footer class="svelte-jfym0o"><span>Enter to open</span><span>Esc to close</span></footer></dialog>`);
	});
}
// src/routes/+layout.svelte
function _layout($$renderer, $$props) {
	$$renderer.component(($$renderer) => {
		let { children, data } = $$props;
		head("12qhfyh", $$renderer, ($$renderer) => {
			$$renderer.push(`<meta property="og:type" content="website"/> <meta property="og:title" content="Mochi — Roblox UI Framework"/> <meta property="og:description" content="A file-driven Roblox UI framework with .luml markup, .luss styles, a Luau runtime, an npm CLI, and Studio sync."/>`);
		});
		children($$renderer);
		$$renderer.push(`<!----> `);
		SearchDialog($$renderer, { documents: data.documents });
		$$renderer.push(`<!---->`);
	});
}
export { _layout as default };

//# sourceMappingURL=_layout.svelte.js.map