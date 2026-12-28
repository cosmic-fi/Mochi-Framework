import * as server from '../entries/pages/docs/_...slug_/_page.server.js';

export const index = 4;
let component_cache;
export const component = async () => component_cache ??= (await import('../entries/pages/docs/_...slug_/_page.svelte.js')).default;
export { server };
export const server_id = "src/routes/docs/[...slug]/+page.server.js";
export const imports = ["_app/immutable/nodes/4.C-J-16DZ.js","_app/immutable/chunks/2YAjq4Yd.js","_app/immutable/chunks/BeeDAiys.js","_app/immutable/chunks/hEMEaBCd.js","_app/immutable/chunks/t-g699B0.js","_app/immutable/chunks/I4-hIwZ6.js","_app/immutable/chunks/BCsvDSVW.js"];
export const stylesheets = ["_app/immutable/assets/ThemeToggle.Bd_eyJcG.css","_app/immutable/assets/Brand.DX3lxpqD.css","_app/immutable/assets/_page.BDaao9yo.css"];
export const fonts = [];
