<script>
	import { Moon, Sun } from "@lucide/svelte";
	import { onMount } from "svelte";
	import { getThemePreference, setThemePreference } from "#lib/theme.js";

	/** @type {"light" | "dark"} */
	let theme = $state("light");

	onMount(() => {
		try {
			theme = getThemePreference(window.localStorage) ?? "light";
			document.documentElement.dataset.theme = theme;
		} catch (error) {
			console.warn("Mochi could not apply the saved theme preference.", error);
		}
	});

	function toggleTheme() {
		theme = theme === "light" ? "dark" : "light";
		document.documentElement.dataset.theme = theme;
		try {
			setThemePreference(window.localStorage, theme);
		} catch (error) {
			console.warn("Mochi could not save the theme preference.", error);
		}
	}
</script>

<button
	class="theme-toggle"
	type="button"
	aria-label={theme === "dark" ? "Switch to light theme" : "Switch to dark theme"}
	aria-pressed={theme === "dark"}
	onclick={toggleTheme}
>
	{#if theme === "dark"}
		<Sun size={19} strokeWidth={1.7} aria-hidden="true" />
	{:else}
		<Moon size={19} strokeWidth={1.7} aria-hidden="true" />
	{/if}
</button>

<style>
	.theme-toggle {
		display: inline-grid;
		width: 2.75rem;
		height: 2.75rem;
		place-items: center;
		border: 1px solid var(--color-border);
		border-radius: 50%;
		background: var(--color-surface);
		color: var(--color-text);
		cursor: pointer;
		transition: background-color var(--transition-fast), border-color var(--transition-fast), transform var(--transition-fast);
	}

	.theme-toggle:hover {
		transform: translateY(-1px);
		border-color: var(--color-brand-ink);
	}

</style>
