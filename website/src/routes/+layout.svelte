<script>
	import "#lib/styles/global.css";
	import SearchDialog from "#lib/components/SearchDialog.svelte";
	import { page } from "$app/state";

	let { children, data } = $props();
	const siteUrl = "https://mochi.cosmicfi.net";
	const defaultTitle = "Mochi — Roblox UI Framework";
	const defaultDescription = "A file-driven Roblox UI framework with .luml markup, .luss styles, a Luau runtime, an npm CLI, and Studio sync.";
	const canonicalUrl = $derived(`${siteUrl}${page.url.pathname}`);
	const pageDocument = $derived(page.data.document);
	const pageTitle = $derived(pageDocument ? `${pageDocument.title} - Mochi Docs` : defaultTitle);
	const pageDescription = $derived(pageDocument?.description ?? defaultDescription);
</script>

<svelte:head>
	<link rel="canonical" href={canonicalUrl} />
	<meta name="application-name" content="Mochi" />
	<meta name="author" content="Cosmic-fi" />
	<meta name="publisher" content="Cosmic-fi" />
	<meta name="robots" content="index,follow,max-image-preview:large,max-snippet:-1,max-video-preview:-1" />
	<meta name="theme-color" content="#f4f7ff" />
	<meta property="og:type" content={pageDocument ? "article" : "website"} />
	<meta property="og:site_name" content="Mochi" />
	<meta property="og:title" content={pageTitle} />
	<meta property="og:description" content={pageDescription} />
	<meta property="og:url" content={canonicalUrl} />
	<meta property="og:image" content={`${siteUrl}/og-image.png`} />
	<meta property="og:image:alt" content="Mochi Roblox UI Framework documentation" />
	<meta property="og:image:type" content="image/png" />
	<meta property="og:image:width" content="1200" />
	<meta property="og:image:height" content="630" />
	<meta name="twitter:card" content="summary_large_image" />
	<meta name="twitter:title" content={pageTitle} />
	<meta name="twitter:description" content={pageDescription} />
	<meta name="twitter:image" content={`${siteUrl}/og-image.png`} />
	<link rel="sitemap" type="application/xml" title="Sitemap" href={`${siteUrl}/sitemap.xml`} />
	<link rel="alternate" type="text/plain" title="LLMs documentation index" href={`${siteUrl}/llms.txt`} />
	<link rel="alternate" type="text/plain" title="Complete LLM documentation" href={`${siteUrl}/llms-full.txt`} />
	{@html `<script type="application/ld+json">${JSON.stringify({
		"@context": "https://schema.org",
		"@type": "SoftwareApplication",
		name: "Mochi",
		url: siteUrl,
		description: defaultDescription,
		applicationCategory: "DeveloperApplication",
		operatingSystem: "Roblox Studio",
		author: { "@type": "Organization", name: "Cosmic-fi", url: "https://github.com/cosmic-fi" },
		programmingLanguage: ["Luau", "TypeScript"],
		softwareHelp: `${siteUrl}/docs`,
		downloadUrl: "https://www.npmjs.com/package/mochi-roblox-ui",
		codeRepository: "https://github.com/cosmic-fi/Mochi-Framework"
	})}</script>`}
</svelte:head>

{@render children()}
<SearchDialog documents={data.documents} />
