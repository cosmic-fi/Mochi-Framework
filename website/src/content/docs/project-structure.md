---
title: Project Structure
description: Understand manifests, mapped directories, and generated output.
category: Getting Started
order: 4
---

# Project Structure

`mochi.project.json` defines a Mochi project:

```json
{
  "id": "00000000-0000-4000-8000-000000000000",
  "name": "Example",
  "uiTarget": "ReplicatedStorage/MochiUI",
  "tree": {
    "$className": "DataModel"
  }
}
```

Use a real UUID for `id`. The service-oriented `$tree` model controls the Roblox hierarchy. Source directories can map Luau files and UI sources beneath explicit service paths.

## Source mappings

- `.luau` maps to `ModuleScript`.
- `.server.luau` maps to `Script`.
- `.client.luau` maps to `LocalScript`.
- `.luml` and `.luss` compile into UI modules beneath `uiTarget`.
