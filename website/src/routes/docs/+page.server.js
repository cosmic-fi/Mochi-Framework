import { error } from "@sveltejs/kit";
import { getDocumentBySlug, getNavigation } from "#lib/docs/registry.js";

export const prerender = true;

export function load() {
	const document = getDocumentBySlug("introduction");
	if (!document) throw error(404, "Documentation introduction not found");
	return {
		document,
		navigation: getNavigation(),
	};
}
