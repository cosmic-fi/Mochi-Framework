<script>
	import { Menu, X } from "@lucide/svelte";
	import Brand from "./Brand.svelte";
	import ThemeToggle from "./ThemeToggle.svelte";
	let menuOpen = $state(false);
</script>

<header>
	<nav aria-label="Primary navigation">
		<Brand href="/" />
		<div class={["nav-links", menuOpen ? "open" : null]} id="primary-nav-links">
			<a href="/#files" onclick={() => menuOpen = false}>File formats</a>
			<a href="/#get-started" onclick={() => menuOpen = false}>Setup</a>
			<a href="/docs" onclick={() => menuOpen = false}>Docs</a>
		</div>
		<div class="nav-actions">
			<ThemeToggle />
			<button class="menu-button" type="button" aria-label={menuOpen ? "Close navigation" : "Open navigation"} aria-expanded={menuOpen} aria-controls="primary-nav-links" onclick={() => menuOpen = !menuOpen}>
				{#if menuOpen}
					<X size={20} strokeWidth={1.8} aria-hidden="true" />
				{:else}
					<Menu size={20} strokeWidth={1.8} aria-hidden="true" />
				{/if}
			</button>
		</div>
	</nav>
</header>

<style>
	header {
		position: sticky;
		z-index: 40;
		top: 0;
		border-bottom: 1px solid color-mix(in srgb, var(--color-border) 75%, transparent);
		background: color-mix(in srgb, var(--color-background) 94%, transparent);
		backdrop-filter: blur(14px);
	}
	nav {
		display: flex;
		width: min(var(--content-width), calc(100% - 3rem));
		min-height: 4.5rem;
		align-items: center;
		justify-content: space-between;
		gap: 2rem;
		margin-inline: auto;
	}
	.nav-links { display: flex; align-items: center; gap: clamp(1rem, 2.5vw, 2.25rem); }
	.nav-links a {
		color: var(--color-muted);
		font-size: 0.87rem;
		font-weight: 650;
		text-decoration: none;
	}
	.nav-links a:hover { color: var(--color-brand-ink); }
	.nav-actions { display: flex; align-items: center; gap: 0.7rem; }
	.menu-button { display: none; }

	@media (max-width: 760px) {
		nav {
			display: grid;
			width: calc(100% - 2rem);
			grid-template-columns: minmax(0, 1fr) auto;
			gap: 0 0.5rem;
			padding: 0.5rem 0;
		}
		.nav-actions { grid-column: 2; grid-row: 1; gap: 0.4rem; }
		.menu-button {
			display: grid;
			width: 2.75rem;
			height: 2.75rem;
			place-items: center;
			border: 0;
			background: transparent;
			color: var(--color-text);
			cursor: pointer;
		}
		.nav-links {
			display: none;
			grid-column: 1 / -1;
			grid-row: 2;
			flex-direction: column;
			align-items: stretch;
			gap: 0;
			margin-top: 0.5rem;
			padding: 0.6rem 0 0.35rem;
			border-top: 1px solid var(--color-border);
		}
		.nav-links.open { display: flex; }
		.nav-links a { display: flex; min-height: 2.75rem; align-items: center; }
	}
</style>
