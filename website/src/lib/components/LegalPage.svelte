<script>
	import SiteHeader from "./SiteHeader.svelte";
	import SiteFooter from "./SiteFooter.svelte";

	let { title, description, updated, children } = $props();
</script>

<svelte:head>
	<title>{title} - Mochi</title>
	<meta name="description" content={description} />
	<meta property="og:title" content={`${title} - Mochi`} />
	<meta property="og:description" content={description} />
</svelte:head>

<SiteHeader />

<main>
	<article>
		<header>
			<p class="eyebrow">Legal</p>
			<h1>{title}</h1>
			<p class="summary">{description}</p>
			<p class="updated">Last updated: {updated}</p>
		</header>
		<div class="content">
			{@render children()}
		</div>
	</article>
</main>

<SiteFooter />

<style>
	main {
		min-height: 70vh;
		padding: clamp(3rem, 8vw, 6rem) 1.25rem;
	}
	article {
		width: min(48rem, 100%);
		margin-inline: auto;
	}
	header {
		padding-bottom: 2rem;
		border-bottom: 3px solid var(--color-outline);
	}
	.eyebrow {
		margin: 0 0 0.5rem;
		color: var(--color-brand-ink);
		font-family: var(--font-heading);
		font-weight: 700;
	}
	h1 {
		margin: 0;
		font-family: var(--font-heading);
		font-size: clamp(2.5rem, 8vw, 5rem);
		line-height: 1;
	}
	.summary {
		margin: 1.25rem 0 0;
		color: var(--color-muted);
		font-size: 1.15rem;
	}
	.updated {
		margin: 0.75rem 0 0;
		color: var(--color-muted);
		font-size: 0.88rem;
	}
	.content {
		display: grid;
		gap: 1.25rem;
		padding-top: 2rem;
	}
	.content :global(h2) {
		margin: 1.25rem 0 0.25rem;
		font-family: var(--font-heading);
	}
	.content :global(p),
	.content :global(li) {
		color: var(--color-muted);
		line-height: 1.7;
	}
	.content :global(a) {
		color: var(--color-brand-ink);
		font-weight: 700;
	}
	.content :global(ul) {
		padding-left: 1.25rem;
	}
</style>
