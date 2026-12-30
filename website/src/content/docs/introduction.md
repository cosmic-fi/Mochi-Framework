---
title: Introduction
description: Learn how the Mochi file-driven UI framework builds Roblox interfaces.
category: Getting Started
order: 1
---

# Introduction

Mochi is a file-driven UI framework for Roblox. Describe interfaces in
`.luml`, style them with `.luss`, compile them into Luau modules, and mount them
with the Mochi runtime. The published npm package also includes a CLI for
organizing Roblox projects and syncing them into Studio.

## What Mochi provides

- A manifest-based project model for a complete Roblox hierarchy.
- A strict `.luml` markup language for UI trees.
- Linked `.luss` styles for Roblox UI surfaces.
- A generated Luau runtime API for mounting and destroying UI modules.
- A protocol-v2 Studio plugin for managed project synchronization.

Mochi does not use Rojo. Files remain the source of truth, and Studio sync is one-way.

## Where to start

Install the CLI, create or open a Mochi project, then run `mochi build` or `mochi serve` from the project directory.
