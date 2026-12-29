import { m as clsx, p as attr, r as attr_class } from "./navigation2.js";
// src/lib/components/Brand.svelte
function Brand($$renderer, $$props) {
	$$renderer.component(($$renderer) => {
		let { href = "/", footer = false } = $$props;
		$$renderer.push(`<a${attr_class(clsx(["brand", footer ? "brand-footer" : null]), "svelte-1bbj4eh")}${attr("href", href)} aria-label="Mochi home"><img class="brand-mark svelte-1bbj4eh" src="/logo.png" alt=""/> <span>Mochi</span></a>`);
	});
}
export { Brand as t };

//# sourceMappingURL=Brand.js.map