/**
 * @author Cosmic-fi
 * @file src/server/project-server.ts
 * @module Mochi Project Server
 * @description Project Server implementation for the Mochi Framework.
 * @license MIT
 */

import { createServer, type IncomingMessage, type Server, type ServerResponse } from "node:http";
import { randomUUID } from "node:crypto";
import { readFile } from "node:fs/promises";

import { resolveMochiProject, resolveMochiProjectPreview, type ProjectSnapshot } from "../project-resolver.ts";
import type { ProjectDiagnostic } from "../project-manifest.ts";
import type { PreviewUi } from "../preview/model.ts";

export interface ProjectSyncServerOptions {
	projectRoot: string;
	enableBrowserPreview?: boolean;
	/** Replaceable so tests do not call Roblox. */
	fetchThumbnail?: typeof fetch;
}

interface ProjectSyncDiagnostic {
	file: string;
	line: number;
	column: number;
	message: string;
	suggestedFix: string;
}

interface ProjectSyncResponse {
	protocol: 2;
	revision: number;
	changed: boolean;
	projectId: string | null;
	projectName: string | null;
	nodes: ProjectSnapshot["nodes"];
	diagnostics: ProjectSyncDiagnostic[];
}

interface ProjectPreviewResponse {
	previewProtocol: 2;
	revision: number;
	changed: boolean;
	serverSessionId?: string;
	projectId: string | null;
	projectName: string | null;
	uis: PreviewUi[];
	diagnostics: ProjectSyncDiagnostic[];
}

const BROWSER_PREVIEW_ASSETS = new Map([
	["/preview", { fileName: "index.html", contentType: "text/html; charset=utf-8" }],
	["/preview/preview.css", { fileName: "preview.css", contentType: "text/css; charset=utf-8" }],
	["/preview/preview.js", { fileName: "preview.js", contentType: "text/javascript; charset=utf-8" }],
	["/preview/renderer.js", { fileName: "renderer.js", contentType: "text/javascript; charset=utf-8" }],
	["/preview/mochi-logo.png", { fileName: "mochi-logo.png", contentType: "image/png" }],
	["/preview/favicon.ico", { fileName: "favicon.ico", contentType: "image/x-icon" }],
]);

/**
 * Resolves a Roblox asset identifier to its public thumbnail URL.
 *
 * @param assetId - Numeric Roblox asset identifier.
 * @param fetchThumbnail - Fetch implementation used to retrieve thumbnail metadata.
 * @returns CDN image URL when thumbnail lookup succeeds.
 */
async function thumbnailUrl(assetId: string, fetchThumbnail: typeof fetch): Promise<string | undefined> {
	try {
		const response = await fetchThumbnail(
			`https://thumbnails.roblox.com/v1/assets?assetIds=${assetId}&size=420x420&format=Png`,
			{ signal: AbortSignal.timeout(8000) },
		);
		if (!response.ok) return undefined;
		const body = await response.json() as { data?: Array<{ state?: string; imageUrl?: string }> };
		const image = body.data?.[0];
		if (image?.state !== "Completed" || !image.imageUrl) return undefined;
		const url = new URL(image.imageUrl);
		return url.protocol === "https:" && url.hostname.endsWith(".rbxcdn.com") ? url.href : undefined;
	} catch {
		return undefined;
	}
}

export function createProjectSyncServer(options: ProjectSyncServerOptions): Server {
	let revision = 0;
	let lastGoodSnapshot: ProjectSnapshot | undefined;
	let lastGoodSignature: string | undefined;
	let previewRevision = 0;
	const serverSessionId = randomUUID();
	let lastGoodPreview: { projectId: string; projectName: string; uis: PreviewUi[] } | undefined;
	let lastGoodPreviewSignature: string | undefined;
	let responseQueue = Promise.resolve();

	const thumbnails = new Map<string, string>();

	async function respondWithImage(assetId: string, response: ServerResponse): Promise<void> {
		const location = thumbnails.get(assetId)
			?? await thumbnailUrl(assetId, options.fetchThumbnail ?? fetch);
		if (!location) {
			sendJson(response, 404, { error: "Roblox has no public image for this asset." });
			return;
		}
		thumbnails.set(assetId, location);
		response.statusCode = 302;
		response.setHeader("Location", location);
		response.end();
	}

	return createServer((request, response) => {
		const imageId = options.enableBrowserPreview && request.method === "GET" && !request.headers.origin
			? /^\/v2\/preview-image\?id=([1-9]\d{0,19})$/.exec(request.url ?? "")?.[1]
			: undefined;
		if (imageId) {
			void respondWithImage(imageId, response);
			return;
		}
		responseQueue = responseQueue.then(
			() => respond(request, response),
		).catch((error: unknown) => {
			console.error(`Mochi project sync server error: ${error instanceof Error ? error.message : String(error)}`);
			sendJson(response, 500, { error: "Unable to resolve the current Mochi project." });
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
		const previewAsset = options.enableBrowserPreview
			? BROWSER_PREVIEW_ASSETS.get(url.pathname)
			: undefined;
		if (previewAsset) {
			const asset = await readFile(new URL(`../preview/web/${previewAsset.fileName}`, import.meta.url));
			response.statusCode = 200;
			response.setHeader("Content-Type", previewAsset.contentType);
			response.setHeader("Cache-Control", "no-store");
			response.end(asset);
			return;
		}
		if (url.pathname !== "/v2/sync" && url.pathname !== "/v2/preview") {
			sendJson(response, 404, { error: "Not found." });
			return;
		}
		const revisionValue = url.searchParams.get("revision");
		if (!revisionValue || !/^(0|[1-9]\d*)$/.test(revisionValue)
			|| !Number.isSafeInteger(Number(revisionValue))) {
			sendJson(response, 400, { error: "revision must be a non-negative safe integer." });
			return;
		}

		if (url.pathname === "/v2/preview") {
			const resolution = await resolveMochiProjectPreview(options.projectRoot);
			if (resolution.snapshot) {
				const preview = {
					projectId: resolution.snapshot.projectId,
					projectName: resolution.snapshot.projectName,
					uis: resolution.uis,
				};
				const signature = JSON.stringify(preview);
				if (signature !== lastGoodPreviewSignature) {
					previewRevision += 1;
					lastGoodPreviewSignature = signature;
					lastGoodPreview = preview;
				}
			}

			const changed = Number(revisionValue) !== previewRevision
				|| (url.searchParams.has("serverSessionId")
					&& url.searchParams.get("serverSessionId") !== serverSessionId);
			const previewPayload: ProjectPreviewResponse = {
				previewProtocol: 2,
				revision: previewRevision,
				changed,
				projectId: lastGoodPreview?.projectId ?? null,
				projectName: lastGoodPreview?.projectName ?? null,
				uis: changed ? lastGoodPreview?.uis ?? [] : [],
				diagnostics: resolution.diagnostics.map(toSyncDiagnostic),
			};
			if (url.searchParams.has("serverSessionId")) {
				previewPayload.serverSessionId = serverSessionId;
			}
			sendJson(response, 200, previewPayload);
			return;
		}

		const resolution = await resolveMochiProject(options.projectRoot);
		const diagnostics = resolution.diagnostics.map(toSyncDiagnostic);
		if (resolution.snapshot) {
			const signature = JSON.stringify(resolution.snapshot);
			if (signature !== lastGoodSignature) {
				revision += 1;
				lastGoodSignature = signature;
				lastGoodSnapshot = resolution.snapshot;
			}
		}

		const changed = Number(revisionValue) !== revision;
		const payload: ProjectSyncResponse = {
			protocol: 2,
			revision,
			changed,
			projectId: lastGoodSnapshot?.projectId ?? null,
			projectName: lastGoodSnapshot?.projectName ?? null,
			nodes: changed ? lastGoodSnapshot?.nodes ?? [] : [],
			diagnostics,
		};
		sendJson(response, 200, payload);
	}
}

function toSyncDiagnostic(diagnostic: ProjectDiagnostic): ProjectSyncDiagnostic {
	return {
		file: diagnostic.file,
		line: diagnostic.position.line,
		column: diagnostic.position.column,
		message: diagnostic.message,
		suggestedFix: diagnostic.suggestedFix,
	};
}

function sendJson(response: ServerResponse, status: number, body: object): void {
	response.statusCode = status;
	response.setHeader("Content-Type", "application/json; charset=utf-8");
	response.setHeader("Cache-Control", "no-store");
	response.end(JSON.stringify(body));
}
