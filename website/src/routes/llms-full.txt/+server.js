import { getDocuments } from "#lib/docs/registry.js";

export const prerender = true;

export function GET() {
	const siteUrl = "https://mochi.cosmicfi.net";
	const sections = getDocuments().map((document) => [
		`# ${document.title}`,
		"",
		`Source: ${siteUrl}${document.url}`,
		"",
		document.description,
		"",
		document.searchText
			.replaceAll(document.title, "")
			.replaceAll(document.description, "")
			.replace(/\s+/g, " ")
			.trim(),
		"",
	].join("\n"));
	const body = [
		"# Mochi complete documentation",
		"",
		"> Canonical documentation: https://mochi.cosmicfi.net",
		"",
		...sections,
	].join("\n");

	return new Response(body, {
		headers: { "Content-Type": "text/plain; charset=utf-8" },
	});
}
