import * as server from '../entries/pages/_layout.server.js';

export const index = 0;
let component_cache;
export const component = async () => component_cache ??= (await import('../entries/pages/_layout.svelte.js')).default;
export { server };
export const server_id = "src/routes/+layout.server.js";
export const imports = ["_app/immutable/nodes/0.Ni4hyqJ5.js","_app/immutable/chunks/CYlm6G_z.js","_app/immutable/entry/payload.DSmR2FwN.js","_app/immutable/chunks/B057YSfD.js","_app/immutable/chunks/CuOpLrLL.js"];
export const stylesheets = ["_app/immutable/assets/0.BneEcFg3.css"];
export const fonts = [];
