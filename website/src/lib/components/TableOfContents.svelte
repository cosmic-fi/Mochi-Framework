<script>
	import { onMount } from "svelte";
	/** @type {{ headings?: Array<{level:number,id:string,text:string}> }} */
	let { headings = [] } = $props();
	let activeId = $state("");

	onMount(() => {
		if (!headings.length) return;
		const visible = new Map();
		const observer = new IntersectionObserver((entries) => {
			for (const entry of entries) visible.set(entry.target.id, entry.isIntersecting);
			const first = headings.find((heading) => visible.get(heading.id));
			if (first) activeId = first.id;
		}, { rootMargin: "-20% 0px -70% 0px" });

		for (const heading of headings) {
			const element = document.getElementById(heading.id);
			if (element) observer.observe(element);
		}
		return () => observer.disconnect();
	});
</script>

{#if headings.length > 1}
	<aside aria-label="On this page">
		<h2>On this page</h2>
		<nav>
			{#each headings as heading}
				<a class={[activeId === heading.id ? "active" : null, heading.level > 2 ? "indent" : null]} href={`#${heading.id}`}>{heading.text}</a>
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
		padding: 1.5rem 0;
	}
	h2 {
		margin: 0 0 0.55rem;
		font-size: 0.78rem;
		letter-spacing: 0.04em;
	}
	nav { display: grid; border-left: 1px solid var(--color-border); }
	a {
		padding: 0.32rem 0.75rem;
		border-left: 2px solid transparent;
		margin-left: -1px;
		color: var(--color-muted);
		font-size: 0.82rem;
		text-decoration: none;
	}
	a.indent { padding-left: 1.15rem; }
	a.active { color: var(--color-text); font-weight: 800; }
	@media (max-width: 1180px) { aside { display: none; } }
</style>
