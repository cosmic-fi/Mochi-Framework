import { getDocuments } from "#lib/docs/registry.js";

export const prerender = true;

export function GET() {
	const routes = [
		"/",
		"/docs",
		"/downloads",
		"/terms",
		"/privacy",
		"/cookies",
		...getDocuments().map((document) => document.url),
	];
	const siteUrl = "https://mochi.cosmicfi.net";
	const body = `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${routes.map((route) => `  <url><loc>${siteUrl}${route}</loc></url>`).join("\n")}
</urlset>`;
	return new Response(body, {
		headers: { "Content-Type": "application/xml" },
	});
}
