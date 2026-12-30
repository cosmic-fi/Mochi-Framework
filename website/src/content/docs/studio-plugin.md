---
title: Studio Plugin
description: Connect Roblox Studio to the protocol-v2 project server.
category: Core
order: 3
---

# Studio Plugin

Install the [Mochi Sync plugin from the Roblox Creator Store](https://create.roblox.com/store/asset/71019578641454/Mochi-Sync).
It is the primary installation method.

To install or refresh it from source instead:

1. In Studio settings, enable **Plugin Debugging Enabled**.
2. Add a temporary `Script` under `ServerStorage` and paste in
   `plugin/src/Plugin.server.luau` from the checkout.
3. Select that script and choose **Plugins > Save as Local Plugin**.
4. Remove the temporary script, then open the Mochi toolbar button.

In the Mochi project directory, run `mochi serve` and click **Connect** in the
plugin. Studio may ask for HTTP and script-writing permissions.

The plugin:

- Polls once per second.
- Refuses protocol mismatches.
- Validates the complete snapshot before applying it.
- Changes or deletes only `MochiManaged` instances owned by the matching `MochiProjectId`.
- Records apply and stale cleanup in one Studio undo recording.

Studio script-writing permission failures are reported in the plugin status UI.
