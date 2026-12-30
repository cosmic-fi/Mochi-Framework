<script>
	import { ExternalLink } from "@lucide/svelte";
	import Brand from "#lib/components/Brand.svelte";
	import SiteHeader from "#lib/components/SiteHeader.svelte";
	import SiteFooter from "#lib/components/SiteFooter.svelte";
</script>

<svelte:head>
	<title>Get Mochi - Mochi</title>
	<meta name="description" content="Install the Mochi CLI, Studio plugin, VS Code extension, or use Mochi source." />
</svelte:head>

<SiteHeader />

<main>
	<section class="intro">
		<p class="eyebrow">Get Mochi</p>
		<h1>Choose how you want to build.</h1>
		<p>Install Mochi from npm, set up Studio sync, or use the VS Code extension and source directly.</p>
	</section>

	<section class="links" aria-label="Mochi download and source links">
		<article>
			<span class="number">01</span>
			<h2>Mochi CLI</h2>
			<p>Install the published npm package globally, then create or check a project.</p>
			<pre><code>npm install --global mochi-roblox-ui</code></pre>
			<a href="https://www.npmjs.com/package/mochi-roblox-ui" target="_blank" rel="noopener noreferrer">
				View npm package <ExternalLink size={15} aria-hidden="true" />
			</a>
		</article>

		<article>
			<span class="number">02</span>
			<h2>Studio plugin</h2>
			<p>Install the plugin and connect it to a Mochi project server.</p>
			<a href="https://create.roblox.com/store/asset/71019578641454/Mochi-Sync" target="_blank" rel="noopener noreferrer">
				Install Mochi Sync <ExternalLink size={15} aria-hidden="true" />
			</a>
			<a href="/docs/studio-plugin">Read plugin setup</a>
		</article>

		<article>
			<span class="number">03</span>
			<h2>VS Code extension</h2>
			<p>Get Mochi language support from the Visual Studio Marketplace.</p>
			<a href="https://marketplace.visualstudio.com/items?itemName=Cosmicfi.mochi-lang-tool" target="_blank" rel="noopener noreferrer">
				Open Marketplace <ExternalLink size={15} aria-hidden="true" />
			</a>
		</article>

		<article>
			<span class="number">04</span>
			<h2>Source and releases</h2>
			<p>Inspect the source, follow development, or review published releases.</p>
			<a href="https://github.com/cosmic-fi/Mochi-Framework" target="_blank" rel="noopener noreferrer">
				View source <ExternalLink size={15} aria-hidden="true" />
			</a>
			<a href="https://github.com/cosmic-fi/Mochi-Framework/releases" target="_blank" rel="noopener noreferrer">
				View releases <ExternalLink size={15} aria-hidden="true" />
			</a>
		</article>
	</section>

	<section class="next">
		<Brand href="/" />
		<p>New to Mochi? Start with the quick-start guide.</p>
		<a href="/docs/quick-start">Quick Start</a>
	</section>
</main>

<SiteFooter />

<style>
	main {
		width: min(var(--content-width), calc(100% - 2.5rem));
		margin-inline: auto;
		padding: clamp(3rem, 7vw, 6rem) 0;
	}
	.intro {
		max-width: 48rem;
		margin-bottom: clamp(3rem, 6vw, 5rem);
	}
	.eyebrow {
		margin: 0 0 0.75rem;
		color: var(--color-brand);
		font-size: 0.8rem;
		font-weight: 800;
		letter-spacing: 0.12em;
		text-transform: uppercase;
	}
	h1 {
		margin: 0;
		font-family: var(--font-heading);
		font-size: clamp(2.5rem, 7vw, 5.5rem);
		line-height: 1;
		letter-spacing: -0.035em;
	}
	.intro > p:last-child {
		max-width: 38rem;
		margin: 1.25rem 0 0;
		color: var(--color-muted);
		font-size: 1.1rem;
	}
	.links {
		display: grid;
		grid-template-columns: repeat(2, minmax(0, 1fr));
		border-top: 1px solid var(--color-border);
		border-bottom: 1px solid var(--color-border);
	}
	article {
		min-width: 0;
		padding: 2rem 2rem 2.25rem 0;
	}
	article:nth-child(even) {
		padding-left: 2rem;
		border-left: 1px solid var(--color-border);
	}
	article:nth-child(n + 3) { border-top: 1px solid var(--color-border); }
	.number {
		color: var(--color-brand);
		font-family: var(--font-code);
		font-size: 0.78rem;
		font-weight: 700;
	}
	h2 {
		margin: 0.5rem 0 0.6rem;
		font-family: var(--font-heading);
		font-size: 1.6rem;
	}
	p { color: var(--color-muted); }
	pre {
		overflow-x: auto;
		padding: 0.85rem 1rem;
		border: 1px solid var(--color-border);
		background: var(--color-code-background);
		color: var(--color-code-text);
	}
	a {
		display: inline-flex;
		align-items: center;
		gap: 0.35rem;
		margin-top: 0.55rem;
		color: var(--color-brand-ink);
		font-weight: 750;
		text-underline-offset: 0.18em;
	}
	.next {
		display: grid;
		grid-template-columns: auto 1fr auto;
		align-items: center;
		gap: 1.25rem;
		margin-top: 3rem;
		padding-top: 1.5rem;
		border-top: 3px solid var(--color-outline);
	}
	.next p { margin: 0; }
	.next a {
		padding: 0.55rem 0.85rem;
		border: 2px solid var(--color-outline);
		background: var(--color-gold);
		color: var(--color-ink);
		text-decoration: none;
	}
	@media (max-width: 620px) {
		main { width: calc(100% - 2rem); }
		.links { grid-template-columns: 1fr; }
		article,
		article:nth-child(even) {
			padding: 1.5rem 0;
			border-left: 0;
			border-top: 1px solid var(--color-border);
		}
		article:first-child { border-top: 0; }
		.next { grid-template-columns: 1fr; }
	}
</style>
