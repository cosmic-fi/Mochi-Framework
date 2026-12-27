function stripComments(source) {
	return source.replace(/\/\*[\s\S]*?\*\//g, (comment) => comment.replace(/[^\r\n]/g, " "));
}

function getKeyframeNames(source) {
	const names = new Set();
	for (const match of stripComments(source).matchAll(/@keyframes\s+([\w-]+)\s*\{/g)) {
		names.add(match[1]);
	}
	return [...names];
}

function getPropertyInfo(reference, property, insideKeyframes) {
	return insideKeyframes
		? reference.animationProperties?.[property] ?? null
		: reference.lussProperties?.[property] ?? null;
}

function isInsideKeyframes(source, offset) {
	const prefix = stripComments(source).slice(0, offset);
	const matches = [...prefix.matchAll(/@keyframes\s+[\w-]+\s*\{/g)];
	const latest = matches.at(-1);
	if (!latest) return false;

	const start = latest.index + latest[0].lastIndexOf("{");
	let depth = 0;
	for (let index = start; index < prefix.length; index += 1) {
		if (prefix[index] === "{") depth += 1;
		else if (prefix[index] === "}") {
			depth -= 1;
			if (depth === 0) return false;
		}
	}
	return depth > 0;
}

module.exports = { getKeyframeNames, getPropertyInfo, isInsideKeyframes };
