---
title: VS Code Extension
description: Install the published Mochi Language extension for Visual Studio Code.
category: Getting Started
order: 4
---

# VS Code Extension

Mochi Language `0.1.0` is published on the Visual Studio Marketplace. It adds
syntax highlighting, completions, formatting, and diagnostics for `.luml` and
`.luss` files.

Install it from the
[Visual Studio Marketplace](https://marketplace.visualstudio.com/items?itemName=Cosmicfi.mochi-lang-tool),
or run:

```sh
code --install-extension Cosmicfi.mochi-lang-tool
```

The extension uses the `mochi` command for diagnostics. Install the CLI if you
have not already:

```sh
npm install --global mochi-roblox-ui
```

Configure `mochi.command` if the CLI is not available as `mochi` on your
`PATH`.

## Develop the extension

1. Open the `editors/vscode-mochi` folder in VS Code.
2. Press **F5** to launch an Extension Development Host with Mochi support.

To package a local VSIX, run `npm install` and `npm run package` from the
extension folder. The generated file is
`mochi-lang-tool-0.1.0.vsix`.

