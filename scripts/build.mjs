import { stripTypeScriptTypes } from "node:module";
import { cp, mkdir, readFile, readdir, rm, writeFile } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath } from "node:url";

const repositoryRoot = fileURLToPath(new URL("../", import.meta.url));
const sourceRoot = path.join(repositoryRoot, "src");
const outputRoot = path.join(repositoryRoot, "dist");

await rm(outputRoot, { recursive: true, force: true });
await compileDirectory(sourceRoot, outputRoot);
await cp(path.join(sourceRoot, "preview", "web"), path.join(outputRoot, "preview", "web"), { recursive: true });
console.log(`Built JavaScript package files in ${outputRoot}.`);

async function compileDirectory(sourceDirectory, outputDirectory) {
	await mkdir(outputDirectory, { recursive: true });
	for (const entry of await readdir(sourceDirectory, { withFileTypes: true })) {
		const sourcePath = path.join(sourceDirectory, entry.name);
		if (entry.isDirectory()) {
			await compileDirectory(sourcePath, path.join(outputDirectory, entry.name));
			continue;
		}
		if (!entry.isFile() || !entry.name.endsWith(".ts")) continue;

		const outputName = entry.name.replace(/\.ts$/, ".js");
		const outputPath = path.join(outputDirectory, outputName);
		const source = await readFile(sourcePath, "utf8");
		const stripped = stripTypeScriptTypes(source, { mode: "strip" });
		const javascript = stripped.replace(/\.ts(["'])/g, ".js$1");
		await writeFile(outputPath, javascript, "utf8");
	}
}
