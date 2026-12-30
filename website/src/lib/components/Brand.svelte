<script>
	import { goto } from "$app/navigation";
	let { href = "/", footer = false } = $props();

	/** @param {MouseEvent} event */
	async function navigateHome(event) {
		if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey || event.button !== 0) return;
		event.preventDefault();
		await goto("/");
		window.scrollTo({ top: 0, left: 0, behavior: "auto" });
	}
</script>

<a class={["brand", footer ? "brand-footer" : null]} {href} aria-label="Mochi home" onclick={navigateHome}>
	<img class="brand-mark" src="/logo.png" alt="" />
	<span>Mochi</span>
</a>

<style>
	.brand {
		display: inline-flex;
		align-items: center;
		gap: 0.65rem;
		color: var(--color-text);
		font-family: var(--font-heading);
		font-size: 1.35rem;
		font-weight: 700;
		letter-spacing: -0.025em;
		line-height: 1;
		text-decoration: none;
	}

	.brand-mark {
		width: auto;
		height: 2.5rem;
		flex: 0 0 auto;
	}

	.brand-footer {
		color: var(--color-text);
	}
</style>
