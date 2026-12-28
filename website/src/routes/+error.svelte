<script>
	import Brand from "#lib/components/Brand.svelte";
	import { page } from "$app/state";
	let { error: pageError } = $props();
</script>

<svelte:head>
	<title>{page.status} - Mochi</title>
</svelte:head>

<main>
	<Brand href="/" />
	<p>{page.status}</p>
	<h1>{page.status === 404 ? "This page wandered off." : "Something went wrong."}</h1>
	<p>{page.status === 404 ? "The documentation article you requested does not exist." : pageError?.message}</p>
	<a href="/docs">Back to documentation</a>
</main>

<style>
	main {
		min-height: 70vh;
		display: grid;
		place-content: center;
		justify-items: start;
		gap: 0.6rem;
		padding: 2rem;
	}
	main > p:first-of-type {
		margin: 2rem 0 0;
		color: var(--color-brand-ink);
		font-family: var(--font-code);
	}
	h1 { margin: 0; font-family: var(--font-heading); font-size: clamp(2.5rem, 8vw, 5rem); letter-spacing: -0.05em; }
	p { color: var(--color-muted); }
	a { margin-top: 0.5rem; padding: 0.75rem 1rem; border-radius: var(--radius-md); background: var(--color-brand); color: #242429; font-weight: 850; text-decoration: none; }
</style>
