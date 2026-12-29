<script>
	import { ChevronDown, ExternalLink, Menu, X } from "@lucide/svelte";
	import { installDismissibleLayer } from "#lib/navigation/dismissible-layer.js";
	import Brand from "./Brand.svelte";
	import ThemeToggle from "./ThemeToggle.svelte";
	let menuOpen = $state(false);
	/** @type {HTMLDivElement | undefined} */
	let navLinksElement = $state();
	/** @type {HTMLButtonElement | undefined} */
	let menuButtonElement = $state();
	/** @type {HTMLDetailsElement | undefined} */
	let guidesElement = $state();

	$effect(() => {
		if (!navLinksElement || !menuButtonElement || !guidesElement) return;
		const navLinks = navLinksElement;
		const menuButton = menuButtonElement;
		const guides = guidesElement;

		const removeMenuListeners = installDismissibleLayer(
			(target) => target instanceof Node && (navLinks.contains(target) || menuButton.contains(target)),
			() => {
				menuOpen = false;
				guides.open = false;
			},
			globalThis.document,
		);
		const removeGuidesListeners = installDismissibleLayer(
			(target) => target instanceof Node && guides.contains(target),
			() => guides.open = false,
			globalThis.document,
		);

		return () => {
			removeMenuListeners();
			removeGuidesListeners();
		};
	});
</script>

<header>
	<nav aria-label="Primary navigation">
		<Brand href="/" />
		<div bind:this={navLinksElement} class={["nav-links", menuOpen ? "open" : null]} id="primary-nav-links">
			<a href="/#get-started" onclick={() => menuOpen = false}>Setup</a>
			<details bind:this={guidesElement} class="nav-guides">
				<summary>Guides <ChevronDown size={16} strokeWidth={2} aria-hidden="true" /></summary>
				<div class="guides-menu">
					<a href="/docs/quick-start" onclick={() => menuOpen = false}>Quick Start</a>
					<a href="/docs/installation" onclick={() => menuOpen = false}>Installation</a>
					<a href="/docs/reference/roblox-ui" onclick={() => menuOpen = false}>UI Reference</a>
					<a href="/docs" onclick={() => menuOpen = false}>All docs</a>
				</div>
			</details>
			<a href="https://github.com/cosmic-fi/Mochi-Framework" target="_blank" rel="noopener noreferrer">
				GitHub <ExternalLink size={14} strokeWidth={1.8} aria-hidden="true" />
			</a>
			<a href="/downloads" onclick={() => menuOpen = false}>Get Mochi</a>
			<a class="nav-cta" href="/docs/quick-start" onclick={() => menuOpen = false}>Start a project</a>
		</div>
		<div class="nav-actions">
			<ThemeToggle />
			<button bind:this={menuButtonElement} class="menu-button" type="button" aria-label={menuOpen ? "Close navigation" : "Open navigation"} aria-expanded={menuOpen} aria-controls="primary-nav-links" onclick={() => menuOpen = !menuOpen}>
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
		border-bottom: 3px solid var(--color-outline);
		background: var(--color-surface);
		box-shadow: 0 4px 0 var(--color-ink);
	}
	nav {
		display: flex;
		width: min(var(--content-width), calc(100% - 3rem));
		min-height: 4.1rem;
		align-items: center;
		justify-content: space-between;
		gap: clamp(0.75rem, 2vw, 2rem);
		margin-inline: auto;
	}
	.nav-links {
		display: flex;
		align-items: center;
		gap: 0.25rem;
		margin-left: auto;
		border: 0;
	}
	.nav-links > a,
	.nav-guides > summary {
		display: flex;
		min-height: 2.55rem;
		align-items: center;
		gap: 0.35rem;
		padding: 0.45rem 0.75rem;
		border: 2px solid transparent;
		border-radius: 999px;
		color: var(--color-text);
		font-size: 0.87rem;
		font-weight: 700;
		text-decoration: none;
	}
	.nav-links > a:hover,
	.nav-guides[open] > summary {
		background: var(--color-paper);
		color: var(--color-ink);
	}
	.nav-guides { position: relative; }
	.nav-guides > summary {
		cursor: pointer;
		list-style: none;
	}
	.nav-guides > summary::-webkit-details-marker { display: none; }
	.guides-menu {
		position: absolute;
		z-index: 45;
		top: calc(100% + 0.7rem);
		left: -0.5rem;
		display: grid;
		min-width: 13.5rem;
		gap: 0.15rem;
		padding: 0.45rem;
		border: 3px solid var(--color-outline);
		border-radius: var(--radius-md);
		background: var(--color-surface);
		box-shadow: 0 5px 0 var(--color-ink);
	}
	.guides-menu a {
		display: flex;
		min-height: 2.6rem;
		align-items: center;
		padding: 0.45rem 0.65rem;
		border-radius: var(--radius-sm);
		color: var(--color-text);
		font-size: 0.9rem;
		font-weight: 650;
		text-decoration: none;
	}
	.guides-menu a:hover { background: var(--color-blue); color: var(--color-blue-foreground); }
	.nav-links > a.nav-cta {
		margin-inline: 0.15rem;
		padding-inline: 0.9rem;
		border: 3px solid var(--color-outline);
		background: var(--color-gold);
		color: var(--color-ink);
		box-shadow: 0 3px 0 var(--color-ink);
	}
	.nav-links > a.nav-cta:hover {
		background: var(--color-green);
		transform: translateY(-1px);
		box-shadow: 0 4px 0 var(--color-ink);
	}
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
			border: 3px solid var(--color-outline);
			border-radius: var(--radius-sm);
			background: var(--color-blue);
			color: var(--color-blue-foreground);
			box-shadow: 0 3px 0 var(--color-ink);
			cursor: pointer;
		}
		.menu-button:active { transform: translateY(2px); box-shadow: 0 1px 0 var(--color-ink); }
		.nav-links {
			position: absolute;
			z-index: 45;
			top: calc(100% + 3px);
			left: 0;
			right: 0;
			display: none;
			width: 100%;
			max-height: calc(100vh - 5rem);
			max-height: calc(100dvh - 5rem);
			overflow-y: auto;
			flex-direction: column;
			align-items: stretch;
			gap: 0.2rem;
			margin: 0;
			padding: 0.75rem 1rem;
			border: 2px solid var(--color-border);
			border-radius: 0;
			background: var(--color-surface);
			box-shadow: 0 4px 0 var(--color-ink);
		}
		.nav-links.open { display: flex; }
		.nav-links > a,
		.nav-guides > summary {
			min-height: 2.75rem;
			border-radius: var(--radius-sm);
		}
		.nav-links > a:hover,
		.nav-guides[open] > summary { background: var(--color-surface-soft); }
		.nav-guides { width: 100%; }
		.nav-guides > summary { justify-content: space-between; }
		.guides-menu {
			position: static;
			min-width: 0;
			margin: 0.15rem 0.4rem 0.35rem 0.75rem;
			padding: 0.15rem 0 0.15rem 0.55rem;
			border: 0;
			border-left: 2px dashed var(--color-border);
			border-radius: 0;
			background: transparent;
			box-shadow: none;
		}
		.guides-menu a { min-height: 2.5rem; }
		.nav-links > a.nav-cta { justify-content: center; margin: 0.25rem 0 0; }
	}
</style>
