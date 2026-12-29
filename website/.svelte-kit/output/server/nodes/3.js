import * as server from '../entries/pages/docs/_page.server.js';

export const index = 3;
let component_cache;
export const component = async () => component_cache ??= (await import('../entries/pages/docs/_page.svelte.js')).default;
export { server };
export const server_id = "src/routes/docs/+page.server.js";
export const imports = ["_app/immutable/nodes/3.Bal9SBhY.js","_app/immutable/chunks/B4M3L4J1.js","_app/immutable/chunks/CYlm6G_z.js","_app/immutable/entry/payload.DSmR2FwN.js","_app/immutable/chunks/CWmC4aRa.js","_app/immutable/chunks/CuOpLrLL.js","_app/immutable/chunks/CSVB8Iay.js","_app/immutable/chunks/B057YSfD.js"];
export const stylesheets = ["_app/immutable/assets/Brand.4Xk3IpY1.css","_app/immutable/assets/SiteFooter.CP2azsjt.css","_app/immutable/assets/_page.CDlfOEMo.css"];
export const fonts = [];
