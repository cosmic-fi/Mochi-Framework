<script>
	import { ArrowRight, Code, Package, Puzzle } from "@lucide/svelte";
	import SiteHeader from "#lib/components/SiteHeader.svelte";
	import SiteFooter from "#lib/components/SiteFooter.svelte";
</script>

<svelte:head>
	<title>Mochi — Roblox UI Framework</title>
	<meta name="description" content="A file-driven Roblox UI framework with .luml markup, .luss styles, a Luau runtime, an npm CLI, and Studio sync." />
</svelte:head>

<SiteHeader />

<main>
	<section class="hero" aria-labelledby="hero-title">
		<div class="hero-inner">
			<div class="hero-copy">
				<h1 id="hero-title">Build Roblox UI from files.</h1>
				<p class="hero-description">Mochi is a file-driven UI framework for Roblox. Keep game scripts, UI layouts, and styles in one project: describe interfaces with .luml, style them with .luss, and compile them to Luau. The CLI checks and syncs your project with Roblox Studio. Game logic stays in Luau.</p>
				<div class="hero-actions">
					<a class="hero-cta" href="/docs/quick-start">
						<span>Start a project</span>
						<ArrowRight size={18} strokeWidth={1.9} aria-hidden="true" />
					</a>
				</div>
			</div>
		</div>
	</section>

	<section id="files" class="file-roles" aria-labelledby="files-title">
		<div class="content">
			<header class="section-heading">
				<h2 id="files-title">Each file has one job.</h2>
				<p>Keep gameplay, screen layout, and visual style separate, so the right change is easy to find.</p>
			</header>
			<div class="role-list">
				<article>
					<span class="file-extension">.luau</span>
					<h3>Game behavior</h3>
					<p>Write the rules, interactions, and other gameplay code in regular Luau.</p>
				</article>
				<article>
					<span class="file-extension">.luml</span>
					<h3>Screen layout</h3>
					<p>Describe what appears on screen: text, buttons, images, and where they go.</p>
				</article>
				<article>
					<span class="file-extension">.luss</span>
					<h3>Appearance</h3>
					<p>Set colors, sizes, and spacing without mixing style decisions into game logic.</p>
				</article>
			</div>
		</div>
	</section>

	<section id="workflow" class="workflow" aria-labelledby="workflow-title">
		<div class="content">
			<header class="section-heading">
				<h2 id="workflow-title">A short path to a working project.</h2>
				<p>Mochi sets up the project, checks your files, and keeps Studio in sync while you work.</p>
			</header>
			<ol class="workflow-steps">
				<li>
					<span class="step-number">01</span>
					<h3>Start a project</h3>
					<p>Mochi creates the folders for your scripts and UI files.</p>
					<code>mochi init -y</code>
				</li>
				<li>
					<span class="step-number">02</span>
					<h3>Check and build</h3>
					<p>Catch mistakes early and prepare the project for Studio.</p>
					<code>mochi check<br />mochi build</code>
				</li>
				<li>
					<span class="step-number">03</span>
					<h3>Sync with Studio</h3>
					<p>Run the local server; the plugin updates Mochi’s objects and leaves the rest of your game alone.</p>
					<code>mochi serve</code>
				</li>
			</ol>
		</div>
	</section>

	<section id="get-started" class="get-started" aria-labelledby="get-started-title">
		<div class="content get-started-inner">
			<div>
				<h2 id="get-started-title">Get the tools you need.</h2>
				<p>Set up Mochi for your command line, Roblox Studio, and editor.</p>
			</div>
			<nav aria-label="Mochi installation options">
				<a href="/docs/installation">
					<span class="tool-icon"><Package size={19} strokeWidth={1.8} aria-hidden="true" /></span>
					<strong>Install the CLI with npm</strong>
					<span>Install mochi-roblox-ui v0.1.0 and run mochi.</span>
				</a>
				<a href="/docs/studio-plugin">
					<span class="tool-icon"><Puzzle size={19} strokeWidth={1.8} aria-hidden="true" /></span>
					<strong>Install the Studio plugin</strong>
					<span>Add Mochi to Roblox Studio.</span>
				</a>
				<a href="/docs/vscode-extension">
					<span class="tool-icon"><Code size={19} strokeWidth={1.8} aria-hidden="true" /></span>
					<strong>Install the VS Code extension</strong>
					<span>Install the published extension from the Marketplace.</span>
				</a>
			</nav>
		</div>
	</section>
</main>

<SiteFooter />

<style>
	.content,
	.hero-inner {
		width: min(var(--content-width), calc(100% - 3rem));
		margin-inline: auto;
	}
	.hero {
		background-color: var(--color-hero);
		background-image:
			linear-gradient(90deg, var(--color-hero) 0%, var(--color-hero-end) 42%, var(--color-hero-image-tint) 100%),
			url("/hero-bg.avif");
		background-position: left top, center right;
		background-size: auto, cover;
		background-repeat: no-repeat;
		color: var(--color-hero-text);
	}
	.hero-inner {
		padding: clamp(2.5rem, 4.5vw, 3.5rem) 0;
	}
	.hero-copy { max-width: 56rem; }
	h1,
	h2,
	h3 {
		font-family: var(--font-heading);
	}
	h1 {
		max-width: 18ch;
		margin: 0;
		font-size: clamp(3rem, 5.2vw, 4.8rem);
		font-weight: 780;
		line-height: 1;
		letter-spacing: -0.07em;
	}
	.hero-description {
		max-width: 42rem;
		margin: 1.15rem 0 0;
		color: var(--color-hero-muted);
		font-size: clamp(1.05rem, 1.35vw, 1.18rem);
	}
	.hero-actions {
		display: flex;
		flex-wrap: wrap;
		gap: 1.5rem;
		margin-top: 1.4rem;
	}
	.hero-cta {
		display: inline-flex;
		min-height: 3rem;
		align-items: center;
		justify-content: center;
		gap: 0.65rem;
		padding: 0.65rem 1rem;
		border-radius: var(--radius-sm);
		background: var(--color-sakura);
		color: var(--color-hero);
		font-size: 0.95rem;
		font-weight: 750;
		text-decoration: none;
		transition: background-color var(--transition-fast), transform var(--transition-fast);
	}
	.hero-cta:hover { background: var(--color-kinako); transform: translateY(-1px); }
	.file-roles {
		padding: clamp(4rem, 7vw, 6.5rem) 0;
		background: var(--color-sakura-wash);
	}
	.section-heading { max-width: 47rem; }
	.section-heading h2,
	.get-started h2 {
		max-width: 17ch;
		margin: 0;
		font-size: clamp(2.25rem, 4vw, 4rem);
		line-height: 1.02;
		letter-spacing: -0.06em;
	}
	.section-heading > p:last-child,
	.get-started-inner > div > p:last-child {
		max-width: 38rem;
		margin: 1rem 0 0;
		color: var(--color-page-muted);
		font-size: 1rem;
	}
	.role-list {
		display: grid;
		grid-template-columns: repeat(3, minmax(0, 1fr));
		margin-top: 3rem;
	}
	.role-list article {
		padding: 0.9rem clamp(1rem, 2.5vw, 2.25rem) 0 0;
		border-top: 2px solid var(--color-border);
	}
	.role-list article + article {
		padding-left: clamp(1rem, 2.5vw, 2.25rem);
		border-left: 1px solid var(--color-border);
	}
	.role-list article:first-child { border-top-color: var(--color-sakura); }
	.role-list article:nth-child(2) { border-top-color: var(--color-matcha); }
	.role-list article:nth-child(3) { border-top-color: var(--color-kinako); }
	.file-extension {
		color: var(--color-page-muted);
		font-family: var(--font-code);
		font-size: 0.78rem;
	}
	.role-list h3 { margin: 1.2rem 0 0.5rem; font-size: 1.2rem; }
	.role-list p { max-width: 22rem; margin: 0; color: var(--color-page-muted); font-size: 0.93rem; }
	.workflow {
		padding: clamp(4rem, 7vw, 6.5rem) 0;
		background: var(--color-matcha-wash);
	}
	.workflow .section-heading > p:last-child { max-width: 35rem; }
	.workflow-steps {
		display: grid;
		grid-template-columns: repeat(3, minmax(0, 1fr));
		gap: clamp(1.25rem, 3vw, 3rem);
		margin: 3.25rem 0 0;
		padding: 0;
		list-style: none;
	}
	.workflow-steps li {
		padding-top: 0.85rem;
		border-top: 2px solid var(--color-border);
	}
	.workflow-steps li:nth-child(1) { border-color: var(--color-sakura); }
	.workflow-steps li:nth-child(2) { border-color: var(--color-matcha); }
	.workflow-steps li:nth-child(3) { border-color: var(--color-kinako); }
	.step-number { color: var(--color-page-muted); font-family: var(--font-code); font-size: 0.78rem; }
	.workflow-steps h3 { margin: 1rem 0 0.5rem; font-size: 1.18rem; }
	.workflow-steps p { min-height: 5rem; margin: 0; color: var(--color-page-muted); font-size: 0.92rem; }
	.workflow-steps li > code {
		display: inline-block;
		margin-top: 0.8rem;
		color: var(--color-text);
		font-size: 0.78rem;
		line-height: 1.8;
	}
	.get-started {
		padding: clamp(3.5rem, 6vw, 5.5rem) 0;
		background: var(--color-cta);
	}
	.get-started-inner {
		display: flex;
		align-items: end;
		justify-content: space-between;
		gap: 3rem;
	}
	.get-started-inner nav {
		display: grid;
		grid-template-columns: repeat(3, minmax(0, 1fr));
		gap: clamp(1rem, 2.5vw, 2rem);
		min-width: min(42rem, 58%);
	}
	.get-started-inner nav a {
		display: grid;
		grid-template-columns: 1.25rem minmax(0, 1fr);
		align-content: start;
		column-gap: 0.6rem;
		row-gap: 0.5rem;
		color: var(--color-text);
		font-size: 0.92rem;
		font-weight: 700;
		text-decoration: none;
	}
	.tool-icon { grid-row: 1 / 3; margin-top: 0.08rem; color: var(--color-brand-ink); }
	.get-started-inner nav a strong { grid-column: 2; text-underline-offset: 0.25em; }
	.get-started-inner > div > p:last-child,
	.get-started-inner nav a span { color: var(--color-kinako-ink); }
	.get-started-inner nav a span { grid-column: 2; font-size: 0.82rem; font-weight: 450; }
	.get-started-inner nav a:hover strong { color: var(--color-brand-ink); text-decoration: underline; }

	@media (max-width: 760px) {
		.hero {
			background-image:
				linear-gradient(90deg, var(--color-hero) 0%, var(--color-hero-end) 45%, var(--color-hero-image-tint-mobile) 100%),
				url("/hero-bg.avif");
			background-position: left top, 68% center;
		}
		.content, .hero-inner { width: calc(100% - 2rem); }
		.role-list { grid-template-columns: 1fr; gap: 1.5rem; }
		.role-list article,
		.role-list article + article {
			padding: 0.8rem 0 0;
			border-left: 0;
		}
		.role-list article + article { border-top: 1px solid var(--color-border); }
		.role-list article:nth-child(2) { border-top-color: var(--color-matcha); }
		.role-list article:nth-child(3) { border-top-color: var(--color-kinako); }
		.workflow-steps { grid-template-columns: 1fr; gap: 1.8rem; }
		.workflow-steps p { min-height: 0; }
		.get-started-inner { align-items: start; flex-direction: column; gap: 1.8rem; }
		.get-started-inner nav { grid-template-columns: 1fr; min-width: 0; }
	}
	@media (max-width: 540px) {
		.hero-inner { padding: 2.5rem 0; }
		h1 { font-size: clamp(2.85rem, 10vw, 3.5rem); }
		.hero-actions { align-items: flex-start; flex-direction: column; gap: 0.8rem; }
	}
</style>
