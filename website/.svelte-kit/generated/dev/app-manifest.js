// empty during dev
export const immutable = [];
export const prerendered = [];

export const assets = [
	{"path":"favicon.ico"},
	{"path":"hero-bg.avif"},
	{"path":"logo.png"},
	{"path":"robots.txt"}
];

export const routes = [
	{"id":"/","page":true,"endpoint":false},
	{"id":"/docs","page":true,"endpoint":false},
	{"id":"/docs/[...slug]","page":true,"endpoint":false},
	{"id":"/downloads","page":true,"endpoint":false},
	{"id":"/sitemap.xml","page":false,"endpoint":true}
];