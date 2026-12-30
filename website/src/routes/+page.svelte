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
					<a class="hero-demo" href="https://www.roblox.com/games/92305032566236/Mochi-Framework" target="_blank" rel="noopener noreferrer">
						Try the demo on Roblox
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
		padding-top: clamp(1rem, 2vw, 1.5rem);
	}
	.hero-inner {
		padding: clamp(1.75rem, 4vw, 3.25rem);
		border: 3px solid var(--color-outline);
		border-radius: var(--radius-xl);
		background-color: var(--color-hero);
		background-image:
			linear-gradient(90deg, var(--color-hero) 0%, color-mix(in srgb, var(--color-hero) 94%, transparent) 54%, color-mix(in srgb, var(--color-hero) 62%, transparent) 100%),
			url("/hero-bg.avif");
		background-position: left center, center right;
		background-size: cover, cover;
		background-repeat: no-repeat;
		box-shadow: 0 8px 0 var(--color-ink);
	}
	.hero-copy { max-width: 56rem; }
	h1,
	h2,
	h3 {
		font-family: var(--font-heading);
	}
	h1 {
		max-width: 20ch;
		margin: 0;
		color: var(--color-hero-text);
		font-size: clamp(3rem, 6vw, 5rem);
		font-weight: 700;
		line-height: 0.98;
		letter-spacing: -0.025em;
		-webkit-text-stroke: 3px var(--color-ink);
		paint-order: stroke fill;
		text-shadow: 0 5px 0 var(--color-ink);
	}
	.hero-description {
		max-width: 42rem;
		margin: 1rem 0 0;
		color: var(--color-hero-muted);
		font-size: clamp(1.05rem, 1.35vw, 1.18rem);
		font-weight: 550;
	}
	.hero-actions {
		display: flex;
		flex-wrap: wrap;
		gap: 1.5rem;
		margin-top: 1.25rem;
	}
	.hero-cta {
		display: inline-flex;
		min-height: 3rem;
		align-items: center;
		justify-content: center;
		gap: 0.65rem;
		padding: 0.65rem 1.1rem;
		border: 3px solid var(--color-outline);
		border-radius: var(--radius-sm);
		background: var(--color-gold);
		color: var(--color-ink);
		font-size: 0.95rem;
		font-weight: 700;
		text-decoration: none;
		box-shadow: 0 4px 0 var(--color-ink);
		transition: background-color var(--transition-fast), transform var(--transition-fast), box-shadow var(--transition-fast);
	}
	.hero-cta:hover { background: var(--color-green); transform: translateY(-2px); }
	.hero-cta:active { transform: translateY(3px); box-shadow: 0 1px 0 var(--color-ink); }
	.hero-demo {
		display: inline-flex;
		min-height: 3rem;
		align-items: center;
		padding: 0.65rem 1.1rem;
		border: 3px solid var(--color-outline);
		border-radius: var(--radius-sm);
		background: var(--color-surface);
		color: var(--color-ink);
		font-size: 0.95rem;
		font-weight: 700;
		text-decoration: none;
		box-shadow: 0 4px 0 var(--color-ink);
	}
	.hero-demo:hover { background: var(--color-blue); color: var(--color-blue-foreground); }
	.file-roles {
		padding: clamp(2.5rem, 4vw, 4rem) 0;
	}
	.file-roles .content,
	.workflow .content {
		padding: clamp(1.25rem, 3vw, 2.5rem);
		border: 3px solid var(--color-outline);
		border-radius: var(--radius-xl);
		background: var(--color-surface);
		box-shadow: var(--shadow-card);
	}
	.section-heading { max-width: 47rem; }
	.section-heading h2,
	.get-started h2 {
		max-width: 17ch;
		margin: 0;
		font-size: clamp(2rem, 3.6vw, 3.5rem);
		font-weight: 600;
		line-height: 1.04;
		letter-spacing: -0.02em;
	}
	.section-heading h2 { color: var(--color-text); }
	.get-started h2 { color: var(--color-ink); }
	.section-heading > p:last-child,
	.get-started-inner > div > p:last-child {
		max-width: 38rem;
		margin: 0.75rem 0 0;
		color: var(--color-page-muted);
		font-size: 1rem;
	}
	.role-list {
		display: grid;
		grid-template-columns: repeat(3, minmax(0, 1fr));
		gap: 1rem;
		margin-top: 1.5rem;
	}
	.role-list article {
		padding: 0.95rem;
		border: 3px solid var(--color-outline);
		border-radius: var(--radius-md);
		background: var(--color-surface-raised);
		box-shadow: 0 4px 0 var(--color-ink);
	}
	.role-list article:nth-child(1) {
		background: color-mix(in srgb, var(--color-blue) 16%, var(--color-surface));
	}
	.role-list article:nth-child(2) {
		background: color-mix(in srgb, var(--color-green) 18%, var(--color-surface));
	}
	.role-list article:nth-child(3) {
		background: color-mix(in srgb, var(--color-gold) 25%, var(--color-surface));
	}
	.file-extension {
		display: inline-block;
		padding: 0.2rem 0.45rem;
		border: 2px solid var(--color-outline);
		border-radius: 0.5rem;
		background: var(--color-blue);
		color: var(--color-blue-foreground);
		font-family: var(--font-code);
		font-size: 0.78rem;
		font-weight: 700;
	}
	.role-list article:nth-child(2) .file-extension { background: var(--color-green); color: var(--color-ink); }
	.role-list article:nth-child(3) .file-extension { background: var(--color-gold); color: var(--color-ink); }
	.role-list h3 { margin: 0.9rem 0 0.35rem; font-size: 1.2rem; }
	.role-list p { max-width: 22rem; margin: 0; color: var(--color-page-muted); font-size: 0.93rem; }
	.workflow {
		padding: clamp(2.5rem, 4vw, 4rem) 0;
	}
	.workflow .section-heading > p:last-child { max-width: 35rem; }
	.workflow-steps {
		display: grid;
		grid-template-columns: repeat(3, minmax(0, 1fr));
		gap: 1rem;
		margin: 1.5rem 0 0;
		padding: 0;
		list-style: none;
	}
	.workflow-steps li {
		padding: 0.95rem;
		border: 3px solid var(--color-outline);
		border-radius: var(--radius-md);
		background: var(--color-surface-raised);
		box-shadow: 0 4px 0 var(--color-ink);
	}
	.workflow-steps li:nth-child(1) { background: color-mix(in srgb, var(--color-blue) 12%, var(--color-surface)); }
	.workflow-steps li:nth-child(2) { background: color-mix(in srgb, var(--color-green) 14%, var(--color-surface)); }
	.workflow-steps li:nth-child(3) { background: color-mix(in srgb, var(--color-gold) 20%, var(--color-surface)); }
	.step-number {
		display: inline-flex;
		min-width: 2.2rem;
		justify-content: center;
		padding: 0.2rem 0.4rem;
		border: 2px solid var(--color-outline);
		border-radius: 999px;
		background: var(--color-gold);
		color: var(--color-ink);
		font-family: var(--font-code);
		font-size: 0.78rem;
		font-weight: 700;
	}
	.workflow-steps h3 { margin: 0.75rem 0 0.35rem; font-size: 1.18rem; }
	.workflow-steps p { min-height: 3.75rem; margin: 0; color: var(--color-page-muted); font-size: 0.92rem; }
	.workflow-steps li > code {
		display: inline-block;
		margin-top: 0.55rem;
		padding: 0.3rem 0.5rem;
		border: 2px solid var(--color-outline);
		border-radius: 0.5rem;
		background: var(--color-surface);
		color: var(--color-text);
		font-size: 0.78rem;
		line-height: 1.8;
		box-shadow: 0 2px 0 var(--color-ink);
	}
	.get-started {
		padding: clamp(2.5rem, 4vw, 4rem) 0;
	}
	.get-started-inner {
		display: flex;
		align-items: end;
		justify-content: space-between;
		gap: 2rem;
		padding: clamp(1.25rem, 3vw, 2.5rem);
		border: 3px solid var(--color-outline);
		border-radius: var(--radius-xl);
		background: var(--color-gold);
		box-shadow: 0 8px 0 var(--color-ink);
	}
	.get-started-inner nav {
		display: grid;
		grid-template-columns: repeat(3, minmax(0, 1fr));
		gap: 0.8rem;
		min-width: min(42rem, 58%);
	}
	.get-started-inner nav a {
		display: grid;
		grid-template-columns: 1.25rem minmax(0, 1fr);
		align-content: start;
		column-gap: 0.6rem;
		row-gap: 0.5rem;
		padding: 0.7rem;
		border: 3px solid var(--color-outline);
		border-radius: var(--radius-md);
		background: var(--color-surface);
		color: var(--color-text);
		font-size: 0.92rem;
		font-weight: 700;
		text-decoration: none;
		box-shadow: 0 4px 0 var(--color-ink);
		transition: transform var(--transition-fast), box-shadow var(--transition-fast), background-color var(--transition-fast);
	}
	.tool-icon { grid-row: 1 / 3; margin-top: 0.08rem; color: var(--color-text); }
	.get-started-inner nav a strong { grid-column: 2; text-underline-offset: 0.25em; }
	.get-started-inner > div > p:last-child { color: var(--color-kinako-ink); }
	.get-started-inner nav a span { grid-column: 2; font-size: 0.82rem; font-weight: 450; }
	.get-started-inner nav a:hover {
		transform: translateY(-2px);
		background: var(--color-green);
		color: var(--color-ink);
		box-shadow: 0 6px 0 var(--color-ink);
	}
	.get-started-inner nav a:hover strong,
	.get-started-inner nav a:hover span,
	.get-started-inner nav a:hover .tool-icon { color: var(--color-ink); }
	.get-started-inner nav a:active { transform: translateY(3px); box-shadow: 0 1px 0 var(--color-ink); }

	@media (max-width: 760px) {
		.content, .hero-inner { width: calc(100% - 2rem); }
		.role-list { grid-template-columns: 1fr; gap: 1.5rem; }
		.workflow-steps { grid-template-columns: 1fr; gap: 1.8rem; }
		.workflow-steps p { min-height: 0; }
		.get-started-inner { align-items: start; flex-direction: column; gap: 1.8rem; }
		.get-started-inner nav { grid-template-columns: 1fr; width: 100%; min-width: 0; }
	}
	@media (max-width: 540px) {
		.hero-inner {
			padding: 1.25rem;
			background-image:
				linear-gradient(90deg, var(--color-hero) 0%, color-mix(in srgb, var(--color-hero) 96%, transparent) 100%),
				url("/hero-bg.avif");
			background-position: left center, 68% center;
		}
		h1 { font-size: clamp(2.4rem, 10vw, 3.3rem); }
		.hero-actions { gap: 0.8rem; }
		.file-roles .content,
		.workflow .content,
		.get-started-inner { padding: 1rem; }
	}
</style>
