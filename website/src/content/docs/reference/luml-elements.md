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

Direct `link` children load linked stylesheets. Other children form the UI
tree. See the [root attributes](./luml-attributes#name).

## frame

Creates a `Frame`, the general-purpose GUI object for containers, panels, and
backgrounds. It may contain child elements and whitespace, but literal text
belongs in a `text` or `button` element. Use LUSS for size, position, layout,
color, borders, and background images.

## scroll

Creates a `ScrollingFrame`. It may contain child elements. Scrolling-related
attributes configure the native scrolling state; flex layout can be applied to
the content container. The parser accepts several native canvas settings, but
not all are currently applied; check their status in the
[attribute reference](./luml-attributes#canvas-size).

## text

Creates a `TextLabel`. Text between the tags becomes its initial `Text`.
`text` cannot contain child elements. Rich text, wrapping, truncation, color,
font, and size are configured with attributes or LUSS as described in the
[attribute reference](./luml-attributes#rich-text).

## button

Creates a `TextButton`. Use either plain text or child elements, not both.
Child elements are useful for layered button content. The actual click
behavior belongs in Luau.

## input

Creates a `TextBox`. It cannot contain child elements or literal text content;
read and update its `Text` from Luau. Text editing, focus clearing, and
multiline state are configurable through attributes. There is no `placeholder`
LUML attribute in the current parser.

## image

Creates an `ImageLabel` and requires `src`. The element cannot contain
children. Use `scale-type` for native image scaling. A LUSS background image
is different: it is attached to a class-tagged supported target.

## canvas

Creates a `CanvasGroup`, which composites its descendants as a group. It can
contain child elements. The parser currently recognizes `group-color` and
`opacity`, but the emitter does not apply those attributes; set group
appearance in runtime Luau until that support is implemented.

## viewport

Creates a `ViewportFrame` and may contain GUI elements. Configure its camera
and 3D contents from runtime Luau. The current LUML attribute set does not
provide a `camera` attribute.

## video

Creates a `VideoFrame` and requires `src`. The element cannot contain child
elements. `looped`, `playing`, and `volume` initialize native playback state;
playing media also depends on Roblox asset permissions and platform support.

## billboard

Creates a `BillboardGui` and requires an `adornee` path. The generated GUI is
parented to that target. It can contain GUI children and receives a StyleLink
to the UI stylesheet. Its outer size follows Roblox world-GUI sizing; nested
LUSS content uses parent-relative conversion.

## surface

Creates a `SurfaceGui` and requires an `adornee` path. It can contain GUI
children and receives a StyleLink to the UI stylesheet. Its outer size and
canvas behavior use Roblox's SurfaceGui sizing properties; LUSS `px` values
inside are converted relative to the owning canvas.

## grid

Creates a `UIGridLayout` helper. The current emitter applies
`fill-direction`, `horizontal-alignment`, `vertical-alignment`, and
`sort-order`. The parser also recognizes `cell-size`, `cell-padding`,
`fill-direction-max-cells`, and `start-corner`, but those are not applied by
the current emitter.

## table

Creates a `UITableLayout` helper. The current emitter applies
`fill-direction`, `horizontal-alignment`, `vertical-alignment`, and
`sort-order`. `fill-empty-space-columns`, `fill-empty-space-rows`,
`major-axis`, and `padding` are recognized but not applied.

## pages

Creates a `UIPageLayout` helper. The current emitter applies
`fill-direction`, `horizontal-alignment`, `vertical-alignment`, and
`sort-order`. Its animation, input, easing, and tween attributes are recognized
by the parser but are not applied by the current emitter.

## corner

Creates a `UICorner` helper. `radius` is applied in pixels and responds to
parent-size changes. The per-corner attributes are recognized but are not
applied; the current implementation uses one uniform radius.

## stroke

Creates a `UIStroke` helper. The current emitter applies `enabled` and
`thickness`. Color, transparency, stroke mode, line join, sizing mode, and
z-index attributes are recognized but not applied; use LUSS `border` for a
supported simple outline.

## gradient

Creates a `UIGradient` helper. `enabled` and `rotation` are applied. The
current emitter does not apply the `scale`, `offset`, `tile-mode`, or `type`
attributes. LUSS `background: linear-gradient(...)` is the supported
stylesheet gradient form.

## padding

Creates a `UIPadding` helper. Its `top`, `right`, `bottom`, and `left`
attributes are non-negative pixel amounts converted to scale based on the
parent size. They are updated as the parent changes size.

## aspect-ratio

Creates a `UIAspectRatioConstraint`. `ratio` is applied. The parser recognizes
`aspect-type` and `dominant-axis`, but the current emitter does not apply them.

## size-constraint

Creates a `UISizeConstraint`. `min-size` and `max-size` are recognized by the
parser but are not applied by the current emitter. LUSS `min-width`,
`max-width`, `min-height`, and `max-height` are the implemented size
constraints.

## text-size-constraint

Creates a `UITextSizeConstraint`. `min-text-size` and `max-text-size` are
applied as numeric text-size bounds.

## flex-item

Creates a `UIFlexItem` helper, but its markup attributes are not currently
applied. Use the implemented LUSS flex-item properties (`flex-grow`,
`flex-shrink`, and `align-self`) on a direct child of a flex container.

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

## link

`<link href="theme.luss" />` loads a stylesheet relative to the `.luml` file.
It must be a direct child of `<ui>` (or a component root for a component
stylesheet). The path must stay within the project UI input directory and end
in `.luss`. A link is a compile-time directive, not a Roblox instance.

## template

`<template name="Card">...</template>` defines a named factory and must contain
exactly one root element. Template names are valid Luau identifiers. Template
subtree elements cannot have `id`; use classes for styles and lookup.
Placeholders such as `{title}` are substituted when the template factory is
called. See the [template API in the LUML guide](../languages/luml#templates).

## component

A `.luml` component file has one `<component name="Card" props="...">` root.
After excluding direct child imports and stylesheet links, it must contain
exactly one root element. Props support `string`, `number`, and `boolean`, with
optional defaults. Component class names and descendant ids are scoped per
instance.

## import

`<import name="Card" from="./Card.luml" />` must be a direct child of a UI or
component root. `name` must be capitalized and match the imported file's
component name. The path is relative to the importing file and cannot escape
the configured UI input directory.

## slot

`<slot />` is a component-body placeholder. It is replaced by the child
elements supplied at the component usage site. It does not create a Roblox
instance and cannot contain markup children.

## Imported component tags

An imported component is used as a capitalized tag, for example
`<Card title="Sword">...</Card>`. Its attributes are the declared props plus
the supported instance `id` and `class`. It expands to the component's single
root element during compilation; it is not a custom Roblox class.
