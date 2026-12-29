<script>
	import { Search } from "@lucide/svelte";
	import { onMount } from "svelte";
	import { goto } from "$app/navigation";
	import { createDocsSearchIndex } from "#lib/docs/search-index.js";

	/** @type {{ documents?: Array<{title:string,description:string,headings:Array<{text:string}>,searchSections:Array<{heading:string,id:string|null,text:string}>,url:string,slug:string}> }} */
	let { documents = [] } = $props();
	let open = $state(false);
	let query = $state("");
	let selected = $state(0);
	/** @type {any[]} */
	let results = $state([]);
	/** @type {HTMLDialogElement | undefined} */
	let dialog;
	/** @type {ReturnType<typeof createDocsSearchIndex>} */
	let miniSearch;

	function close() {
		open = false;
		query = "";
		selected = 0;
		results = [];
		dialog?.close();
	}

	function openSearch() {
		open = true;
		setTimeout(() => {
			dialog?.showModal();
			dialog?.querySelector("input")?.focus();
		}, 0);
	}

	function updateResults() {
		results = query.trim() ? miniSearch.search(query.trim()).slice(0, 8) : [];
		selected = 0;
	}

	/** @param {any} result */
	function navigateResult(result) {
		if (!result) return;
		close();
		goto(result.url);
	}

	/** @param {KeyboardEvent} event */
	function handleKeydown(event) {
		if ((event.ctrlKey || event.metaKey) && event.key.toLowerCase() === "k") {
			event.preventDefault();
			open ? close() : openSearch();
			return;
		}
		if (!open) return;
		if (event.key === "Escape") close();
		if (event.key === "ArrowDown") {
			event.preventDefault();
			selected = Math.min(selected + 1, Math.max(results.length - 1, 0));
		}
		if (event.key === "ArrowUp") {
			event.preventDefault();
			selected = Math.max(selected - 1, 0);
		}
		if (event.key === "Enter") navigateResult(results[selected]);
	}

	onMount(() => {
		miniSearch = createDocsSearchIndex(documents);
		window.addEventListener("keydown", handleKeydown);
		window.addEventListener("mochi-search-open", openSearch);
		return () => {
			window.removeEventListener("keydown", handleKeydown);
			window.removeEventListener("mochi-search-open", openSearch);
		};
	});
</script>

<dialog bind:this={dialog} onclose={close} aria-label="Search Mochi documentation">
	<form method="dialog" onsubmit={(event) => event.preventDefault()}>
		<label>
			<Search size={19} strokeWidth={1.8} aria-hidden="true" />
			<span class="visually-hidden">Search documentation</span>
			<input type="search" bind:value={query} oninput={updateResults} placeholder="Search documentation" />
		</label>
	</form>
	<div class="search-results" aria-live="polite">
		{#if !query.trim()}
			<p>Search article titles, headings, and body text.</p>
		{:else if results.length === 0}
			<p>No documentation results for "{query}".</p>
		{:else}
			{#each results as result, index}
				<button type="button" class={selected === index ? "selected" : null} onmouseenter={() => selected = index} onclick={() => navigateResult(result)}>
				<strong>{result.heading}</strong>
				<span>{result.title} · {result.excerpt}</span>
				</button>
			{/each}
		{/if}
	</div>
	<footer><span>Enter to open</span><span>Esc to close</span></footer>
</dialog>

<style>
	dialog {
		width: min(38rem, calc(100% - 2rem));
		padding: 0;
		border: 3px solid var(--color-outline);
		border-radius: var(--radius-xl);
		background: var(--color-surface);
		color: var(--color-text);
		box-shadow: var(--shadow-floating);
	}
	dialog::backdrop { background: rgb(22 27 46 / 66%); backdrop-filter: blur(4px); }
	form { border-bottom: 3px solid var(--color-outline); }
	label { display: flex; align-items: center; gap: 0.7rem; padding: 0.85rem 1rem; border-radius: var(--radius-md); color: var(--color-muted); }
	label:focus-within { outline: 3px solid var(--color-focus); outline-offset: -4px; }
	input { width: 100%; border: 0; outline: 0; background: transparent; color: var(--color-text); font-size: 1.05rem; }
	.search-results { min-height: 10rem; max-height: 24rem; overflow-y: auto; padding: 0.55rem; }
	.search-results p { margin: 0; padding: 2.5rem 1rem; color: var(--color-muted); text-align: center; }
	.search-results button {
		display: grid;
		width: 100%;
		gap: 0.18rem;
		padding: 0.75rem;
		border: 2px solid transparent;
		border-radius: var(--radius-md);
		background: transparent;
		color: var(--color-text);
		text-align: left;
		cursor: pointer;
	}
	.search-results button.selected {
		border-color: var(--color-outline);
		background: var(--color-blue);
		color: var(--color-blue-foreground);
		box-shadow: 0 3px 0 var(--color-ink);
	}
	.search-results button span { color: var(--color-muted); font-size: 0.82rem; }
	.search-results button.selected span { color: var(--color-blue-foreground); }
	footer { display: flex; justify-content: flex-end; gap: 1rem; padding: 0.65rem 1rem; border-top: 3px solid var(--color-outline); color: var(--color-muted); font-size: 0.72rem; }
</style>
