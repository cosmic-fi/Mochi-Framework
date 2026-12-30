<script>
	import "#lib/styles/global.css";
	import SearchDialog from "#lib/components/SearchDialog.svelte";

	let { children, data } = $props();
</script>

<svelte:head>
	<meta property="og:type" content="website" />
	<meta property="og:title" content="Mochi — Roblox UI Framework" />
	<meta property="og:description" content="A file-driven Roblox UI framework with .luml markup, .luss styles, a Luau runtime, an npm CLI, and Studio sync." />
</svelte:head>

{@render children()}
<SearchDialog documents={data.documents} />
