/** @param {string} source @param {string} slug */
export function mapMarkdownImageUrl(source, slug) {
	if (/^(https?:|mailto:|data:|\/)/i.test(source)) {
		return source.startsWith("/") ? source : source;
	}

	const normalized = source.replaceAll("\\", "/").replace(/^\.\//, "");
	const prefix = slug.includes("/") ? slug : "";
	if (normalized.startsWith("images/")) {
		return `/images/${[prefix, normalized.slice("images/".length)].filter(Boolean).join("/")}`;
	}

	return `/images/${[prefix, normalized].filter(Boolean).join("/")}`;
}
