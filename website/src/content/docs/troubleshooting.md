---
title: Troubleshooting
description: Diagnose CLI, markup, style, sync, and Studio issues.
category: Core
order: 5
---

# Troubleshooting

## Run a check

Use `mochi check` for project and source diagnostics. Fix the first reported source position before rebuilding.

## Studio cannot sync

Confirm that the project server is running on `127.0.0.1:34900`, Studio is using the protocol-v2 plugin, and script-writing permission is granted.

## Ownership collision

The plugin refuses unmanaged target-name collisions and unsafe stale-parent deletion. Rename or move the unmanaged instance before retrying the snapshot.
