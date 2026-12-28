import { n as getDocuments } from "../../../chunks/registry.js";
// src/routes/sitemap.xml/+server.js
var prerender = true;
function GET() {
	const body = `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${[
		"/",
		"/docs",
		...getDocuments().map((document) => document.url)
	].map((route) => `  <url><loc>${route}</loc></url>`).join("\n")}
</urlset>`;
	return new Response(body, { headers: { "Content-Type": "application/xml" } });
}
export { GET, prerender };

//# sourceMappingURL=_server.js.map