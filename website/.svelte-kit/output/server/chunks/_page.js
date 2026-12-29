import { a as derived, c as head, d as html, m as clsx, p as attr, r as attr_class, s as ensure_array_like, v as escape_html } from "./navigation2.js";
import "./index-server.js";
import { n as ThemeToggle, r as Menu, t as SiteFooter } from "./SiteFooter.js";
import { t as Search } from "./search.js";
import { t as Brand } from "./Brand.js";
import { n as getAdjacentDocuments } from "./navigation.js";
// src/lib/components/DocsHeader.svelte
function DocsHeader($$renderer, $$props) {
	/** @type {{ onMenu?: (event?: MouseEvent) => void, onSearch?: (event?: MouseEvent) => void }} */
	let { onMenu = () => {}, onSearch = () => {} } = $$props;
	$$renderer.push(`<header class="docs-header svelte-wo2z5q"><div class="header-left svelte-wo2z5q"><button class="menu-button svelte-wo2z5q" type="button" aria-label="Open documentation navigation">`);
	Menu($$renderer, {
		size: 19,
		strokeWidth: 1.8,
		"aria-hidden": "true"
	});
	$$renderer.push(`<!----></button> `);
	Brand($$renderer, { href: "/" });
	$$renderer.push(`<!----> <a class="docs-label svelte-wo2z5q" href="/docs">Docs</a></div> <div class="header-actions svelte-wo2z5q"><button class="search-button svelte-wo2z5q" type="button" aria-label="Search documentation">`);
	Search($$renderer, {
		size: 19,
		strokeWidth: 1.8,
		"aria-hidden": "true"
	});
	$$renderer.push(`<!----> <span class="svelte-wo2z5q">Search docs</span> <kbd class="svelte-wo2z5q">Ctrl K</kbd></button> `);
	ThemeToggle($$renderer, {});
	$$renderer.push(`<!----></div></header>`);
}
// src/lib/components/DocsSidebar.svelte
function DocsSidebar($$renderer, $$props) {
	$$renderer.component(($$renderer) => {
		/** @type {{ navigation?: Array<{title:string,articles:Array<{slug:string,url:string,title:string}>}>, activeSlug?: string, open?: boolean, onClose?: (event?: MouseEvent) => void }} */
		let { navigation = [], activeSlug = "", open = false, onClose = () => {} } = $$props;
		$$renderer.push(`<aside${attr_class(clsx(["docs-sidebar", open ? "open" : null]), "svelte-py31u9")} aria-label="Documentation navigation"><div class="drawer-heading svelte-py31u9"><strong>Documentation</strong> <button type="button" aria-label="Close documentation navigation" class="svelte-py31u9">Close</button></div> <nav class="svelte-py31u9"><!--[-->`);
		const each_array = ensure_array_like(navigation);
		for (let $$index_1 = 0, $$length = each_array.length; $$index_1 < $$length; $$index_1++) {
			let category = each_array[$$index_1];
			$$renderer.push(`<section class="svelte-py31u9"><h2 class="svelte-py31u9">${escape_html(category.title)}</h2> <!--[-->`);
			const each_array_1 = ensure_array_like(category.articles);
			for (let $$index = 0, $$length = each_array_1.length; $$index < $$length; $$index++) {
				let article = each_array_1[$$index];
				$$renderer.push(`<a${attr_class(clsx(article.slug === activeSlug ? "active" : null), "svelte-py31u9")}${attr("href", article.url)}${attr("aria-current", article.slug === activeSlug ? "page" : void 0)}>${escape_html(article.title)}</a>`);
			}
			$$renderer.push(`<!--]--></section>`);
		}
		$$renderer.push(`<!--]--></nav></aside>`);
	});
}
// src/lib/components/TableOfContents.svelte
function TableOfContents($$renderer, $$props) {
	$$renderer.component(($$renderer) => {
		/** @type {{ headings?: Array<{level:number,id:string,text:string}> }} */
		let { headings = [] } = $$props;
		let activeId = "";
		if (headings.length > 1) {
			$$renderer.push(`<!--[0--><aside aria-label="On this page" class="svelte-1dzzduv"><h2 class="svelte-1dzzduv">On this page</h2> <nav class="svelte-1dzzduv"><!--[-->`);
			const each_array = ensure_array_like(headings);
			for (let $$index = 0, $$length = each_array.length; $$index < $$length; $$index++) {
				let heading = each_array[$$index];
				$$renderer.push(`<a${attr_class(clsx([activeId === heading.id ? "active" : null, heading.level > 2 ? "indent" : null]), "svelte-1dzzduv")}${attr("href", `#${heading.id}`)}${attr("aria-current", activeId === heading.id ? "location" : void 0)}>${escape_html(heading.text)}</a>`);
			}
			$$renderer.push(`<!--]--></nav></aside>`);
		} else $$renderer.push("<!--[-1-->");
		$$renderer.push(`<!--]-->`);
	});
}
// src/lib/components/ArticleNavigation.svelte
function ArticleNavigation($$renderer, $$props) {
	$$renderer.component(($$renderer) => {
		let { previous = null, next = null } = $$props;
		$$renderer.push(`<nav class="article-navigation svelte-fo56zo" aria-label="Article navigation">`);
		if (previous) $$renderer.push(`<!--[0--><a${attr("href", previous.url)} class="svelte-fo56zo"><span class="svelte-fo56zo">Previous</span> <strong class="svelte-fo56zo">${escape_html(previous.title)}</strong></a>`);
		else $$renderer.push(`<!--[-1--><span class="svelte-fo56zo"></span>`);
		$$renderer.push(`<!--]--> `);
		if (next) $$renderer.push(`<!--[0--><a class="next svelte-fo56zo"${attr("href", next.url)}><span class="svelte-fo56zo">Next</span> <strong class="svelte-fo56zo">${escape_html(next.title)}</strong></a>`);
		else $$renderer.push("<!--[-1-->");
		$$renderer.push(`<!--]--></nav>`);
	});
}
// src/routes/docs/+page.svelte
function _page($$renderer, $$props) {
	$$renderer.component(($$renderer) => {
		let { data } = $$props;
		let sidebarOpen = false;
		const article = derived(() => data.document);
		const adjacent = derived(() => getAdjacentDocuments(data.navigation, article().slug));
		head("1xmjmrw", $$renderer, ($$renderer) => {
			$$renderer.push(`<meta name="description"${attr("content", article().description)}/>`);
			$$renderer.title(($$renderer) => {
				$$renderer.push(`<title>${escape_html(article().title)} - Mochi Docs</title>`);
			});
		});
		DocsHeader($$renderer, {
			onMenu: () => sidebarOpen = true,
			onSearch: () => window.dispatchEvent(new CustomEvent("mochi-search-open"))
		});
		$$renderer.push(`<!----> <div class="docs-grid svelte-1xmjmrw">`);
		DocsSidebar($$renderer, {
			navigation: data.navigation,
			activeSlug: article().slug,
			open: sidebarOpen,
			onClose: () => sidebarOpen = false
		});
		$$renderer.push(`<!----> <main class="svelte-1xmjmrw"><article class="svelte-1xmjmrw"><header class="article-header svelte-1xmjmrw"><span class="svelte-1xmjmrw">${escape_html(article().category)}</span> <h1${attr("id", article().slug === "introduction" ? "introduction" : void 0)} class="svelte-1xmjmrw">${escape_html(article().title)}</h1> <p class="svelte-1xmjmrw">${escape_html(article().description)}</p></header> <div class="article-content svelte-1xmjmrw">${html(article().html)}</div> `);
		ArticleNavigation($$renderer, {
			previous: adjacent().previous,
			next: adjacent().next
		});
		$$renderer.push(`<!----></article></main> `);
		TableOfContents($$renderer, { headings: article().headings });
		$$renderer.push(`<!----></div> `);
		SiteFooter($$renderer, {});
		$$renderer.push(`<!---->`);
	});
}
export { _page as t };

//# sourceMappingURL=_page.js.map