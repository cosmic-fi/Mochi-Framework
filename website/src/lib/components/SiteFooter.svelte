<script>
	import { ExternalLink } from "@lucide/svelte";
	import Brand from "./Brand.svelte";
</script>

<footer>
	<div class="footer-inner">
		<div>
			<Brand href="/" footer />
			<p>Project organization and UI tools for Roblox Studio.</p>
			<p class="credit">Created by <a href="https://github.com/cosmic-fi" target="_blank" rel="noopener noreferrer">cosmic-fi on GitHub <ExternalLink size={14} strokeWidth={1.8} aria-hidden="true" /></a>.</p>
		</div>
		<nav aria-label="Footer navigation">
			<a href="/docs">Documentation</a>
			<a href="/docs/installation">Installation</a>
			<a href="/docs/quick-start">Quick Start</a>
			<a href="/docs/reference/roblox-ui">UI Reference</a>
		</nav>
	</div>
</footer>

<style>
	footer { border-top: 1px solid var(--color-border); background: var(--color-background); }
	.footer-inner {
		display: grid;
		grid-template-columns: 1fr auto;
		width: min(var(--content-width), calc(100% - 2.5rem));
		align-items: end;
		gap: 2rem;
		margin-inline: auto;
		padding: 2.5rem 0;
	}
	p { max-width: 22rem; margin: 0.7rem 0 0; color: var(--color-muted); }
	.credit a { display: inline-flex; align-items: center; gap: 0.3rem; color: var(--color-brand-ink); font-weight: 700; text-underline-offset: 0.2em; }
	nav { display: flex; flex-wrap: wrap; gap: 1.1rem; }
	nav a { color: var(--color-muted); font-size: 0.88rem; font-weight: 750; text-decoration: none; }
	nav a:hover { color: var(--color-text); }
	@media (max-width: 620px) {
		.footer-inner { grid-template-columns: 1fr; width: calc(100% - 2rem); }
	}
</style>
