export const manifest = (() => {
function __memo(fn) {
	let value;
	return () => value ??= (value = fn());
}

return {
	app_dir: "_app",
	app_path: "_app",
	assets: new Set(["favicon.ico","hero-bg.avif","logo.png","robots.txt"]),
	mime_types: {".ico":"image/x-icon",".avif":"image/avif",".png":"image/png",".txt":"text/plain",".json":"application/json",".xml":"text/xml"},
	client: {start:"_app/immutable/entry/start.BR6fS7q6.js",app:"_app/immutable/entry/app.BXQ0jqX4.js",imports:["_app/immutable/entry/start.BR6fS7q6.js","_app/immutable/entry/payload.DSmR2FwN.js","_app/immutable/chunks/Tajvzt7p.js","_app/immutable/chunks/B18yZ0gC.js","_app/immutable/chunks/Bv56k4yy.js","_app/immutable/chunks/2YAjq4Yd.js","_app/immutable/chunks/C1hcKaE8.js","_app/immutable/entry/app.BXQ0jqX4.js"],stylesheets:[],fonts:[],uses_env_dynamic_public:false},
	
	nodes: [
		__memo(() => import('./nodes/0.js')),
		__memo(() => import('./nodes/1.js'))
	],
	remotes: {
		
	},
	routes: [
		
	],
	prerendered_routes: new Set(["/","/__data.json","/docs","/docs/__data.json","/sitemap.xml","/docs/cli","/docs/cli/__data.json","/docs/installation","/docs/installation/__data.json","/docs/introduction","/docs/introduction/__data.json","/docs/languages/luml","/docs/languages/luml/__data.json","/docs/languages/luss","/docs/languages/luss/__data.json","/docs/legacy-projects","/docs/legacy-projects/__data.json","/docs/project-structure","/docs/project-structure/__data.json","/docs/quick-start","/docs/quick-start/__data.json","/docs/reference/luml-attributes","/docs/reference/luml-attributes/__data.json","/docs/reference/luml-elements","/docs/reference/luml-elements/__data.json","/docs/reference/luss-properties","/docs/reference/luss-properties/__data.json","/docs/reference/roblox-ui","/docs/reference/roblox-ui/__data.json","/docs/runtime","/docs/runtime/__data.json","/docs/studio-plugin","/docs/studio-plugin/__data.json","/docs/troubleshooting","/docs/troubleshooting/__data.json","/docs/vscode-extension","/docs/vscode-extension/__data.json"]),
	matchers: async () => {
		return {};
	},
	server_assets: {}
}
})();
