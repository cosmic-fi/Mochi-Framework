---
title: CLI
description: Check, build, watch, serve, and initialize Mochi projects.
category: Core
order: 2
---

# CLI

`mochi` is the only Mochi executable.

| Command | Job |
| --- | --- |
| `mochi init -y` | Create a complete project |
| `mochi check` | Report project and source diagnostics |
| `mochi build` | Create deterministic build output and UI modules |
| `mochi watch` | Rebuild when project sources change |
| `mochi serve` | Start the protocol-v2 sync server |
| `mochi serve --live` | Start the server and open its local browser preview (manifest projects only) |

The CLI detects a `mochi.project.json` automatically. With `--live`, the
manifest project's browser preview opens at
`http://127.0.0.1:34900/preview` after the server starts. Ordinary
`mochi serve` does not open a browser. Legacy UI-only projects use `luml.toml`
and the protocol-v1 server, which does not provide this preview. The Studio
plugin remains available for project sync and its separate preview widget.
