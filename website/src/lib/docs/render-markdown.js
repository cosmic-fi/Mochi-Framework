import { codeToHtml } from "shiki";
import { unified } from "unified";
import remarkParse from "remark-parse";
import remarkGfm from "remark-gfm";
import remarkRehype from "remark-rehype";
import rehypeSlug from "rehype-slug";
import rehypeAutolinkHeadings from "rehype-autolink-headings";
import rehypeSanitize from "rehype-sanitize";
import rehypeStringify from "rehype-stringify";
import { mapMarkdownImageUrl } from "./markdown-assets.js";

function createProcessor() {
	return unified()
		.use(remarkParse)
		.use(remarkGfm)
		.use(remarkRehype, { allowDangerousHtml: false })
		.use(rehypeSlug)
		.use(rehypeAutolinkHeadings, { behavior: "wrap", properties: { className: ["heading-link"] } })
		.use(rehypeSanitize)
		.use(rehypeStringify);
}

/** @param {string} value */
function decodeHtml(value) {
	return value
		.replaceAll("&amp;", "&")
		.replaceAll("&lt;", "<")
		.replaceAll("&gt;", ">")
		.replaceAll("&quot;", '"')
		.replaceAll("&#39;", "'");
}

/** @param {string} markdown @param {string} slug */
export function renderMarkdownSync(markdown, slug = "") {
	const processor = createProcessor();
	let html = String(processor.processSync(markdown));
	html = html.replaceAll('id="user-content-', 'id="');

	html = html.replace(/<img([^>]*?)src="([^"]+)"/g, (_match, attributes, source) => {
		return `<img${attributes}src="${mapMarkdownImageUrl(source, slug)}"`;
	});

	const headings = [...html.matchAll(/<h([1-6])[^>]*\bid="([^"]+)"[^>]*>([\s\S]*?)<\/h\1>/g)].map((match) => ({
		level: Number(match[1]),
		id: match[2],
		text: match[3].replace(/<[^>]+>/g, "").trim(),
	}));

	return { html, headings };
}

/** @param {string} markdown @param {string} slug */
export async function renderMarkdown(markdown, slug = "") {
	const rendered = renderMarkdownSync(markdown, slug);
	const matches = [...rendered.html.matchAll(/<pre><code class="language-([^"]+)">([\s\S]*?)<\/code><\/pre>/g)];
	const replacements = await Promise.all(matches.map(async (match) => {
		const [, language, encodedCode] = match;
		const code = decodeHtml(encodedCode).replace(/\n$/, "");
		const normalizedLanguage = language === "luau" ? "lua" : language === "luml" || language === "luss" ? "text" : language;
		return codeToHtml(code, {
			lang: normalizedLanguage,
			theme: "github-dark",
		});
	}));

	let html = rendered.html;
	for (let index = 0; index < matches.length; index += 1) {
		html = html.replace(matches[index][0], replacements[index]);
	}

	return { html, headings: rendered.headings };
}
