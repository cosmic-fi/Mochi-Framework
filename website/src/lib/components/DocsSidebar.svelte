<script>
	/** @type {{ navigation?: Array<{title:string,articles:Array<{slug:string,url:string,title:string}>}>, activeSlug?: string, open?: boolean, onClose?: (event?: MouseEvent) => void }} */
	let { navigation = [], activeSlug = "", open = false, onClose = () => {} } = $props();
</script>

<aside class={["docs-sidebar", open ? "open" : null]} aria-label="Documentation navigation">
	<div class="drawer-heading">
		<strong>Documentation</strong>
		<button type="button" aria-label="Close documentation navigation" onclick={onClose}>Close</button>
	</div>
	<nav>
		{#each navigation as category}
			<section>
				<h2>{category.title}</h2>
				{#each category.articles as article}
					<a class={article.slug === activeSlug ? "active" : null} href={article.url} aria-current={article.slug === activeSlug ? "page" : undefined} onclick={onClose}>
						{article.title}
					</a>
				{/each}
			</section>
		{/each}
	</nav>
</aside>

<style>
	aside {
		position: sticky;
		top: 4.25rem;
		height: calc(100vh - 4.25rem);
		overflow-y: auto;
		padding: 1.5rem 1rem 3rem;
		border-right: 1px solid var(--color-border);
		background: var(--color-background);
	}

	.drawer-heading { display: none; }
	nav { display: grid; gap: 1.35rem; }
	section { display: grid; gap: 0.2rem; }
	h2 {
		margin: 0 0 0.35rem;
		color: var(--color-muted);
		font-family: var(--font-heading);
		font-size: 0.78rem;
		font-weight: 900;
		letter-spacing: 0.04em;
	}
	a {
		padding: 0.48rem 0.65rem;
		border-left: 2px solid transparent;
		border-radius: 0.45rem;
		color: var(--color-muted);
		font-size: 0.92rem;
		text-decoration: none;
	}
	a:hover { color: var(--color-text); background: var(--color-surface-soft); }
	a.active { background: var(--color-surface-soft); color: var(--color-text); font-weight: 800; }

	@media (max-width: 900px) {
		aside {
			position: fixed;
			z-index: 50;
			top: 0;
			left: 0;
			width: min(18rem, 86vw);
			height: 100vh;
			padding-top: 0.75rem;
			box-shadow: var(--shadow-floating);
			transform: translateX(-105%);
			transition: transform var(--transition-normal);
		}
		aside.open { transform: translateX(0); }
		.drawer-heading {
			display: flex;
			align-items: center;
			justify-content: space-between;
			margin-bottom: 1rem;
		}
		.drawer-heading button {
			border: 0;
			background: transparent;
			color: var(--color-muted);
			cursor: pointer;
		}
	}
</style>
