<script>
	/** @type {{ headings?: Array<{level:number,id:string,text:string}> }} */
	let { headings = [] } = $props();
	let activeId = $state("");

	$effect(() => {
		if (!headings.length) return;
		let frame = 0;
		const updateActiveHeading = () => {
			cancelAnimationFrame(frame);
			frame = requestAnimationFrame(() => {
				const readingLine = Math.max(96, window.innerHeight * 0.22);
				const elements = headings.flatMap((heading) => {
					const element = document.getElementById(heading.id);
					return element ? [{ heading, element }] : [];
				});
				const passed = elements.filter((item) => item.element.getBoundingClientRect().top <= readingLine);
				activeId = passed.at(-1)?.heading.id ?? elements[0]?.heading.id ?? "";
			});
		};
		const updateFromHash = () => {
			const id = decodeURIComponent(window.location.hash.slice(1));
			if (headings.some((heading) => heading.id === id)) activeId = id;
			updateActiveHeading();
		};

		activeId = "";
		updateActiveHeading();
		window.addEventListener("scroll", updateActiveHeading, { passive: true });
		window.addEventListener("resize", updateActiveHeading);
		window.addEventListener("hashchange", updateFromHash);

		return () => {
			cancelAnimationFrame(frame);
			window.removeEventListener("scroll", updateActiveHeading);
			window.removeEventListener("resize", updateActiveHeading);
			window.removeEventListener("hashchange", updateFromHash);
		}
	});
</script>

{#if headings.length > 1}
	<aside aria-label="On this page">
		<h2>On this page</h2>
		<nav>
			{#each headings as heading}
				<a class={[activeId === heading.id ? "active" : null, heading.level > 2 ? "indent" : null]} href={`#${heading.id}`} aria-current={activeId === heading.id ? "location" : undefined}>{heading.text}</a>
			{/each}
		</nav>
	</aside>
{/if}

<style>
	aside {
		position: sticky;
		top: 5.75rem;
		align-self: start;
		max-height: calc(100vh - 7rem);
		overflow-y: auto;
		padding: 1rem 0.25rem;
	}
	h2 {
		margin: 0 0 0.55rem;
		color: var(--color-brand-ink);
		font-family: var(--font-heading);
		font-size: 0.78rem;
		font-weight: 600;
	}
	nav { display: grid; border-left: 2px solid var(--color-border); }
	a {
		padding: 0.32rem 0.75rem;
		border-left: 3px solid transparent;
		margin-left: -1px;
		color: var(--color-muted);
		font-size: 0.82rem;
		text-decoration: none;
	}
	a.indent { padding-left: 1.15rem; }
	a:hover { color: var(--color-text); }
	a.active { border-left-color: var(--color-blue); color: var(--color-text); font-weight: 750; }
	@media (max-width: 1180px) { aside { display: none; } }
</style>
