import { existsSync, readdirSync, readFileSync } from "node:fs";
import path from "node:path";
import matter from "gray-matter";
import { renderMarkdownSync } from "./render-markdown.js";
import { buildNavigation } from "./navigation.js";

function docsDirectory() {
	const local = path.resolve(process.cwd(), "src/content/docs");
	if (existsSync(local)) return local;
	return path.resolve(process.cwd(), "website/src/content/docs");
}

/** @param {string} relativePath */
function slugFromFile(relativePath) {
	return relativePath
		.replace(/\.md$/i, "")
		.replaceAll("\\", "/")
		.split("/")
		.map((segment) => segment.trim().toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, ""))
		.filter(Boolean)
		.join("/");
}

/** @param {string} relativePath */
function titleFromFilename(relativePath) {
	const filename = path.basename(relativePath, path.extname(relativePath));
	return filename
		.replace(/[-_]+/g, " ")
		.replace(/\b\w/g, (character) => character.toUpperCase());
}

/** @param {string} relativePath */
function categoryFromSlug(relativePath) {
	const parts = relativePath.replaceAll("\\", "/").split("/");
	if (parts[0] === "languages") return "Languages";
	if (parts[0] === "reference") return "Reference";
	if (parts.length > 1) return "Core";
	return "Getting Started";
}

/** @param {string} directory @param {string} prefix @returns {string[]} */
function discoverFiles(directory, prefix = "") {
	const files = [];
	for (const entry of readdirSync(directory, { withFileTypes: true })) {
		const relative = prefix ? `${prefix}/${entry.name}` : entry.name;
		if (entry.isDirectory()) files.push(...discoverFiles(path.join(directory, entry.name), relative));
		else if (entry.isFile() && entry.name.endsWith(".md")) files.push(relative);
	}
	return files;
}

/** @param {string} html */
function plainText(html) {
	return html
		.replace(/<[^>]+>/g, " ")
		.replace(/&(#x[\da-f]+|#\d+|amp|lt|gt|quot|#39);/gi, (entity, value) => {
			if (value.toLowerCase() === "amp") return "&";
			if (value.toLowerCase() === "lt") return "<";
			if (value.toLowerCase() === "gt") return ">";
			if (value.toLowerCase() === "quot") return '"';
			if (value === "#39") return "'";
			const codePoint = value[1].toLowerCase() === "x"
				? Number.parseInt(value.slice(2), 16)
				: Number.parseInt(value.slice(1), 10);
			return Number.isFinite(codePoint) ? String.fromCodePoint(codePoint) : entity;
		})
		.replace(/\s+/g, " ")
		.trim();
}

/**
 * @param {string} html
 * @param {Array<{level:number,id:string,text:string}>} headings
 * @returns {Array<{heading:string,id:string|null,text:string}>}
 */
function buildSearchSections(html, headings) {
	const headingElements = [...html.matchAll(/<h([1-6])[^>]*\bid="([^"]+)"[^>]*>([\s\S]*?)<\/h\1>/g)];
	const sections = [];
	const firstHeading = headingElements[0];
	if (!firstHeading || firstHeading.index > 0) {
		const text = plainText(html.slice(0, firstHeading?.index));
		if (text) sections.push({ heading: "", id: null, text });
	}

	for (let index = 0; index < headingElements.length; index += 1) {
		const match = headingElements[index];
		const next = headingElements[index + 1];
		const heading = headings.find((item) => item.id === match[2]);
		sections.push({
			heading: heading?.text ?? plainText(match[3]),
			id: match[2],
			text: plainText(html.slice(match.index, next?.index ?? html.length)),
		});
	}

	if (sections.length === 0) sections.push({ heading: "", id: null, text: plainText(html) });
	return sections;
}

function buildRegistry() {
	const directory = docsDirectory();
	if (!existsSync(directory)) return [];

	return discoverFiles(directory).map((relativePath) => {
		const source = readFileSync(path.join(directory, relativePath.replaceAll("/", path.sep)), "utf8");
		const parsed = matter(source);
		const slug = slugFromFile(relativePath);
		const title = typeof parsed.data.title === "string" && parsed.data.title.trim() ? parsed.data.title.trim() : titleFromFilename(relativePath);
		const description = typeof parsed.data.description === "string" && parsed.data.description.trim()
			? parsed.data.description.trim()
			: `Learn about ${title} in Mochi.`;
		const category = typeof parsed.data.category === "string" && parsed.data.category.trim()
			? parsed.data.category.trim()
			: categoryFromSlug(relativePath);
		const order = Number.isFinite(parsed.data.order) ? parsed.data.order : 100;
		const draft = parsed.data.draft === true;
		const hidden = parsed.data.hidden === true;
		const rendered = renderMarkdownSync(parsed.content, slug);
		const searchSections = buildSearchSections(rendered.html, rendered.headings);

		return {
			slug,
			url: `/docs/${slug}`,
			title,
			description,
			category,
			order,
			draft,
			hidden,
			html: rendered.html,
			headings: rendered.headings,
			searchSections,
			searchText: `${title} ${description} ${searchSections.map((section) => section.text).join(" ")}`.trim(),
		};
	});
}

const documents = buildRegistry();
const publishedDocuments = documents.filter((document) => !document.draft && !document.hidden);

export function getDocuments() {
	return publishedDocuments;
}

/** @param {unknown} slug */
export function getDocumentBySlug(slug) {
	if (typeof slug !== "string" || !/^[-a-z0-9/]+$/.test(slug) || slug.includes("..")) return undefined;
	return publishedDocuments.find((document) => document.slug === slug);
}

export function getNavigation() {
	return buildNavigation(publishedDocuments);
}
