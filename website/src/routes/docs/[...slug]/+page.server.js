import { error } from "@sveltejs/kit";
import { getDocuments, getDocumentBySlug, getNavigation } from "#lib/docs/registry.js";

export const prerender = true;

export function entries() {
	return getDocuments().map((document) => ({ slug: document.slug }));
}

export function load({ params }) {
	const document = getDocumentBySlug(params.slug);
	if (!document) throw error(404, "Documentation article not found");
	return {
		document,
		navigation: getNavigation(),
	};
}
