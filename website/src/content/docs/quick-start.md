---
title: Quick Start
description: Create a project and start the protocol-v2 sync server.
category: Getting Started
order: 3
---

# Quick Start

Install the published [Mochi CLI](./installation) first.

Create a full project in the current directory:

```powershell
mochi init -y
```

Inspect and build the project:

```powershell
mochi check
mochi build
```

Serve the project for Roblox Studio:

```powershell
mochi serve
```

The project server listens on `127.0.0.1:34900` and serves protocol v2 at `/v2/sync`.
On Windows PowerShell, use the `mochi.cmd` shim if script execution policy
blocks the `mochi` command.
