function getImportedComponents(source) {
	const withoutComments = source.replace(/<!--[\s\S]*?-->/g, "");
	const components = new Map();

	for (const match of withoutComments.matchAll(/<import\b([^>]*)>/g)) {
		const attributes = match[1];
		const name = readAttribute(attributes, "name");
		const from = readAttribute(attributes, "from");
		if (!name || !/^[A-Z]\w*$/.test(name) || !from?.trim() || components.has(name)) continue;
		components.set(name, { name, from });
	}

	return [...components.values()];
}

function readAttribute(attributes, name) {
	const match = attributes.match(new RegExp(`(?:^|\\s)${name}\\s*=\\s*(["'])(.*?)\\1`));
	return match?.[2];
}

module.exports = { getImportedComponents };
