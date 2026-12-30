import { getDocuments } from "#lib/docs/registry.js";

export const prerender = true;

export function GET() {
	const siteUrl = "https://mochi.cosmicfi.net";
	const body = [
		"# Mochi",
		"",
		"> Mochi is a file-driven Roblox UI framework for .luml markup, .luss styles, Luau runtime output, npm tooling, and Roblox Studio sync.",
		"",
		"## Documentation",
		"",
		...getDocuments().map((document) =>
			`- [${document.title}](${siteUrl}${document.url}): ${document.description}`
		),
		"",
		"## Canonical resources",
		"",
		`- [Complete documentation](${siteUrl}/llms-full.txt)`,
		`- [Mochi website](${siteUrl})`,
		"- [npm package](https://www.npmjs.com/package/mochi-roblox-ui)",
		"- [GitHub repository](https://github.com/cosmic-fi/Mochi-Framework)",
		"",
	].join("\n");

	return new Response(body, {
		headers: { "Content-Type": "text/plain; charset=utf-8" },
	});
}
