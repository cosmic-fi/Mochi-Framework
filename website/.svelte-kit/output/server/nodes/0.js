import * as server from '../entries/pages/_layout.server.js';

export const index = 0;
let component_cache;
export const component = async () => component_cache ??= (await import('../entries/pages/_layout.svelte.js')).default;
export { server };
export const server_id = "src/routes/+layout.server.js";
export const imports = ["_app/immutable/nodes/0.CqBRZrkF.js","_app/immutable/chunks/2YAjq4Yd.js","_app/immutable/chunks/I4-hIwZ6.js","_app/immutable/chunks/t-g699B0.js","_app/immutable/chunks/Bv56k4yy.js","_app/immutable/entry/payload.DSmR2FwN.js","_app/immutable/chunks/C1hcKaE8.js"];
export const stylesheets = ["_app/immutable/assets/0.B15rx98T.css"];
export const fonts = [];
