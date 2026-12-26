import { readdir, readFile, writeFile } from "node:fs/promises";
import path from "node:path";

const declarationRoot = path.resolve("dist");
await rewriteDirectory(declarationRoot);

async function rewriteDirectory(directory) {
	for (const entry of await readdir(directory, { withFileTypes: true })) {
		const entryPath = path.join(directory, entry.name);
		if (entry.isDirectory()) {
			await rewriteDirectory(entryPath);
			continue;
		}
		if (!entry.isFile() || !entry.name.endsWith(".d.ts")) continue;

		const source = await readFile(entryPath, "utf8");
		const rewritten = source.replace(/\.ts(?=["'])/g, ".js");
		if (rewritten !== source) await writeFile(entryPath, rewritten, "utf8");
	}
}
