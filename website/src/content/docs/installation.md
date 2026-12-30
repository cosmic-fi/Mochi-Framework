---
title: Installation
description: Install the published Mochi Roblox UI framework and CLI from npm.
category: Getting Started
order: 2
---

# Installation

The current published npm package version is `0.1.0`. Install
[`mochi-roblox-ui`](https://www.npmjs.com/package/mochi-roblox-ui), which
requires Node.js 24 or newer.

## Install the CLI globally

Install the package globally to use the `mochi` command from any project:

```sh
npm install --global mochi-roblox-ui
mochi --help
```

On Windows PowerShell, if script execution policy blocks `mochi`, run
`mochi.cmd` instead.

## Install it in a project

```sh
npm install mochi-roblox-ui
npx mochi --help
```

The package also exports the TypeScript/JavaScript compiler and project APIs.
When the package is installed locally, its `mochi` binary is available to npm
scripts.

## Use a source checkout

For development against Mochi itself, build and link the checkout:

```powershell
npm.cmd install
npm.cmd run build
npm.cmd link
```
