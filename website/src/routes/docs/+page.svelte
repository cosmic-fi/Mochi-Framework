<script>
	import { onMount } from "svelte";
	import DocsHeader from "#lib/components/DocsHeader.svelte";
	import DocsSidebar from "#lib/components/DocsSidebar.svelte";
	import TableOfContents from "#lib/components/TableOfContents.svelte";
	import ArticleNavigation from "#lib/components/ArticleNavigation.svelte";
	import SiteFooter from "#lib/components/SiteFooter.svelte";
	import { getAdjacentDocuments } from "#lib/docs/navigation.js";
	import { installArticleCodeCopy } from "#lib/docs/article-code-copy.js";

	let { data } = $props();
	let sidebarOpen = $state(false);
	const article = $derived(data.document);
	const adjacent = $derived(getAdjacentDocuments(data.navigation, article.slug));

	onMount(() => {
		installArticleCodeCopy(globalThis.document, globalThis.navigator.clipboard);
	});
</script>

<svelte:head>
	<title>{article.title} - Mochi Docs</title>
	<meta name="description" content={article.description} />
	{@html `<script type="application/ld+json">${JSON.stringify({
		"@context": "https://schema.org",
		"@type": "TechArticle",
		headline: article.title,
		description: article.description,
		url: `https://mochi.cosmicfi.net/docs/${article.slug}`,
		inLanguage: "en",
		author: { "@type": "Organization", name: "Cosmic-fi", url: "https://github.com/cosmic-fi" },
		publisher: { "@type": "Organization", name: "Cosmic-fi", url: "https://github.com/cosmic-fi" },
		mainEntityOfPage: `https://mochi.cosmicfi.net/docs/${article.slug}`,
		keywords: ["Mochi", "Roblox UI", "Luau", "LUML", "LUSS", article.category]
	})}</script>`}
</svelte:head>

<DocsHeader
	onMenu={() => sidebarOpen = true}
	onSearch={() => window.dispatchEvent(new CustomEvent("mochi-search-open"))}
/>

<div class="docs-grid">
	<DocsSidebar navigation={data.navigation} activeSlug={article.slug} open={sidebarOpen} onClose={() => sidebarOpen = false} />
	<main>
		<article>
			<header class="article-header">
				<span>{article.category}</span>
				<h1 id={article.slug === "introduction" ? "introduction" : undefined}>{article.title}</h1>
				<p>{article.description}</p>
			</header>
			<div class="article-content">{@html article.html}</div>
			<ArticleNavigation previous={adjacent.previous} next={adjacent.next} />
		</article>
	</main>
	<TableOfContents headings={article.headings} />
</div>

<SiteFooter />

<style>
	.docs-grid {
		display: grid;
		grid-template-columns: var(--docs-sidebar-width) minmax(0, 1fr) var(--docs-toc-width);
		gap: 1.25rem;
		width: min(100% - 2rem, 82rem);
		margin-inline: auto;
	}
	main { min-width: 0; }
	article {
		max-width: 48rem;
		margin: 1.25rem auto 2rem;
		padding: 2rem 1.25rem 3rem;
	}
	.article-header { margin-bottom: 1.5rem; }
	.article-header span { color: var(--color-brand); font-weight: 700; }
	.article-header h1 {
		margin: 0.35rem 0 0.55rem;
		font-family: var(--font-heading);
		font-size: clamp(2.25rem, 5vw, 4rem);
		font-weight: 600;
		line-height: 1.04;
		letter-spacing: -0.02em;
	}
	.article-header p { max-width: 38rem; margin: 0; color: var(--color-muted); font-size: 1.08rem; }
	.article-content :global(h2),
	.article-content :global(h3),
	.article-content :global(h4) {
		scroll-margin-top: 6rem;
		font-family: var(--font-heading);
	}
	.article-content :global(h2) { margin-top: 2rem; font-size: 1.65rem; font-weight: 600; }
	.article-content :global(h3) { margin-top: 1.5rem; font-weight: 600; }
	.article-content :global(p),
	.article-content :global(li) { color: color-mix(in srgb, var(--color-text) 88%, var(--color-muted)); }
	.article-content :global(a) { color: var(--color-brand); text-decoration-thickness: 1px; text-underline-offset: 0.18em; }
	.article-content :global(pre) {
		position: relative;
		overflow-x: auto;
		padding: 1.1rem 1rem;
		border: 2px solid var(--color-outline);
		border-radius: var(--radius-md);
		background: var(--color-code-background);
		color: var(--color-code-text);
		box-shadow: 0 3px 0 var(--color-ink);
	}
	.article-content :global(.code-copy) {
		position: absolute;
		top: 0.55rem;
		right: 0.55rem;
		padding: 0.35rem 0.6rem;
		border: 2px solid var(--color-outline);
		border-radius: var(--radius-sm);
		background: var(--color-gold);
		color: var(--color-ink);
		font-size: 0.72rem;
		font-weight: 700;
		box-shadow: 0 2px 0 var(--color-ink);
		cursor: pointer;
	}
	.article-content :global(table) {
		display: block;
		width: 100%;
		max-width: 100%;
		overflow-x: auto;
		border-collapse: collapse;
	}
	.article-content :global(th),
	.article-content :global(td) { padding: 0.65rem; border: 1px solid var(--color-border); text-align: left; }
	.article-content :global(th) { background: var(--color-surface-soft); color: var(--color-text); }
	.article-content :global(blockquote) {
		margin-inline: 0;
		padding: 0.25rem 1rem;
		border-left: 4px solid var(--color-blue);
		background: var(--color-surface-soft);
	}

	@media (max-width: 1180px) {
		.docs-grid { grid-template-columns: var(--docs-sidebar-width) minmax(0, 1fr); gap: 1rem; }
	}
	@media (max-width: 900px) {
		.docs-grid { display: block; }
		article { max-width: 52rem; margin-top: 1rem; }
	}
	@media (max-width: 620px) {
		.docs-grid { width: calc(100% - 1rem); }
		article { padding: 1.5rem 1rem 2rem; }
	}
</style>
