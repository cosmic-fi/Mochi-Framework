---
title: Legacy Projects
description: Understand the legacy UI-only protocol-v1 mode.
category: Core
order: 4
---

# Legacy Projects

A directory with `luml.toml` and no `mochi.project.json` uses legacy protocol-v1 mode.

Legacy mode requires the matching v1 Studio plugin. The current protocol-v2 plugin does not replace the legacy plugin.

A directory containing both project formats is invalid. Mochi reports it as an ambiguous mode instead of selecting one silently.
