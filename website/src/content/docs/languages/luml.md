---
title: LUML
description: Write strict Roblox UI trees and reusable components in Mochi markup.
category: Languages
order: 1
---

# LUML

LUML describes a Roblox UI tree; it is not a scripting language. The compiler
checks markup in Node.js and emits deterministic Luau. Use Luau scripts for
events, data, and runtime behavior.

## Files and roots

A `.luml` file normally contains exactly one `<ui>` root. Its required `name`
must be a valid Luau module identifier and becomes the generated UI module name.
A component source file instead has exactly one `<component>` root. Every
element uses a matching closing tag or the self-closing form `/>`; attributes
must have quoted values. LUML comments use `<!-- ... -->`.

```luml
<ui name="Shop">
  <frame id="panel" class="shop-panel">
    <text id="title">Shop</text>
    <button id="buy">Buy</button>
  </frame>
</ui>
```

See the [element reference](../reference/luml-elements) and
[attribute reference](../reference/luml-attributes) for every tag, accepted
attribute, value form, and implementation note.

## Element and attribute links

Each tag has a detailed section: [`ui`](../reference/luml-elements#ui),
[`frame`](../reference/luml-elements#frame),
[`scroll`](../reference/luml-elements#scroll),
[`text`](../reference/luml-elements#text),
[`button`](../reference/luml-elements#button),
[`input`](../reference/luml-elements#input),
[`image`](../reference/luml-elements#image),
[`canvas`](../reference/luml-elements#canvas),
[`viewport`](../reference/luml-elements#viewport),
[`video`](../reference/luml-elements#video),
[`billboard`](../reference/luml-elements#billboard),
[`surface`](../reference/luml-elements#surface),
[`grid`](../reference/luml-elements#grid),
[`table`](../reference/luml-elements#table),
[`pages`](../reference/luml-elements#pages),
[`corner`](../reference/luml-elements#corner),
[`stroke`](../reference/luml-elements#stroke),
[`gradient`](../reference/luml-elements#gradient),
[`padding`](../reference/luml-elements#padding),
[`aspect-ratio`](../reference/luml-elements#aspect-ratio),
[`size-constraint`](../reference/luml-elements#size-constraint),
[`text-size-constraint`](../reference/luml-elements#text-size-constraint),
[`flex-item`](../reference/luml-elements#flex-item),
[`property`](../reference/luml-elements#property),
[`link`](../reference/luml-elements#link),
[`template`](../reference/luml-elements#template),
[`component`](../reference/luml-elements#component),
[`import`](../reference/luml-elements#import),
[`slot`](../reference/luml-elements#slot).

Attribute entries: [`name`](../reference/luml-attributes#name),
[`id`](../reference/luml-attributes#id),
[`class`](../reference/luml-attributes#class),
[`props`](../reference/luml-attributes#props),
[`from`](../reference/luml-attributes#from),
[`href`](../reference/luml-attributes#href),
[`enum`](../reference/luml-attributes#enum),
[`type`](../reference/luml-attributes#type),
[`value`](../reference/luml-attributes#value),
[`enabled`](../reference/luml-attributes#enabled),
[`reset-on-spawn`](../reference/luml-attributes#reset-on-spawn),
[`ignore-inset`](../reference/luml-attributes#ignore-inset),
[`z-index-behavior`](../reference/luml-attributes#z-index-behavior),
[`display-order`](../reference/luml-attributes#display-order),
[`auto-localize`](../reference/luml-attributes#auto-localize),
[`clips-descendants`](../reference/luml-attributes#clips-descendants),
[`visible`](../reference/luml-attributes#visible),
[`active`](../reference/luml-attributes#active),
[`selectable`](../reference/luml-attributes#selectable),
[`interactable`](../reference/luml-attributes#interactable),
[`rotation`](../reference/luml-attributes#rotation),
[`z-index`](../reference/luml-attributes#z-index),
[`rich-text`](../reference/luml-attributes#rich-text),
[`text-wrapped`](../reference/luml-attributes#text-wrapped),
[`text-scaled`](../reference/luml-attributes#text-scaled),
[`text-truncate`](../reference/luml-attributes#text-truncate),
[`text-editable`](../reference/luml-attributes#text-editable),
[`clear-text-on-focus`](../reference/luml-attributes#clear-text-on-focus),
[`multi-line`](../reference/luml-attributes#multi-line),
[`scrolling-enabled`](../reference/luml-attributes#scrolling-enabled),
[`scroll-bar-thickness`](../reference/luml-attributes#scroll-bar-thickness),
[`elastic-behavior`](../reference/luml-attributes#elastic-behavior),
[`automatic-canvas-size`](../reference/luml-attributes#automatic-canvas-size),
[`scroll-direction`](../reference/luml-attributes#scroll-direction),
[`src`](../reference/luml-attributes#src),
[`scale-type`](../reference/luml-attributes#scale-type),
[`looped`](../reference/luml-attributes#looped),
[`playing`](../reference/luml-attributes#playing),
[`volume`](../reference/luml-attributes#volume),
[`adornee`](../reference/luml-attributes#adornee),
[`always-on-top`](../reference/luml-attributes#always-on-top),
[`brightness`](../reference/luml-attributes#brightness),
[`max-distance`](../reference/luml-attributes#max-distance),
[`light-influence`](../reference/luml-attributes#light-influence),
[`canvas-size`](../reference/luml-attributes#canvas-size),
[`pixels-per-stud`](../reference/luml-attributes#pixels-per-stud),
[`sizing-mode`](../reference/luml-attributes#sizing-mode),
[`tool-punch-through-distance`](../reference/luml-attributes#tool-punch-through-distance),
[`z-offset`](../reference/luml-attributes#z-offset),
[`fill-direction`](../reference/luml-attributes#fill-direction),
[`horizontal-alignment`](../reference/luml-attributes#horizontal-alignment),
[`vertical-alignment`](../reference/luml-attributes#vertical-alignment),
[`sort-order`](../reference/luml-attributes#sort-order),
[`cell-size`](../reference/luml-attributes#cell-size),
[`cell-padding`](../reference/luml-attributes#cell-padding),
[`fill-direction-max-cells`](../reference/luml-attributes#fill-direction-max-cells),
[`start-corner`](../reference/luml-attributes#start-corner),
[`fill-empty-space-columns`](../reference/luml-attributes#fill-empty-space-columns),
[`fill-empty-space-rows`](../reference/luml-attributes#fill-empty-space-rows),
[`major-axis`](../reference/luml-attributes#major-axis),
[`padding`](../reference/luml-attributes#padding),
[`animated`](../reference/luml-attributes#animated),
[`circular`](../reference/luml-attributes#circular),
[`easing-direction`](../reference/luml-attributes#easing-direction),
[`easing-style`](../reference/luml-attributes#easing-style),
[`gamepad-input-enabled`](../reference/luml-attributes#gamepad-input-enabled),
[`scroll-wheel-input-enabled`](../reference/luml-attributes#scroll-wheel-input-enabled),
[`touch-input-enabled`](../reference/luml-attributes#touch-input-enabled),
[`tween-time`](../reference/luml-attributes#tween-time),
[`radius`](../reference/luml-attributes#radius),
[`top-left-radius`](../reference/luml-attributes#top-left-radius),
[`top-right-radius`](../reference/luml-attributes#top-right-radius),
[`bottom-left-radius`](../reference/luml-attributes#bottom-left-radius),
[`bottom-right-radius`](../reference/luml-attributes#bottom-right-radius),
[`color`](../reference/luml-attributes#color),
[`thickness`](../reference/luml-attributes#thickness),
[`transparency`](../reference/luml-attributes#transparency),
[`apply-stroke-mode`](../reference/luml-attributes#apply-stroke-mode),
[`line-join-mode`](../reference/luml-attributes#line-join-mode),
[`stroke-sizing-mode`](../reference/luml-attributes#stroke-sizing-mode),
[`scale`](../reference/luml-attributes#scale),
[`offset`](../reference/luml-attributes#offset),
[`tile-mode`](../reference/luml-attributes#tile-mode),
[`type`](../reference/luml-attributes#type),
[`top`](../reference/luml-attributes#top),
[`right`](../reference/luml-attributes#right),
[`bottom`](../reference/luml-attributes#bottom),
[`left`](../reference/luml-attributes#left),
[`ratio`](../reference/luml-attributes#ratio),
[`aspect-type`](../reference/luml-attributes#aspect-type),
[`dominant-axis`](../reference/luml-attributes#dominant-axis),
[`min-size`](../reference/luml-attributes#min-size),
[`max-size`](../reference/luml-attributes#max-size),
[`min-text-size`](../reference/luml-attributes#min-text-size),
[`max-text-size`](../reference/luml-attributes#max-text-size),
[`flex-mode`](../reference/luml-attributes#flex-mode),
[`grow-ratio`](../reference/luml-attributes#grow-ratio),
[`shrink-ratio`](../reference/luml-attributes#shrink-ratio),
[`item-line-alignment`](../reference/luml-attributes#item-line-alignment).

## Elements and content

The public element set includes screen and world GUI roots, visual controls,
layout helpers, typed properties, and component/template constructs. Each tag
maps to a Roblox class or compile-time/runtime construct; it is not a general
pass-through for arbitrary Roblox classes.

- `<text>` contains plain text only. `<button>` can contain either plain text
  or markup children, but not both. `<input>`, `<image>`, `<video>`,
  `<property>`, `<import>`, `<link>`, and `<slot>` cannot contain child
  elements.
- Non-text elements cannot contain non-whitespace literal text. Put visible
  text in `<text>` or `<button>`.
- `<image>` and `<video>` require `src`. `<billboard>` and `<surface>` require
  an `adornee` path.
- `<link href="theme.luss" />` must be a direct child of `<ui>` or the root
  `<component>`. Its relative path must stay inside the configured UI input
  directory and end in `.luss`.
- Comments may appear between elements and around the root.

## Identity and styles

`id` is a unique Luau-style identifier within a UI. It is also used for handle
lookup, advanced instance references, and `#id` style selectors. Elements
inside a `<template>` cannot have ids.

`class` accepts space-separated style tag names. Use `.class` selectors for
shared styling and tag selectors for element-wide rules. See
[LUSS selectors](./luss#selectors).

## Templates

A `<template name="ItemCard">` defines a reusable factory and must contain
exactly one root element. Its name must be a valid Luau identifier. Use
`{placeholder}` only inside a template, in text or supported string content;
the placeholder name must start with a letter or underscore and may then use
letters, digits, or underscores.

```luml
<ui name="Inventory">
  <template name="ItemCard">
    <frame class="item-card">
      <text>{title}</text>
    </frame>
  </template>
</ui>
```

Templates are created through the generated UI handle:
`ui.templates.ItemCard(parent, data)`. The detailed rules and an example are
in the [template element reference](../reference/luml-elements#template).

## Components

Components live in `.luml` files with a `<component>` root. Import them from
inside a `<ui>` or another component using a capitalized name that matches the
component's `name`. Import paths are relative to the importing file and cannot
escape the configured input directory.

```luml
<ui name="Shop">
  <import name="Card" from="./Card.luml" />
  <Card id="sword" title="Sword">
    <text>Rare</text>
  </Card>
</ui>
```

Component props support `string`, `number`, and `boolean`, with optional
defaults. A component body has exactly one root element; direct child `<link>`
and `<import>` entries do not count as that body. `<slot />` inserts the
children supplied at the use site. Component classes and inner ids are scoped
per instance. See the [component elements](../reference/luml-elements#component),
[import element](../reference/luml-elements#import), and
[props attribute](../reference/luml-attributes#props).

## Typed advanced properties

Use `<property>` as a child of the element whose Roblox property should be set.
Prefer curated LUML attributes and LUSS properties when they exist. Supported
types are `boolean`, `number`, `string`, `enum`, `color`, and `instance`.
Instance references use the `id` of another element in the same UI; enum
values use the specified enum type and member name. See
[advanced properties](../reference/luml-elements#property).

## Strict validation

Unknown tags, attributes, malformed markup, duplicate ids, bad values, and
unsupported structures produce diagnostics instead of being silently treated
as arbitrary Roblox properties. Some parser-declared attributes are not yet
applied by the current emitter; the attribute reference marks these
recognized-but-not-applied cases explicitly. Do not rely on them for runtime
behavior.
