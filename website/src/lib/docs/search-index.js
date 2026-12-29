import MiniSearch from "minisearch";

/**
 * @param {string} text
 * @param {string} query
 */
function createExcerpt(text, query) {
	const terms = query.match(/[\p{L}\p{N}_]+/gu) ?? [];
	const lowerText = text.toLocaleLowerCase();
	const position = terms
		.map((term) => lowerText.indexOf(term.toLocaleLowerCase()))
		.filter((index) => index >= 0)
		.sort((left, right) => left - right)[0] ?? 0;
	const start = Math.max(0, position - 65);
	const end = Math.min(text.length, start + 180);
	return `${start > 0 ? "…" : ""}${text.slice(start, end).trim()}${end < text.length ? "…" : ""}`;
}

/**
 * @param {Array<{
 *   slug: string,
 *   title: string,
 *   description: string,
 *   headings: Array<{ text: string }>,
 *   searchSections?: Array<{ heading: string, id: string | null, text: string }>,
 *   searchText?: string,
 *   url: string
 * }>} documents
 */
export function createDocsSearchIndex(documents) {
	const index = new MiniSearch({
		idField: "id",
		fields: ["heading", "text"],
		storeFields: ["slug", "heading", "text", "kind", "sectionId"],
	});

	const records = [];
	const documentsBySlug = new Map(documents.map((document) => [document.slug, document]));
	for (const document of documents) {
		const sections = document.searchSections ?? [{
			heading: document.headings.map((heading) => heading.text).join(" "),
			id: null,
			text: document.searchText ?? "",
		}];
		records.push({
			id: `${document.slug}#metadata`,
			kind: "metadata",
			slug: document.slug,
			heading: document.title,
			text: document.description,
			sectionId: null,
		});
		sections.forEach((section, sectionIndex) => {
			records.push({
				id: `${document.slug}#section-${sectionIndex}`,
				kind: "section",
				slug: document.slug,
				heading: section.heading || document.title,
				text: section.text,
				sectionId: section.id,
			});
		});
	}
	index.addAll(records);

	return {
		/** @param {string} query */
		search(query) {
			const results = index.search(query, { prefix: true, fuzzy: false, combineWith: "AND" });
			const matchedSections = new Set(
				results.filter((result) => result.kind === "section").map((result) => result.slug),
			);
			return results
				.filter((result) => result.kind !== "metadata" || !matchedSections.has(result.slug))
				.map((result) => {
					const document = documentsBySlug.get(result.slug);
					return {
						...result,
						title: document?.title ?? result.heading,
						description: document?.description ?? "",
						url: result.kind === "section" && result.sectionId
							? `${document?.url}#${result.sectionId}`
							: document?.url ?? "",
						excerpt: createExcerpt(result.text || document?.description || result.heading, query),
					};
				});
		},
	};
}
