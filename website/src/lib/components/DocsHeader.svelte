<script>
	import { Menu, Search } from "@lucide/svelte";
	import Brand from "./Brand.svelte";
	import ThemeToggle from "./ThemeToggle.svelte";

	/** @type {{ onMenu?: (event?: MouseEvent) => void, onSearch?: (event?: MouseEvent) => void }} */
	let { onMenu = () => {}, onSearch = () => {} } = $props();
</script>

<header class="docs-header">
	<div class="header-left">
		<button class="menu-button" type="button" aria-label="Open documentation navigation" onclick={onMenu}>
			<Menu size={19} strokeWidth={1.8} aria-hidden="true" />
		</button>
		<Brand href="/" />
		<a class="docs-label" href="/docs">Docs</a>
	</div>
	<div class="header-actions">
		<button class="search-button" type="button" aria-label="Search documentation" onclick={onSearch}>
			<Search size={19} strokeWidth={1.8} aria-hidden="true" />
			<span>Search docs</span>
			<kbd>Ctrl K</kbd>
		</button>
		<ThemeToggle />
	</div>
</header>

<style>
	.docs-header {
		position: sticky;
		z-index: 30;
		top: 0;
		display: flex;
		height: 4.25rem;
		align-items: center;
		justify-content: space-between;
		padding: 0 1.25rem;
		border-bottom: 3px solid var(--color-outline);
		background: var(--color-surface);
		box-shadow: 0 4px 0 var(--color-ink);
	}

	.header-left,
	.header-actions {
		display: flex;
		align-items: center;
		gap: 0.75rem;
	}

	.docs-label {
		padding-left: 0.75rem;
		border-left: 1px solid var(--color-border);
		font-weight: 800;
		text-decoration: none;
	}

	.menu-button,
	.search-button {
		border: 3px solid var(--color-outline);
		background: var(--color-blue);
		color: var(--color-blue-foreground);
		box-shadow: 0 3px 0 var(--color-ink);
	}

	.menu-button {
		display: none;
		width: 2.75rem;
		height: 2.75rem;
		place-items: center;
		border-radius: var(--radius-sm);
	}

	.search-button {
		display: flex;
		min-width: 15rem;
		height: 2.75rem;
		align-items: center;
		gap: 0.55rem;
		padding: 0 0.65rem;
		border-radius: var(--radius-sm);
		text-align: left;
		cursor: pointer;
	}
	.menu-button:hover,
	.search-button:hover { background: var(--color-green); color: var(--color-ink); }
	.menu-button:active,
	.search-button:active { transform: translateY(2px); box-shadow: 0 1px 0 var(--color-ink); }

	.search-button kbd {
		margin-left: auto;
		padding: 0.1rem 0.35rem;
		border: 1px solid var(--color-outline);
		border-radius: 0.3rem;
		background: var(--color-paper);
		color: var(--color-ink);
		font-family: var(--font-code);
		font-size: 0.7rem;
	}

	@media (max-width: 900px) {
		.menu-button { display: inline-grid; }
	}

	@media (max-width: 620px) {
		.docs-header { padding-inline: 0.75rem; }
		.docs-label { display: none; }
		.search-button { width: 2.75rem; min-width: 2.75rem; justify-content: center; padding: 0; }
		.search-button span,
		.search-button kbd { display: none; }
	}
</style>
