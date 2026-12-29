import { c as head, f as getContext, v as escape_html } from "../../chunks/navigation2.js";
import { t as Brand } from "../../chunks/Brand.js";
import "../../chunks/index-server.js";
// node_modules/@sveltejs/kit/src/runtime/app/state/server.js
function context() {
	return getContext("__request__");
}
var page = {
	get data() {
		return context().page.data;
	},
	get error() {
		return context().page.error;
	},
	get form() {
		return context().page.form;
	},
	get params() {
		return context().page.params;
	},
	get route() {
		return context().page.route;
	},
	get shallow() {
		return context().page.shallow;
	},
	get state() {
		return context().page.state;
	},
	get status() {
		return context().page.status;
	},
	get url() {
		return context().page.url;
	}
};
// src/routes/+error.svelte
function _error($$renderer, $$props) {
	$$renderer.component(($$renderer) => {
		let { error: pageError } = $$props;
		head("1j96wlh", $$renderer, ($$renderer) => {
			$$renderer.title(($$renderer) => {
				$$renderer.push(`<title>${escape_html(page.status)} - Mochi</title>`);
			});
		});
		$$renderer.push(`<main class="svelte-1j96wlh">`);
		Brand($$renderer, { href: "/" });
		$$renderer.push(`<!----> <p class="svelte-1j96wlh">${escape_html(page.status)}</p> <h1 class="svelte-1j96wlh">${escape_html(page.status === 404 ? "This page wandered off." : "Something went wrong.")}</h1> <p class="svelte-1j96wlh">${escape_html(page.status === 404 ? "The documentation article you requested does not exist." : pageError?.message)}</p> <a href="/docs" class="svelte-1j96wlh">Back to documentation</a></main>`);
	});
}
export { _error as default };

//# sourceMappingURL=_error.svelte.js.map