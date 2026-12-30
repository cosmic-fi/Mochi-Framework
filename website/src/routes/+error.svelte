<script>
	import Brand from "#lib/components/Brand.svelte";
	import { page } from "$app/state";
	let { error: pageError } = $props();
</script>

<svelte:head>
	<title>{page.status} - Mochi</title>
	<meta name="robots" content="noindex" />
</svelte:head>

<main>
	<Brand href="/" />
	<p>{page.status}</p>
	<h1>{page.status === 404 ? "This page wandered off." : "Something went wrong."}</h1>
	<p>{page.status === 404 ? "The page you requested does not exist or may have moved." : pageError?.message}</p>
	<a href="/">Return home</a>
	<a href="/docs">Browse documentation</a>
</main>

<style>
	main {
		width: min(42rem, calc(100% - 2rem));
		min-height: 60vh;
		display: grid;
		place-content: center;
		justify-items: start;
		gap: 0.6rem;
		margin: 2rem auto;
		padding: clamp(2rem, 6vw, 4rem);
		border: 3px solid var(--color-outline);
		border-radius: var(--radius-xl);
		background: var(--color-surface);
		box-shadow: var(--shadow-card);
	}
	main > p:first-of-type {
		margin: 2rem 0 0;
		color: var(--color-brand-ink);
		font-family: var(--font-heading);
		font-weight: 600;
	}
	h1 { margin: 0; font-family: var(--font-heading); font-size: clamp(2.5rem, 8vw, 5rem); font-weight: 600; letter-spacing: -0.02em; line-height: 1.05; }
	p { color: var(--color-muted); }
	a {
		margin-top: 0.5rem;
		padding: 0.75rem 1rem;
		border: 3px solid var(--color-outline);
		border-radius: var(--radius-md);
		background: var(--color-blue);
		color: var(--color-blue-foreground);
		font-weight: 700;
		text-decoration: none;
		box-shadow: 0 4px 0 var(--color-ink);
	}
	a:hover { background: var(--color-green); color: var(--color-ink); }
</style>
