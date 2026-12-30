<script>
	let { previous = null, next = null } = $props();
</script>

<nav class="article-navigation" aria-label="Article navigation">
	{#if previous}
		<a href={previous.url}>
			<span>Previous</span>
			<strong>{previous.title}</strong>
		</a>
	{:else}<span></span>{/if}
	{#if next}
		<a class="next" href={next.url}>
			<span>Next</span>
			<strong>{next.title}</strong>
		</a>
	{/if}
</nav>

<style>
	.article-navigation {
		display: grid;
		grid-template-columns: 1fr 1fr;
		gap: 0.75rem;
		margin-top: 3rem;
		padding-top: 1.5rem;
		border-top: 1px solid var(--color-border);
	}
	a {
		display: grid;
		gap: 0.15rem;
		padding: 0.9rem 1rem;
		border: 3px solid var(--color-outline);
		border-radius: var(--radius-md);
		background: var(--color-surface);
		box-shadow: 0 4px 0 var(--color-ink);
		text-decoration: none;
	}
	a.next { text-align: right; }
	span { color: var(--color-muted); font-size: 0.78rem; }
	strong { color: var(--color-text); }
	a:hover { background: var(--color-blue); color: var(--color-blue-foreground); }
	a:hover span,
	a:hover strong { color: var(--color-blue-foreground); }
</style>
