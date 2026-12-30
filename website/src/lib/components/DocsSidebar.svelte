<script>
	import { installDismissibleLayer } from "#lib/navigation/dismissible-layer.js";

	/** @type {{ navigation?: Array<{title:string,articles:Array<{slug:string,url:string,title:string}>}>, activeSlug?: string, open?: boolean, onClose?: (event?: MouseEvent) => void }} */
	let { navigation = [], activeSlug = "", open = false, onClose = () => {} } = $props();
	/** @type {HTMLElement | undefined} */
	let sidebarElement = $state();

	$effect(() => {
		if (!open || !sidebarElement) return;
		const sidebar = sidebarElement;

		return installDismissibleLayer(
			(target) => target instanceof Node && sidebar.contains(target),
			onClose,
			globalThis.document,
		);
	});
</script>

<aside bind:this={sidebarElement} class={["docs-sidebar", open ? "open" : null]} aria-label="Documentation navigation">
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
		top: 5.25rem;
		height: fit-content;
		max-height: calc(100vh - 6.25rem);
		overflow-y: auto;
		padding: 1.25rem 1rem 2rem 0;
		background: linear-gradient(180deg, color-mix(in srgb, var(--color-matcha-wash) 72%, transparent), transparent 68%);
	}

	.drawer-heading { display: none; }
	nav { display: grid; gap: 1rem; }
	section { display: grid; gap: 0.2rem; }
	h2 {
		margin: 0 0 0.35rem;
		color: var(--color-brand-ink);
		font-family: var(--font-heading);
		font-size: 0.9rem;
		font-weight: 600;
	}
	a {
		padding: 0.4rem 0.55rem;
		border: 2px solid transparent;
		border-radius: var(--radius-sm);
		color: var(--color-text);
		font-size: 0.92rem;
		text-decoration: none;
	}
	a:hover { background: var(--color-surface-soft); }
	a.active {
		border-left: 4px solid var(--color-gold);
		border-color: var(--color-outline);
		background: var(--color-blue);
		color: var(--color-blue-foreground);
		font-weight: 750;
		box-shadow: 0 2px 0 var(--color-ink);
	}

	@media (max-width: 900px) {
		aside {
			position: fixed;
			z-index: 50;
			top: 0;
			left: 0;
			width: min(18rem, 86vw);
			height: 100vh;
			max-height: 100vh;
			padding: 1rem;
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
