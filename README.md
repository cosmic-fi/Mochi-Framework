# Mochi

Mochi is a Node.js library and CLI for organizing Roblox projects, compiling
strict `.luml` UI markup and `.luss` stylesheets to Luau, and syncing project
files into Roblox Studio through the Mochi Studio plugin. Game logic stays in
plain Luau. Mochi does not use Rojo: its manifest, CLI, and Studio plugin own
the project mapping and sync workflow.

The Node side parses, checks, and compiles source. The Studio plugin applies a
complete protocol-v2 snapshot; it never parses `.luml` or `.luss`.

## Install

Mochi requires Node.js 24 or newer. Install the CLI globally:

```sh
npm install --global mochi-roblox-ui
```

The same package exports the TypeScript/JavaScript compiler and project APIs:

```sh
npm install mochi-roblox-ui
```

```ts
import { compileProject } from "mochi-roblox-ui";

const result = await compileProject("src/UI");
if (result.diagnostics.length > 0) {
  console.error(result.diagnostics);
}
```

## Mochi website

The public marketing and documentation site lives in `website/` as an isolated
SvelteKit project. It uses JavaScript, vanilla CSS, a static adapter, and
Markdown articles under `website/src/content/docs/`.

```powershell
cd website
npm.cmd install
npm.cmd run dev
```

Build and preview the prerendered static site with:

```powershell
cd website
npm.cmd run check
npm.cmd run build
npm.cmd run preview
```

Deploy the contents of `website/build/` to a static host. Public documentation
routes are prerendered automatically.

### Authoring documentation

Add a `.md` file beneath `website/src/content/docs/` to publish it without
creating a Svelte route. Use optional YAML frontmatter:

```md
---
title: Article title
description: A short article summary.
category: Getting Started
order: 1
draft: false
hidden: false
---

# Article title

Article content...
```

Root-relative public images belong under `website/static/images/`. Markdown
image URLs such as `./images/example.png` resolve through the generated article
slug directory to `/images/<article-slug>/example.png`.

## Use from this checkout

To use the current checkout locally, build it and link the package:

```powershell
npm.cmd run build
npm.cmd link
```

PowerShell users should run the generated `.cmd` shim (for example,
`mochi.cmd`) if script execution policy blocks `mochi.ps1`. The package
installs only the `mochi` command; the older `luml` executable alias is no
longer provided. This does not change the `.luml` source extension or
compatibility with existing `luml.toml` UI-only projects.

## Quick start

Create a project in an empty directory:

```powershell
mkdir C:\dev\my-game
cd C:\dev\my-game
mochi.cmd init -y
mochi.cmd check
mochi.cmd build
mochi.cmd serve
```

`mochi init -y` uses the current directory, its directory name as the project
name, `HelloWorld` as the first UI module name, and
`ReplicatedStorage/MochiUI` as the UI target. Initialization creates a
`mochi.project.json` manifest and a simple `src/` tree:

```text
src/
  UI/       index.luml, styl.luss
  Shared/   Config.luau
  Client/   init.client.luau
  Server/   init.server.luau, RoundManager.luau
```

These folders map to Roblox's UI compiler input, `ReplicatedStorage/Shared`,
`StarterPlayer/StarterPlayerScripts`, and `ServerScriptService` respectively.
The starter client requires the generated UI module and mounts it under
`PlayerGui` when the experience runs. Initialization refuses to overwrite
existing project paths.

For interactive setup, run `mochi init` without `-y`. You can also supply
options directly:

```powershell
mochi.cmd init . --project-name MyGame --ui-name Settings --target StarterGui/Settings --yes
```

`mochi serve` serves the current full project snapshot on
`127.0.0.1:34900` using protocol v2. Keep it running while the Studio plugin is
connected. See [plugin/README.md](plugin/README.md) for plugin installation,
permissions, and the manual verification checklist.

## CLI

| Command | Behavior |
| --- | --- |
| `mochi init [directory] [-y|--yes] [--project-name name] [--ui-name name] [--target roblox-path]` | Create a Mochi project |
| `mochi check [project-directory]` | Validate and compile sources without writing generated output |
| `mochi build [project-directory] [output-directory]` | Write a project snapshot and generated UI modules (default output: `out`) |
| `mochi watch [project-directory] [output-directory]` | Build once, then rebuild when mapped `.luau`, `.luml`, `.luss`, or manifest files change |
| `mochi serve [project-directory] [--live]` | Serve project snapshots; `--live` also announces the manifest project's Studio UI preview endpoint |

The CLI detects project mode from the working directory or the optional
project-directory argument. A directory containing both `mochi.project.json`
and `luml.toml` is rejected rather than guessed.

`mochi serve --live` does not open Studio automatically. After it reports the
preview endpoint is ready, open **Mochi Preview** from the Studio plugin toolbar.
The option requires `mochi.project.json`; legacy `luml.toml` projects can still
use `mochi serve` for protocol-v1 sync.

## Project manifest

`mochi.project.json` has four supported fields:

- `id`: stable UUID generated by `mochi init`; retain it when moving or editing
  the project so Studio ownership stays associated with it.
- `name`: non-empty project name.
- `uiTarget`: Roblox path for compiled UI modules. Defaults to
  `ReplicatedStorage/MochiUI`.
- `tree`: the source-to-DataModel mapping. The root is a `DataModel`. Service
  children may map directories with `$path` but cannot have `$properties`;
  ordinary nodes default to `Folder` and can set `$className`, `$path`, and
  `$properties`.

For example:

```json
{
  "id": "d9428888-122b-4b44-9a5e-93e8f63c2b0c",
  "name": "MyGame",
  "uiTarget": "ReplicatedStorage/MochiUI",
  "tree": {
    "$className": "DataModel",
    "ReplicatedStorage": {
      "Shared": { "$path": "src/Shared" }
    },
    "ServerScriptService": { "$path": "src/Server" },
    "StarterGui": { "$path": "src/UI" },
    "StarterPlayer": {
      "StarterPlayerScripts": { "$path": "src/Client" }
    }
  }
}
```

Mapped directory names and files become Roblox instances. A plain `.luau` file
becomes a `ModuleScript`; `.server.luau` becomes a `Script`; and
`.client.luau` becomes a `LocalScript`. Files ending in `.luml` and `.luss`
are compiled on the Node side; generated UI modules are placed under
`uiTarget`. The `StarterPlayerScripts` and `StarterCharacterScripts`
directories under `StarterPlayer` map to Roblox's built-in containers, so
Mochi manages their children without creating or claiming the containers.
Unsupported files, invalid paths, or conflicting mappings are diagnostics
rather than silently ignored input.

`$properties` values may be strings, booleans, finite numbers, or tagged
Roblox values. Supported tags are `Color3`, `Vector2`, `Vector3`, `UDim`,
`UDim2`, and `EnumItem`. Components are explicit; for example:

```json
{
  "$properties": {
    "BackgroundColor3": { "$type": "Color3", "r": 0.1, "g": 0.2, "b": 0.3 },
    "Size": {
      "$type": "UDim2",
      "x": { "scale": 1, "offset": 0 },
      "y": { "scale": 0, "offset": 48 }
    },
    "Font": { "$type": "EnumItem", "enumType": "Font", "name": "Gotham" }
  }
}
```

The parser rejects malformed tagged values and unsupported manifest fields.
Use Roblox property names in `$properties`; properties controlled by Mochi,
such as `Name`, `Parent`, `ClassName`, and script `Source`, cannot be set there.

## UI languages

Supported `.luml` elements:

| Element | Roblox class |
| --- | --- |
| `ui` | `ScreenGui` |
| `frame` | `Frame` |
| `scroll` | `ScrollingFrame` |
| `text` | `TextLabel` |
| `button` | `TextButton` |
| `input` | `TextBox` |
| `image` | `ImageLabel` |
| `link` | Links a `.luss` stylesheet; direct child of `ui` |
| `template` | Defines a reusable factory with exactly one root element |

Every element closes with a matching tag or `/>`. `id` values are unique
Luau identifiers per UI. `class` accepts space-separated CollectionService
tags. Template placeholders such as `{title}` are allowed only inside a
template. A button contains either plain text or child elements, not both.

`.luss` selectors support tags, `.class`, `#id`, descendant and child
combinators, `:hover`, and `:active`. `:root` declares custom properties:

```css
:root {
  --accent: #2563eb;
}

.card {
  width: 100%;
  height: 48px;
  display: flex;
  gap: 8px;
  padding: 12px;
  background: var(--accent);
  border-radius: 8px;
}

.card:hover {
  background: #1d4ed8;
}
```

Supported style properties are `width`, `height`, `min-width`, `max-width`,
`min-height`, `max-height`, `display`, `flex-direction`, `flex-grow`,
`flex-shrink`, `flex-basis`, `align-self`, `order`, `gap`, `justify-content`,
`align-items`, `position`, `left`, `right`, `top`, `bottom`, `margin` and its
four side longhands, `padding` and its four side longhands, `border-radius`,
`border`, `background`, `color`, `font-size`, and `font-family`.

`:root` custom properties such as `--accent` are design tokens. The
`--mochi-*` namespace is reserved for registered extensions; none are
registered yet, so those declarations are diagnosed rather than passed
through.

### Scale-backed dimensions

For LUSS geometry that Roblox represents with `UDim` or `UDim2`, Mochi writes
scale values with zero offsets. A `px` term is converted at runtime to
`px / parentSize` and recalculated when its parent changes size. Percentage
terms remain direct scale fractions, and `calc()` combines both terms. This
conversion is applied to element sizes and positions, flex gaps, margins,
padding, corner radii, and box shadows, including hover and active shadow
rules.

The parent size is taken from the containing `GuiObject`, the current camera
viewport for a `ScreenGui`, `CanvasSize` for a `SurfaceGui`, or
`AbsoluteSize` for other `GuiBase2d` parents such as a `BillboardGui`. This
keeps the authored `px` amount visually consistent; it does not make a
pixel-authored value grow proportionally with the viewport. Use `%` and flex
layout when a value should occupy a changing fraction of its parent. This
does not add breakpoints or switch to a different layout composition on narrow
screens.

These bindings cover UI content under world-space GUIs. The outer `Size` of a
`<billboard>` or `<surface>` is measured in world-GUI terms, so LUSS `px`
lengths are not converted for that container itself.

Properties backed by non-UDim APIs remain in their native units: for example,
`font-size` and `min/max-width` constraints remain pixel-based. Tagged
`UDim`/`UDim2` values in project `$properties` are explicit Roblox values and
are not rewritten by the UI compiler.

LUSS uses `border-box` sizing. An element lays out children only when it uses
`display: flex`; flex defaults to a row, no wrapping, start justification, and
stretch alignment. Each flex container uses a private full-size flow frame;
hidden and absolutely positioned children stay outside that frame. Items
default to order `0`, grow `0`, shrink `1`, and basis `auto`; explicit order is
stable by source order, and flex basis sets the main-axis size before flex
distribution. Flex-item properties and margins require a direct flex parent.
Margin and padding accept non-negative pixel lengths or unitless `0`.
Their one-to-four-value shorthands expand to sides in CSS order. Padding is
emitted as inner `UIPadding`; nonzero item margins use private layout wrappers
that do not receive authored ids, classes, or public handle entries.
Absolute positioning uses `left` or `right` and `top` or `bottom`; Mochi
derives the Roblox anchor point. Use at most one edge per axis; opposing edges
are an error, and an omitted axis starts at its start edge. Right/bottom values
are measured from the corresponding parent edge. `border-radius` takes a
non-negative pixel length or `0`; `border` uses `<px> solid #RRGGBB`.
`display: none` removes an element from flex flow. Dimensions and position
edges use `px`, `%`, or supported `calc()` expressions. Unsupported syntax is
an error, not a fallback. Grid, floats, animations, and logic in markup are
not supported.

`anchor`, `corner-radius`, and `stroke` are unsupported legacy properties.
Use edge-based positioning, `border-radius`, and `border`; Mochi reports a
migration suggestion rather than passing the old names through.

## UI runtime

Compiled UI modules require the sibling `MochiRuntime` module. A client
`LocalScript` requires a generated module and mounts it under the local
player's `PlayerGui` with a no-argument call:

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HelloWorld = require(ReplicatedStorage.MochiUI.HelloWorld)

local ui = HelloWorld.mount()
ui.message.Text = "Hello, world!"
```

The returned UI handle supports lookup by id, `getByClass`, template
factories, and `destroy()`. The starter `src/Client/init.client.luau` demonstrates
this pattern for the selected UI module. Add additional `require` and `mount` calls
there or in another client `LocalScript` for other UIs. The optional
`mount(customParent)` form is available when a UI must be mounted somewhere
other than the local player's `PlayerGui`. A module by itself does not display
anything; mount it to see the UI during Play.

## Studio sync and ownership

Install or refresh the Mochi Studio plugin using
[plugin/README.md](plugin/README.md), start `mochi serve` in the manifest
project, then connect from the **Mochi** toolbar widget. The server listens
only on loopback and rejects requests carrying an `Origin` header. The plugin
uses `http://localhost:34900/v2/sync`.

Each changed full snapshot is preflighted and applied in one
`ChangeHistoryService` recording. Project nodes written by sync carry
`MochiManaged = true` and `MochiProjectId = <manifest id>`. The plugin changes
or removes only instances owned by that same project. It refuses unmanaged
target-name collisions and stale managed containers that contain unmanaged
descendants. It never adopts or deletes instances just because they carry the
legacy `LumlManaged` attribute. Project files remain the source of truth;
sync is one-way from files into Studio.

## Legacy UI-only projects (protocol v1)

Existing projects configured with `luml.toml` remain supported by the legacy
UI-only CLI and protocol-v1 server. For example:

```toml
input = "ui"
target = "ReplicatedStorage/LumlUI"
```

Run `mochi serve` from that project directory to start the protocol-v1 server.
These projects require the matching protocol-v1 Studio
plugin; the current Mochi plugin is for manifest-based protocol-v2 projects
and will report a protocol mismatch if used with the legacy server. The
legacy config defaults to `ui` and `ReplicatedStorage/LumlUI`. Do not remove
the legacy plugin while continuing to use that workflow.

The `mochi` command is used for both project modes. `mochi.project.json`
selects the full-project workflow; `luml.toml` selects legacy UI-only mode.

## Development

```powershell
npm.cmd install
npm.cmd test
npm.cmd run build
```

The tests cover parsing, compilation, project resolution, CLI behavior,
protocol-v1 and protocol-v2 server responses, and plugin safety contracts.
The build creates the JavaScript package output, TypeScript declarations, and
the `mochi` CLI entry point. TypeScript and Node.js type declarations are
development dependencies only; installing Mochi does not require them.
The build performs strict type-checking for the published source.
Automated tests cannot verify Roblox Studio behavior. Complete the Studio checklist in
[plugin/README.md](plugin/README.md) before release.
