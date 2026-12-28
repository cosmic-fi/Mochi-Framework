<script>
	let { href = "/", footer = false } = $props();
</script>

<a class={["brand", footer ? "brand-footer" : null]} {href} aria-label="Mochi home">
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
		font-weight: 900;
		letter-spacing: -0.055em;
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
