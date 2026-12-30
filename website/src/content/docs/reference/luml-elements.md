---
title: LUML Elements
description: Every LUML element, its Roblox class, content rules, and implementation status.
category: Reference
order: 2
---

# LUML Elements

This reference reflects the current parser and emitter. Attribute links explain
accepted values and whether the compiler applies them. In particular, some
helper attributes are recognized by the parser but are not emitted yet; those
are marked **not applied** and must not be relied on at runtime.

Examples are complete `.luml` files when they begin with `<ui>` or
`<component>`; otherwise, place the shown fragment inside a valid root.

## Element index

| Tag | Roblox class or construct | Purpose and example |
| --- | --- | --- |
| [`ui`](#ui) | `ScreenGui` | Root: `<ui name="Hud"><frame /></ui>` |
| [`frame`](#frame) | `Frame` | Container: `<frame id="panel" />` |
| [`scroll`](#scroll) | `ScrollingFrame` | Scrolling content: `<scroll><text>Item</text></scroll>` |
| [`text`](#text) | `TextLabel` | Text: `<text>Hello</text>` |
| [`button`](#button) | `TextButton` | Button: `<button>Continue</button>` |
| [`input`](#input) | `TextBox` | Editable input: `<input id="query" />` |
| [`image`](#image) | `ImageLabel` | Image: `<image src="rbxassetid://123456" />` |
| [`canvas`](#canvas) | `CanvasGroup` | Group: `<canvas><frame /></canvas>` |
| [`viewport`](#viewport) | `ViewportFrame` | 3D viewport: `<viewport id="preview" />` |
| [`video`](#video) | `VideoFrame` | Video: `<video src="rbxassetid://123456" />` |
| [`billboard`](#billboard) | `BillboardGui` | World GUI: `<billboard adornee="workspace.Sign"><text>Shop</text></billboard>` |
| [`surface`](#surface) | `SurfaceGui` | Surface GUI: `<surface adornee="workspace.Screen"><frame /></surface>` |
| [`grid`](#grid) | `UIGridLayout` | Helper: `<frame><grid fill-direction="Horizontal" /></frame>` |
| [`table`](#table) | `UITableLayout` | Helper: `<frame><table /></frame>` |
| [`pages`](#pages) | `UIPageLayout` | Helper: `<frame><pages /></frame>` |
| [`corner`](#corner) | `UICorner` | Helper: `<frame><corner radius="8px" /></frame>` |
| [`stroke`](#stroke) | `UIStroke` | Helper: `<frame><stroke enabled="true" thickness="2" /></frame>` |
| [`gradient`](#gradient) | `UIGradient` | Helper: `<frame><gradient rotation="90" /></frame>` |
| [`padding`](#padding) | `UIPadding` | Helper: `<frame><padding top="8px" /></frame>` |
| [`aspect-ratio`](#aspect-ratio) | `UIAspectRatioConstraint` | Helper: `<frame><aspect-ratio ratio="1.777" /></frame>` |
| [`size-constraint`](#size-constraint) | `UISizeConstraint` | Helper: `<frame><size-constraint /></frame>` |
| [`text-size-constraint`](#text-size-constraint) | `UITextSizeConstraint` | Helper: `<text-size-constraint min-text-size="12" />` |
| [`flex-item`](#flex-item) | `UIFlexItem` | Helper: `<frame><flex-item /></frame>`; use LUSS flex properties instead |
| [`property`](#property) | Compile-time property assignment | Typed property: `<property name="Active" type="boolean" value="false" />` |
| [`link`](#link) | Compile-time stylesheet link | Stylesheet: `<link href="theme.luss" />` |
| [`template`](#template) | Generated Luau factory | Template: `<template name="Card"><frame /></template>` |
| [`component`](#component) | Compile-time component definition | Component: `<component name="Card"><frame /></component>` |
| [`import`](#import) | Compile-time component import | Import: `<import name="Card" from="./Card.luml" />` |
| [`slot`](#slot) | Compile-time placeholder | Slot: `<slot />` |
| Capitalized tags | Imported component | Expands a component instance |

## ui

Creates the `ScreenGui` root. A UI file has exactly one `<ui>` root and must
provide a valid Luau module `name`. That name cannot be `MochiRuntime`.
`ui` cannot be a flex container; put a flex-styled `frame` beneath it instead.

Use it as the entry point for one screen-sized interface such as a HUD,
inventory, or settings menu. Direct `link` children load stylesheets; other
children form the UI tree.

```luml
<ui name="Inventory" reset-on-spawn="false">
  <frame id="panel" class="inventory-panel">
    <text id="heading">Inventory</text>
  </frame>
</ui>
```

See the [root attributes](./luml-attributes#name) for module identity and
ScreenGui settings.

## frame

Creates a `Frame`, the general-purpose GUI object for containers, panels, and
backgrounds. It may contain child elements and whitespace, but literal text
belongs in a `text` or `button` element. Use LUSS for size, position, layout,
color, borders, and background images.

Use nested frames to group content that shares a background, clipping boundary,
or layout. A frame does not automatically arrange children; opt into flex flow
with `display: flex`.

```luml
<frame id="card" class="card">
  <text class="card-title">Quest complete</text>
  <text class="card-detail">Return to the village for your reward.</text>
</frame>
```

```luss
.card {
  display: flex;
  flex-direction: column;
  gap: 6px;
  padding: 16px;
  background: #262c3a;
  border-radius: 10px;
}
```

## scroll

Creates a `ScrollingFrame`. It may contain child elements. Scrolling-related
attributes configure the native scrolling state; flex layout can be applied to
the content container. The parser accepts several native canvas settings, but
not all are currently applied; check their status in the
[attribute reference](./luml-attributes#canvas-size).

Use it when a list or panel can contain more content than fits in its visible
area. This example enables vertical scrolling and sizes the canvas from its
content:

```luml
<scroll id="quest_list" scrolling-enabled="true"
        scroll-direction="Y" automatic-canvas-size="Y">
  <frame class="quest-row"><text>Find the lost map</text></frame>
  <frame class="quest-row"><text>Speak with the guide</text></frame>
</scroll>
```

Style the rows and their layout with LUSS. The `scroll` control itself is not a
flex container unless styled with `display: flex`.

## text

Creates a `TextLabel`. Text between the tags becomes its initial `Text`.
`text` cannot contain child elements. Rich text, wrapping, truncation, color,
font, and size are configured with attributes or LUSS as described in the
[attribute reference](./luml-attributes#rich-text).

Use it for headings, status, labels, and other non-editable copy. Keep markup
text literal; use `rich-text="true"` only when the initial text contains
Roblox-supported rich-text tags.

```luml
<text id="status" class="status" text-wrapped="true">
  Ready to play
</text>
```

```luss
.status { color: #f5f5f7; font-size: 18px; font-family: GothamBold; }
```

## button

Creates a `TextButton`. Use either plain text or child elements, not both.
Child elements are useful for layered button content. The actual click
behavior belongs in Luau.

Use it for an action that the player can activate. Plain text is simplest;
child controls allow a composed appearance, but event handling still belongs
in a client script.

```luml
<button id="buy" class="primary-action">Buy item</button>
```

```lua
local ui = Shop.mount()
ui.buy.Activated:Connect(function()
  purchaseSelectedItem()
end)
```

The event callback and `purchaseSelectedItem` are Luau, not LUML markup.

## input

Creates a `TextBox`. It cannot contain child elements or literal text content;
read and update its `Text` from Luau. Text editing, focus clearing, and
multiline state are configurable through attributes. There is no `placeholder`
LUML attribute in the current parser.

Use it for player-entered values such as a search query or chat input. Read the
value in Luau and validate it there; use a sibling `text` element for a visible
label because LUML has no placeholder attribute.

```luml
<frame class="search">
  <text>Search items</text>
  <input id="query" class="search-input" clear-text-on-focus="false" />
</frame>
```

```lua
ui.query.FocusLost:Connect(function(enterPressed)
  if enterPressed then
    searchItems(ui.query.Text)
  end
end)
```

## image

Creates an `ImageLabel` and requires `src`. The element cannot contain
children. Use `scale-type` for native image scaling. A LUSS background image
is different: it is attached to a class-tagged supported target.

Use it when the image is content in its own right, such as an item icon or
avatar. Use `background-image` instead when the image decorates a frame or
button. The asset must be available to the experience.

```luml
<image id="item_icon" class="item-icon"
       src="rbxassetid://1234567890" scale-type="Fit" />
```

```luss
.item-icon { width: 48px; height: 48px; }
```

## canvas

Creates a `CanvasGroup`, which composites its descendants as a group. It can
contain child elements. The parser currently recognizes `group-color` and
`opacity`, but the emitter does not apply those attributes; set group
appearance in runtime Luau until that support is implemented.

Use a canvas when the UI needs to be treated as one composited visual group,
for example when applying group-level transparency at runtime. Do not rely on
the LUML `opacity` or `group-color` attributes to change appearance.

```luml
<canvas id="reward_badge" class="reward-badge">
  <image src="rbxassetid://1234567890" />
  <text>NEW</text>
</canvas>
```

Set group appearance on `ui.reward_badge` from Luau if required.

## viewport

Creates a `ViewportFrame` and may contain GUI elements. Configure its camera
and 3D contents from runtime Luau. The current LUML attribute set does not
provide a `camera` attribute.

Use it for an in-menu 3D preview, such as a rotating item or avatar. Give the
viewport an `id`, then create and assign a `Camera` and populate the viewport
from Luau.

```luml
<viewport id="item_preview" class="item-preview" />
```

```lua
local viewport = ui.item_preview
local camera = Instance.new("Camera")
camera.CFrame = CFrame.lookAt(Vector3.new(0, 2, 6), Vector3.new(0, 1, 0))
camera.Parent = viewport
viewport.CurrentCamera = camera
```

Parent a model or `WorldModel` to the viewport from Luau; markup does not load
3D assets or configure the camera.

## video

Creates a `VideoFrame` and requires `src`. The element cannot contain child
elements. `looped`, `playing`, and `volume` initialize native playback state;
playing media also depends on Roblox asset permissions and platform support.

Use it for an approved video surface, such as a short in-world screen
animation. Keep playback optional until the asset and target platform are
verified.

```luml
<video id="intro_clip" class="intro-clip"
       src="rbxassetid://1234567890"
       looped="false" playing="false" volume="0.7" />
```

Set `playing="true"` only when it should start as soon as the UI mounts.

## billboard

Creates a `BillboardGui` and requires an `adornee` path. The generated GUI is
parented to that target. It can contain GUI children and receives a StyleLink
to the UI stylesheet. Its outer size follows Roblox world-GUI sizing; nested
LUSS content uses parent-relative conversion.

Use it for a label or prompt that should face the camera above a world object,
such as a shop name over a vendor. The target path must resolve in the
experience when the generated UI mounts.

```luml
<billboard id="vendor_label" adornee="workspace.Vendor.Head"
           always-on-top="true" max-distance="80">
  <frame class="vendor-label">
    <text>Potions</text>
  </frame>
</billboard>
```

Style the child content with LUSS. The billboard's outer size uses Roblox
world-GUI sizing rather than LUSS pixel conversion.

## surface

Creates a `SurfaceGui` and requires an `adornee` path. It can contain GUI
children and receives a StyleLink to the UI stylesheet. Its outer size and
canvas behavior use Roblox's SurfaceGui sizing properties; LUSS `px` values
inside are converted relative to the owning canvas.

Use it for controls or information attached to a part, such as a terminal
screen or a sign players can read in the world.

```luml
<surface id="terminal_screen" adornee="workspace.Terminal.Screen"
         always-on-top="true" pixels-per-stud="50">
  <frame class="terminal">
    <text>Terminal offline</text>
  </frame>
</surface>
```

Use Roblox's SurfaceGui sizing settings for the outer surface and LUSS for
the child layout.

## grid

Creates a `UIGridLayout` helper. The current emitter applies
`fill-direction`, `horizontal-alignment`, `vertical-alignment`, and
`sort-order`. The parser also recognizes `cell-size`, `cell-padding`,
`fill-direction-max-cells`, and `start-corner`, but those are not applied by
the current emitter.

Use it to arrange sibling controls in rows or columns, for example a tile
inventory. Place it inside the container whose children it should arrange:

```luml
<frame id="item_grid" class="item-grid">
  <grid fill-direction="Horizontal" horizontal-alignment="Center"
        vertical-alignment="Center" sort-order="LayoutOrder" />
  <image class="item-tile" src="rbxassetid://1234567890" />
  <image class="item-tile" src="rbxassetid://2345678901" />
</frame>
```

Use LUSS to size the child controls. Do not set `cell-size` or `cell-padding`
in LUML yet; those accepted attributes are not emitted.

## table

Creates a `UITableLayout` helper. The current emitter applies
`fill-direction`, `horizontal-alignment`, `vertical-alignment`, and
`sort-order`. `fill-empty-space-columns`, `fill-empty-space-rows`,
`major-axis`, and `padding` are recognized but not applied.

Use it when sibling controls should align into table-like rows and columns,
for example a compact stats panel. It is a Roblox `UITableLayout`, not an HTML
table or a general data-grid widget.

```luml
<frame class="stats">
  <table fill-direction="Horizontal"
         horizontal-alignment="Left"
         vertical-alignment="Center"
         sort-order="LayoutOrder" />
  <text>Level</text>
  <text>12</text>
  <text>Experience</text>
  <text>840 / 1000</text>
</frame>
```

The helper does not create table rows; it lays out the sibling GUI objects.

## pages

Creates a `UIPageLayout` helper. The current emitter applies
`fill-direction`, `horizontal-alignment`, `vertical-alignment`, and
`sort-order`. Its animation, input, easing, and tween attributes are recognized
by the parser but are not applied by the current emitter.

Use it when a container has multiple pages, such as a tabbed settings panel.
The helper establishes Roblox page layout; use Roblox APIs in Luau to navigate
between pages and configure transitions.

```luml
<frame id="settings_pages" class="settings-pages">
  <pages fill-direction="Horizontal" sort-order="LayoutOrder" />
  <frame class="settings-page"><text>Audio settings</text></frame>
  <frame class="settings-page"><text>Control settings</text></frame>
</frame>
```

Do not rely on `animated`, `tween-time`, or the input/easing attributes to
configure the generated layout; they are recognized but currently ignored.

## corner

Creates a `UICorner` helper. `radius` is applied in pixels and responds to
parent-size changes. The per-corner attributes are recognized but are not
applied; the current implementation uses one uniform radius.

Use it when a single instance needs a uniform rounded outline and the markup
attribute is convenient. For stylesheet-driven styling, prefer LUSS
`border-radius`.

```luml
<frame class="toast">
  <corner radius="8px" />
  <text>Saved</text>
</frame>
```

Per-corner values do not take effect; the helper uses one radius for all four
corners.

## stroke

Creates a `UIStroke` helper. The current emitter applies `enabled` and
`thickness`. Color, transparency, stroke mode, line join, sizing mode, and
z-index attributes are recognized but not applied; use LUSS `border` for a
supported simple outline.

Use the markup helper only when its applied enabled/thickness settings are
enough. For a visible colored outline, use the supported LUSS border instead:

```luml
<frame class="selected-slot">
  <stroke enabled="true" thickness="2" />
</frame>
```

```luss
.selected-slot { border: 2px solid #ffd166; }
```

## gradient

Creates a `UIGradient` helper. `enabled` and `rotation` are applied. The
current emitter does not apply the `scale`, `offset`, `tile-mode`, or `type`
attributes. LUSS `background: linear-gradient(...)` is the supported
stylesheet gradient form.

Use LUSS when the goal is a gradient background on a supported UI object:

```luml
<frame class="reward-card"><text>Reward unlocked</text></frame>
```

```luss
.reward-card {
  background: linear-gradient(to bottom, #ffe08a, #f59e0b);
}
```

Use `<gradient>` only when you specifically need the emitted `UIGradient`
helper and its supported `enabled` or `rotation` initialization:

```luml
<frame class="gradient-target">
  <gradient enabled="true" rotation="90" />
</frame>
```

## padding

Creates a `UIPadding` helper. Its `top`, `right`, `bottom`, and `left`
attributes are non-negative pixel amounts converted to scale based on the
parent size. They are updated as the parent changes size.

Use it to add inner spacing to a container without adding a wrapper. For
stylesheet styling, LUSS `padding` is usually easier to maintain.

```luml
<frame class="dialog">
  <padding top="12px" right="16px" bottom="12px" left="16px" />
  <text>Connection restored</text>
</frame>
```

## aspect-ratio

Creates a `UIAspectRatioConstraint`. `ratio` is applied. The parser recognizes
`aspect-type` and `dominant-axis`, but the current emitter does not apply them.

Use it when an element should keep a fixed shape, such as a square avatar or a
16:9 preview. The ratio is width divided by height.

```luml
<frame id="avatar" class="avatar">
  <aspect-ratio ratio="1" />
  <image src="rbxassetid://1234567890" />
</frame>
```

`aspect-type` and `dominant-axis` currently do not affect how Roblox chooses
the constrained dimension.

## size-constraint

Creates a `UISizeConstraint`. `min-size` and `max-size` are recognized by the
parser but are not applied by the current emitter. LUSS `min-width`,
`max-width`, `min-height`, and `max-height` are the implemented size
constraints.

This helper currently cannot enforce authored minimum or maximum values in
LUML. The following tag shows the accepted construct, but does not set a
runtime minimum or maximum:

```luml
<frame>
  <size-constraint />
</frame>
```

For a resizable panel, use LUSS constraints instead:

```luml
<frame class="menu-panel">
  <text>Choose a mode</text>
</frame>
```

```luss
.menu-panel {
  min-width: 240px;
  max-width: 520px;
  min-height: 160px;
}
```

## text-size-constraint

Creates a `UITextSizeConstraint`. `min-text-size` and `max-text-size` are
applied as numeric text-size bounds.

Use it with scaled text when Roblox should limit how far the rendered text can
shrink or grow. LUML does not allow child elements inside `<text>` or
`<input>`, so place the constraint beside the text and parent it to the
text-bearing control from Luau:

```luml
<frame id="banner">
  <text id="caption" text-scaled="true">Limited-time event</text>
  <text-size-constraint id="caption_bounds"
                        min-text-size="14" max-text-size="28" />
</frame>
```

```lua
ui.caption_bounds.Parent = ui.caption
```

## flex-item

Creates a `UIFlexItem` helper, but its markup attributes are not currently
applied. Use the implemented LUSS flex-item properties (`flex-grow`,
`flex-shrink`, and `align-self`) on a direct child of a flex container.

The tag is accepted and emitted, but its attributes do not configure a flex
item. Do not use the helper to control layout; put the flex properties on the
direct child they should affect:

```luml
<frame class="toolbar">
  <flex-item grow-ratio="1" />
  <text class="toolbar-title">Inventory</text>
  <button class="toolbar-action">Sort</button>
</frame>
```

```luss
.toolbar { display: flex; flex-direction: row; gap: 8px; }
.toolbar-title { flex-grow: 1; }
```

## property

`<property>` sets a typed Roblox property on its parent element and does not
create a separate GUI object. It cannot contain children.

```luml
<frame id="panel">
  <property name="Active" type="boolean" value="false" />
</frame>
```

Types are `boolean`, `number`, `string`, `enum`, `color`, and `instance`.
For `enum`, provide `enum` and `value`; for `instance`, provide the target
element's `id`. Read-only properties, invalid enum names, or unsupported value
combinations may fail when the generated Luau runs; use only writable
properties with matching types.

Use `<property>` only when a curated LUML attribute or LUSS property does not
expose a writable Roblox property you need. Keep the assignment close to the
instance it configures:

```luml
<frame id="panel">
  <property name="BackgroundTransparency" type="number" value="0.2" />
</frame>
```

Prefer `visible`, `active`, and other documented attributes for common
settings; they provide clearer validation and intent.

## link

`<link href="theme.luss" />` loads a stylesheet relative to the `.luml` file.
It must be a direct child of `<ui>` (or a component root for a component
stylesheet). The path must stay within the project UI input directory and end
in `.luss`. A link is a compile-time directive, not a Roblox instance.

Use a link to keep a UI's visual rules in a separate, reusable stylesheet.
Place it directly under the root:

```luml
<ui name="Shop">
  <link href="./shop.luss" />
  <frame class="shop-panel">
    <text>Welcome back</text>
  </frame>
</ui>
```

The path is resolved from this `.luml` file, not from the process working
directory.

## template

`<template name="Card">...</template>` defines a named factory and must contain
exactly one root element. Template names are valid Luau identifiers. Template
subtree elements cannot have `id`; use classes for styles and lookup.
Placeholders such as `{title}` are substituted when the template factory is
called. See the [template API in the LUML guide](../languages/luml#templates).

Use templates for repeated structures owned by one UI, such as inventory
rows. They do not replace components when the reusable unit needs its own
source file or typed props.

```luml
<ui name="Inventory">
  <template name="ItemCard">
    <frame class="item-card">
      <text>{title}</text>
    </frame>
  </template>
</ui>
```

```lua
local ui = Inventory.mount()
local card = ui.templates.ItemCard(uiRoot, { title = "Iron sword" })
```

## component

A `.luml` component file has one `<component name="Card" props="...">` root.
After excluding direct child imports and stylesheet links, it must contain
exactly one root element. Props support `string`, `number`, and `boolean`, with
optional defaults. Component class names and descendant ids are scoped per
instance.

Use a component when a reusable control needs its own `.luml` file, typed
properties, or a slot for caller-provided content.

```luml
<!-- Card.luml -->
<component name="Card" props="title: string">
  <frame class="card">
    <text>{title}</text>
  </frame>
</component>
```

The importing UI instantiates it with `<Card title="..." />`; see the
[import](#import) and [component tag](#imported-component-tags) examples.

## import

`<import name="Card" from="./Card.luml" />` must be a direct child of a UI or
component root. `name` must be capitalized and match the imported file's
component name. The path is relative to the importing file and cannot escape
the configured UI input directory.

Use an import once per component file, then place one or more capitalized
component tags in the same UI:

```luml
<ui name="Shop">
  <import name="Card" from="./Card.luml" />
  <Card id="featured" title="Healing potion" />
</ui>
```

`Card.luml` must declare `<component name="Card" ...>`; the import does not
create a Roblox instance by itself.

## slot

`<slot />` is a component-body placeholder. It is replaced by the child
elements supplied at the component usage site. It does not create a Roblox
instance and cannot contain markup children.

Use a slot when a component owns the surrounding structure but the caller
should provide variable inner content:

```luml
<!-- Panel.luml -->
<component name="Panel" props="title: string">
  <frame class="panel">
    <text>{title}</text>
    <slot />
  </frame>
</component>
```

```luml
<import name="Panel" from="./Panel.luml" />
<Panel title="Daily quest">
  <text>Collect three moonstones</text>
</Panel>
```

## Imported component tags

An imported component is used as a capitalized tag, for example
`<Card title="Sword">...</Card>`. Its attributes are the declared props plus
the supported instance `id` and `class`. It expands to the component's single
root element during compilation; it is not a custom Roblox class.

Use the tag where the component should appear in its parent tree. Required
props must be supplied; optional props use their declared defaults.

```luml
<ui name="Store">
  <import name="Card" from="./Card.luml" />
  <Card id="health_potion" class="featured-card" title="Health potion" />
</ui>
```

The `id` and `class` belong to the expanded component instance. Component
descendant ids and classes are scoped per instance.
