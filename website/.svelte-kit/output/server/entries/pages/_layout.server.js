import { n as getDocuments } from "../../chunks/registry.js";
// src/routes/+layout.server.js
var prerender = true;
function load() {
	return { documents: getDocuments() };
}
export { load, prerender };

//# sourceMappingURL=_layout.server.js.map