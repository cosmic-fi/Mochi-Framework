export const manifest = (() => {
function __memo(fn) {
	let value;
	return () => value ??= (value = fn());
}

return {
	app_dir: "_app",
	app_path: "_app",
	assets: new Set(["favicon.ico","hero-bg.avif","logo.png","robots.txt"]),
	mime_types: {".ico":"image/x-icon",".avif":"image/avif",".png":"image/png",".txt":"text/plain"},
	client: {start:"_app/immutable/entry/start.BR6fS7q6.js",app:"_app/immutable/entry/app.BXQ0jqX4.js",imports:["_app/immutable/entry/start.BR6fS7q6.js","_app/immutable/entry/payload.DSmR2FwN.js","_app/immutable/chunks/Tajvzt7p.js","_app/immutable/chunks/B18yZ0gC.js","_app/immutable/chunks/Bv56k4yy.js","_app/immutable/chunks/2YAjq4Yd.js","_app/immutable/chunks/C1hcKaE8.js","_app/immutable/entry/app.BXQ0jqX4.js"],stylesheets:[],fonts:[],uses_env_dynamic_public:false},
	
	nodes: [
		__memo(() => import('./nodes/0.js')),
		__memo(() => import('./nodes/1.js')),
		__memo(() => import('./nodes/2.js')),
		__memo(() => import('./nodes/3.js')),
		__memo(() => import('./nodes/4.js'))
	],
	remotes: {
		
	},
	routes: [
		{
			id: "/",
			pattern: /^\/$/,
			params: [],
			page: { layouts: [0,], errors: [1,], leaf: 2 },
			endpoint: null
		},
		{
			id: "/docs",
			pattern: /^\/docs\/?$/,
			params: [],
			page: { layouts: [0,], errors: [1,], leaf: 3 },
			endpoint: null
		},
		{
			id: "/docs/[...slug]",
			pattern: /^\/docs(?:\/([^]*))?\/?$/,
			params: [{"name":"slug","optional":false,"rest":true,"chained":true}],
			page: { layouts: [0,], errors: [1,], leaf: 4 },
			endpoint: null
		},
		{
			id: "/sitemap.xml",
			pattern: /^\/sitemap\.xml\/?$/,
			params: [],
			page: null,
			endpoint: __memo(() => import('./entries/endpoints/sitemap.xml/_server.js'))
		}
	],
	prerendered_routes: new Set([]),
	matchers: async () => {
		return {};
	},
	server_assets: {}
}
})();
