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
		border-bottom: 1px solid var(--color-border);
		background: color-mix(in srgb, var(--color-background) 92%, transparent);
		backdrop-filter: blur(14px);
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
		border: 1px solid var(--color-border);
		background: var(--color-surface);
		color: var(--color-text);
	}

	.menu-button {
		display: none;
		width: 2.75rem;
		height: 2.75rem;
		place-items: center;
		border-radius: 50%;
	}

	.search-button {
		display: flex;
		min-width: 15rem;
		height: 2.75rem;
		align-items: center;
		gap: 0.55rem;
		padding: 0 0.65rem;
		border-radius: 0.75rem;
		text-align: left;
		cursor: pointer;
	}

	.search-button kbd {
		margin-left: auto;
		padding: 0.1rem 0.35rem;
		border: 1px solid var(--color-border);
		border-radius: 0.35rem;
		background: var(--color-surface-soft);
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
