import { getDocuments } from "#lib/docs/registry.js";

export const prerender = true;

export function load() {
	return {
		documents: getDocuments(),
	};
}
