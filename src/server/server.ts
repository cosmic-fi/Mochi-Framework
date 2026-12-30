/**
 * @author Cosmic-fi
 * @file src/server/server.ts
 * @module Mochi Server
 * @description Server implementation for the Mochi Framework.
 * @license MIT
 */

import { createServer, type IncomingMessage, type Server, type ServerResponse } from "node:http";
import { readFile } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath } from "node:url";

import { compileProject, type CompiledFile } from "../compiler.ts";
import type { LumlDiagnostic } from "../parser/markup.ts";

export interface SyncServerOptions {
	inputDir: string;
	target: string;
	runtimePath?: string;
}

interface SyncResponse {
	protocol: 1;
	revision: number;
	changed: boolean;
	target: string;
	files: CompiledFile[];
	diagnostics: SyncDiagnostic[];
}

interface SyncDiagnostic {
	file: string;
	line: number;
	column: number;
	message: string;
}

export function createSyncServer(options: SyncServerOptions): Server {
	let revision = 0;
	let lastGoodFiles: CompiledFile[] = [];
	let lastGoodSignature: string | null = null;
	const runtimePath = path.resolve(
		options.runtimePath ?? fileURLToPath(new URL("../../runtime/MochiRuntime.luau", import.meta.url)),
	);

	return createServer((request, response) => {
		void respond(request, response).catch((error: unknown) => {
			console.error(`Mochi legacy sync server error: ${error instanceof Error ? error.message : String(error)}`);
			sendJson(response, 500, { error: "Unable to compile or load the current Mochi UI project." });
		});
	});

	async function respond(request: IncomingMessage, response: ServerResponse): Promise<void> {
		if (Object.prototype.hasOwnProperty.call(request.headers, "origin")) {
			sendJson(response, 403, { error: "Origin headers are not accepted." });
			return;
		}
		if (request.method !== "GET") {
			sendJson(response, 405, { error: "Only GET is supported." });
			return;
		}

		let url: URL;
		try {
			url = new URL(request.url ?? "/", "http://127.0.0.1");
		} catch {
			sendJson(response, 400, { error: "Malformed request URL." });
			return;
		}
		if (url.pathname !== "/v1/sync") {
			sendJson(response, 404, { error: "Not found." });
			return;
		}
		const revisionValue = url.searchParams.get("revision");
		if (!revisionValue || !/^(0|[1-9]\d*)$/.test(revisionValue) || !Number.isSafeInteger(Number(revisionValue))) {
			sendJson(response, 400, { error: "revision must be a non-negative safe integer." });
			return;
		}

		const compilation = await compileProject(options.inputDir);
		let diagnostics = compilation.diagnostics;
		if (diagnostics.length === 0) {
			const runtimeSource = await readFile(runtimePath, "utf8");
			const files = [
				{ path: "MochiRuntime", source: runtimeSource },
				...compilation.files,
			].sort((left, right) => left.path.localeCompare(right.path));
			const signature = JSON.stringify(files);
			if (signature !== lastGoodSignature) {
				revision += 1;
				lastGoodSignature = signature;
				lastGoodFiles = files;
			}
		}

		const changed = Number(revisionValue) !== revision;
		const syncDiagnostics: SyncDiagnostic[] = diagnostics.map((diagnostic) => ({
			file: diagnostic.file,
			line: diagnostic.position.line,
			column: diagnostic.position.column,
			message: diagnostic.message,
		}));
		const payload: SyncResponse = {
			protocol: 1,
			revision,
			changed,
			target: options.target,
			files: changed ? lastGoodFiles : [],
			diagnostics: syncDiagnostics,
		};
		sendJson(response, 200, payload);
	}
}

function sendJson(response: ServerResponse, status: number, body: object): void {
	response.statusCode = status;
	response.setHeader("Content-Type", "application/json; charset=utf-8");
	response.setHeader("Cache-Control", "no-store");
	response.end(JSON.stringify(body));
}
