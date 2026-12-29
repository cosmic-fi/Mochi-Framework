// src/lib/docs/navigation.js
/** @param {Array<{slug:string,url:string,title:string,category:string,draft:boolean,hidden:boolean,order:number}>} documents */
function buildNavigation(documents) {
	/** @type {Map<string, { title: string, order: number, articles: Array<{slug:string, url:string, title:string, order:number}> }>} */
	const categories = /* @__PURE__ */ new Map();
	for (const document of documents) {
		if (document.draft || document.hidden) continue;
		const category = document.category || "Documentation";
		if (!categories.has(category)) categories.set(category, {
			title: category,
			order: 100,
			articles: []
		});
		const entry = categories.get(category);
		if (entry) entry.articles.push(document);
	}
	const preferredCategories = [
		"Start here",
		"Author UI",
		"Project & Studio",
		"Reference"
	];
	/** @type {Record<string, string>} */
	const categoryLabels = {
		"Getting Started": "Start here",
		"Languages": "Author UI",
		"Core": "Project & Studio"
	};
	return [...categories.values()].map((category) => ({
		...category,
		title: categoryLabels[category.title] ?? category.title,
		order: preferredCategories.indexOf(categoryLabels[category.title] ?? category.title) >= 0 ? preferredCategories.indexOf(categoryLabels[category.title] ?? category.title) : 100,
		articles: category.articles.sort((a, b) => a.order - b.order || a.title.localeCompare(b.title))
	})).sort((a, b) => a.order - b.order || a.title.localeCompare(b.title));
}
/** @param {Array<{title:string, articles:Array<{slug:string, title:string}>}>} navigation @param {string} slug */
function getAdjacentDocuments(navigation, slug) {
	const articles = navigation.flatMap((category) => category.articles);
	const index = articles.findIndex((article) => article.slug === slug);
	return {
		previous: index > 0 ? articles[index - 1] : null,
		next: index >= 0 && index + 1 < articles.length ? articles[index + 1] : null
	};
}
export { getAdjacentDocuments as n, buildNavigation as t };

//# sourceMappingURL=navigation.js.map