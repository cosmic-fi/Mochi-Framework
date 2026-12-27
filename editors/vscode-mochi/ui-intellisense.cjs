const HANDLE_MEMBERS = {
	templates: { name: "templates", type: "TemplateCollection" },
	getByClass: { name: "getByClass", type: "(className: string) -> {Instance}" },
	destroy: { name: "destroy", type: "() -> ()" },
};

function getMochiMemberContext(source, offset, catalog) {
	const prefix = stripLineComments(source.slice(0, offset));
	const templateCompletion = prefix.match(/\b([A-Za-z_]\w*)\.templates\.$/);
	const templateMember = prefix.match(/\b([A-Za-z_]\w*)\.templates\.([A-Za-z_]\w*)$/);
	const fieldCompletion = prefix.match(/\b([A-Za-z_]\w*)\.$/);
	const fieldMember = prefix.match(/\b([A-Za-z_]\w*)\.([A-Za-z_]\w*)$/);
	const access = templateCompletion
		? { variable: templateCompletion[1], section: "templates", name: undefined }
		: templateMember
			? { variable: templateMember[1], section: "templates", name: templateMember[2] }
			: fieldCompletion
				? { variable: fieldCompletion[1], section: "fields", name: undefined }
				: fieldMember
					? { variable: fieldMember[1], section: "fields", name: fieldMember[2] }
					: undefined;
	if (!access) return undefined;

	const module = findMountedModule(source.slice(0, offset), access.variable, catalog);
	if (!module) return undefined;
	if (access.name === undefined) {
		return { variable: access.variable, module, section: access.section, member: undefined };
	}

	const member = access.section === "templates"
		? module.templates.includes(access.name)
			? { name: access.name, type: "template" }
			: undefined
		: module.fields.find((field) => field.name === access.name) ?? HANDLE_MEMBERS[access.name];
	if (!member) return undefined;
	return { variable: access.variable, module, section: access.section, member };
}

function findMountedModule(source, variable, catalog) {
	const assignments = /\blocal\s+([A-Za-z_]\w*)\s*=\s*([^\r\n;]+)/g;
	let initializer;
	for (const match of stripLineComments(source).matchAll(assignments)) {
		if (match[1] === variable) initializer = match[2].trim();
	}
	const mounted = initializer?.match(/^mount\(\s*(["'])([A-Za-z_]\w*)\1\s*\)$/);
	if (!mounted) return undefined;
	return catalog.modules.find((module) => module.name === mounted[2]);
}

function stripLineComments(source) {
	return source.replace(/--[^\r\n]*/g, (comment) =>
		comment.replace(/[^\r\n]/g, " "),
	);
}

module.exports = { getMochiMemberContext };
