---
title: LUSS Properties
description: Supported selectors, properties, value grammar, layout contexts, and animation syntax.
category: Reference
order: 4
---

# LUSS Properties

LUSS validates a deliberately small style language and lowers supported rules
to Roblox UI objects and properties. Unsupported properties and values are
diagnostics, not pass-through assignments. See the [LUSS guide](../languages/luss)
for the overview and [LUML attributes](./luml-attributes) for markup values.

## Selectors

Supported simple selectors are element names, `.class`, and `#id`. Combine
them with descendant whitespace or the direct-child `>` combinator. A selector
may use the `:hover` or `:active` state on its final simple selector.
Supported forms include `button.primary`, `.panel > text`, and `.panel text`.
`:root` is reserved for custom-property declarations.

Sibling combinators, attribute selectors, selector lists, and other pseudo
states are unsupported. Layout/sizing properties cannot be declared on
`:hover` or `:active`.

## Values and units

### Lengths

`width`, `height`, `flex-basis`, `gap`, and edge offsets accept finite `px` or
`%` values and a restricted `calc()` form. `width` and `height` additionally
accept `auto`; `flex-basis` accepts `auto`; `gap` accepts unitless `0`.
Non-negative dimensions use non-negative simple terms. `calc()` has exactly
two terms joined by one `+` or `-`, for example `calc(100% - 12px)`. For a
non-negative size, both the resulting scale and pixel offset must be
non-negative. Edge offsets may be negative.

Min/max width and height accept non-negative `px` only. Margins and padding
accept one to four non-negative `px` values or unitless `0`; the shorthand
expands in CSS order (top, right, bottom, left). `border-radius` accepts a
non-negative `px` value or `0`. `font-size` is a positive `px` value.

### Pixel conversion

For geometry represented by `UDim`/`UDim2`, Mochi emits scale values with
zero offsets. A pixel term is recalculated at runtime as `px / parentSize`;
percentages are scale fractions. The parent is the containing `GuiObject`,
the camera viewport for `ScreenGui`, `CanvasSize` for `SurfaceGui`, or the
actual `AbsoluteSize` for another `GuiBase2d` parent. Nested SurfaceGui content
is measured in its canvas coordinates.

This keeps authored `px` values at the same pixel amount as the parent changes;
it does not scale pixel values proportionally with the screen or add
breakpoints. Use percentages and flex for proportional layout. `font-size` and
min/max constraints use native pixel APIs. The outer world-GUI `Size` of
`<billboard>` and `<surface>` remains in Roblox world-GUI units; children use
the normal parent-relative conversions. Explicit project-manifest `UDim` and
`UDim2` properties are not rewritten.

### Colors

Color values accept `transparent`, supported CSS named colors, 3/4/6/8-digit
hex, `rgb()`/`rgba()`, and `hsl()`/`hsla()`. Hex alpha is the final byte.
RGB channels accept numbers or percentages; alpha accepts a number or
percentage. Functions accept comma-separated or space-separated channels and
an optional slash alpha. Values are clamped to their channel ranges.

Gradients use the same color parser. A color gradient requires at least two
stops. Optional direction is `to right`, `to bottom`, `to left`, `to top`,
`to top right`, `to bottom right`, `to bottom left`, `to top left`, or a
degree angle. Stop positions are optional percentages from 0% through 100%.

## Layout properties

### width

**Context:** `GuiObject`, not the `ui` ScreenGui root. **Values:** `auto`, a
non-negative `px` or `%` dimension, or supported `calc()`. Emits the object's
horizontal size; pixel lengths are parent-relative bindings.

```luss
.card { width: 320px; }
```

### height

**Context:** `GuiObject`, not `ui`. Same grammar and conversion as `width`.

### min-width

**Context:** `GuiObject`. Non-negative `px` only. Emits a `UISizeConstraint`;
cannot exceed `max-width` when both are specified.

### max-width

**Context:** `GuiObject`. Non-negative `px` only. Cannot be below
`min-width`.

### min-height

**Context:** `GuiObject`. Non-negative `px` only. Cannot exceed `max-height`.

### max-height

**Context:** `GuiObject`. Non-negative `px` only. Cannot be below
`min-height`.

### display

**Context:** any non-root `GuiObject`; `ui` cannot be a flex container.
**Values:** `flex`, `none`. `flex` creates a non-wrapping Roblox list-layout
flow; `none` removes the element from that flow.

### flex-direction

**Context:** flex container. **Values:** `row`, `column`. Sets the main axis.
Defaults to `row`.

### flex-grow

**Context:** direct child of a flex container; cannot combine with absolute
positioning or `display: none`. **Values:** finite non-negative number.
Configures a Roblox `UIFlexItem`; defaults to 0.

### flex-shrink

**Context:** direct child of a flex container with the same restrictions as
`flex-grow`. **Values:** finite non-negative number. Defaults to 1.

### flex-basis

**Context:** direct child of a flex container. **Values:** `auto` or a
non-negative `px`, `%`, or supported `calc()` dimension. Selects the
main-axis size before flex distribution.

### align-self

**Context:** direct flex item. **Values:** `auto`, `start`, `center`, `end`,
`stretch`. `auto` uses the container's alignment. Other values override that
item's cross-axis alignment.

### order

**Context:** direct flex item. **Values:** safe integer, including negatives.
Items are ordered numerically; ties preserve source order.

### gap

**Context:** flex container. **Values:** unitless `0` or non-negative `px`,
`%`, or supported `calc()`. Sets spacing between flow items.

### justify-content

**Context:** flex container. **Values:** `start`, `center`, `end`,
`space-between`. Aligns items along the main axis.

### align-items

**Context:** flex container. **Values:** `start`, `center`, `end`, `stretch`.
Defaults to `stretch`; aligns items across the cross axis.

### place-content

**Context:** flex container. **Values:** `start`, `center`, `end`,
`space-between`, `stretch`. Convenience alignment shorthand interpreted by
Mochi; it is not CSS multi-value syntax.

### place-items

**Context:** flex container. **Values:** `start`, `center`, `end`, `stretch`.
Convenience shorthand for item alignment.

### place-self

**Context:** direct flex item. **Values:** `auto`, `start`, `center`, `end`,
`stretch`. Convenience shorthand for self alignment.

### position

**Context:** `GuiObject`. **Value:** `absolute`. Enables edge positioning
outside the parent's flex flow.

### left

**Context:** element with `position: absolute`. **Values:** unitless `0`, a
finite `px` or `%` offset, or finite two-term `calc()`. Cannot combine with
`right` on the same axis.

### right

**Context:** absolute element. Same value grammar as `left`; cannot combine
with `left`. The value is measured from the parent's right edge.

### top

**Context:** absolute element. Same value grammar as `left`; cannot combine
with `bottom`.

### bottom

**Context:** absolute element. Same value grammar as `left`; cannot combine
with `top`. The value is measured from the parent's bottom edge.

### margin

**Context:** direct flex item; cannot be used with absolute positioning or
`display: none`. **Values:** one to four non-negative `px` lengths or `0`.
Mochi lowers nonzero margins through private wrapper frames.

### margin-top

**Context and values:** same as `margin`; sets the top item margin.

### margin-right

**Context and values:** same as `margin`; sets the right item margin.

### margin-bottom

**Context and values:** same as `margin`; sets the bottom item margin.

### margin-left

**Context and values:** same as `margin`; sets the left item margin.

### padding

**Context:** `GuiObject`, not `ui`. **Values:** one to four non-negative
`px` lengths or `0`. Lowers to `UIPadding`.

### padding-top

**Context and values:** same as `padding`; sets the top inner spacing.

### padding-right

**Context and values:** same as `padding`; sets the right inner spacing.

### padding-bottom

**Context and values:** same as `padding`; sets the bottom inner spacing.

### padding-left

**Context and values:** same as `padding`; sets the left inner spacing.

## Appearance properties

### border-radius

**Context:** `GuiObject`. **Values:** non-negative `px` or `0`. Lowers to a
uniform `UICorner` radius and updates with the parent's dimensions.

### border

**Context:** `GuiObject`. **Grammar:** `<finite px width> solid <color>`.
Width may be zero; color uses the LUSS color grammar. Lowers to a Roblox
`UIStroke`.

### box-shadow

**Context:** `GuiObject`. **Grammar:** optional `inset`, then 2–4 pixel
lengths (`x y [blur [spread]]`), then a color. X and Y may be negative;
omitted blur and spread default to zero. `0` is allowed as a zero length.
Pixel lengths are converted relative to the parent. Pseudo-state shadow
changes can be used with transitions.

```luss
.panel { box-shadow: 0px 4px 12px #00000040; }
```

### background

**Context:** `GuiObject`. **Values:** supported color or `linear-gradient()`.
Gradient stops require colors and optionally percentages. See
[colors and gradients](#colors).

### color

**Context:** text-bearing controls and inheritable text color. **Value:** a
supported LUSS color. It is resolved at compile time for descendants that
inherit color.

### overflow

**Context:** `GuiObject`. **Values:** `hidden`, `visible`. Controls clipping;
use `<scroll>` for scrollable content.

### font-size

**Context:** text-bearing controls. **Value:** positive `px` length. This
native Roblox text property remains pixel-based.

### font-family

**Context:** text-bearing controls. **Values:** `Gotham`, `Arial`,
`SourceSansPro`, `BuilderSans`, `FredokaOne`, `LuckiestGuy`, `Bangers`,
`GothamBold`, `GothamBlack`, `Arcade`, `Cartoon`.

## Image backgrounds

### background-image

**Context:** one `.class` selector per rule, targeting `frame`, `canvas`,
`button`, or `text`. Requires a quoted `url()` with a Roblox asset URI:
`rbxassetid://`, `rbxasset://`, or `rbxthumb://`. Keep
`background-size` and optional `background-slice` in the same class rule.
These backgrounds also apply to class-tagged descendants of stylesheet-owned
`SurfaceGui` and `BillboardGui` roots, including descendants added after mount;
the world GUI root itself is not a target.

```luss
.welcome {
  background-image: url("rbxassetid://84570361702136");
  background-size: cover;
}
```

### background-size

**Context:** same class rule as `background-image`. **Values:** `cover`,
`contain`, `stretch`. Defaults to `stretch`.

### background-slice

**Context:** same class rule as `background-image`. **Grammar:** three
non-negative integer pixel lengths: `inset image-width image-height`. Both
source dimensions must be strictly greater than twice the inset.

## Animation and state properties

### animation

**Context:** one class selector; the named `@keyframes` must exist in the same
stylesheet. **Grammar:** `<name> <positive duration> [easing] [count |
infinite] [alternate]`. Duration is a positive number with `ms` or `s`.
Easings are `linear`, `ease-in`, `ease-out`, `ease-in-out`, `back-out`, and
`bounce-out`. The positive integer repeat count defaults to 1; `infinite`
repeats indefinitely. `alternate` reverses direction on alternate repeats.
Options may appear in any order. If omitted, easing defaults to `ease-in-out`.

### transition

**Context:** one class selector. A positive duration in `ms` or `s` is
required; optional tokens are `all` and one supported easing
(`linear`, `ease-in`, `ease-out`, `ease-in-out`, `back-out`, `bounce-out`).
Transitions are generated for supported property changes in matching
`.class:hover` and `.class:active` rules. If easing is omitted, it defaults to
`ease-out`.

### keyframes

`@keyframes <name> { ... }` requires at least two stop entries. A stop is
`from`, `to`, or a percentage from 0% through 100%; comma-separated stop
positions in one block are accepted. Each stop contains supported
keyframe-only declarations. Keyframes are compiled in Node and emitted as
runtime animation data.

```luss
@keyframes pulse {
  from { scale: 1; }
  to { scale: 1.08; }
}

.action { animation: pulse 0.6s ease-in-out infinite alternate; }
```

### animation-options

Durations use positive finite numbers plus `ms` or `s`. Easing options are
`linear`, `ease-in`, `ease-out`, `ease-in-out`, `back-out`, and `bounce-out`.
Repeat options are a positive integer or `infinite`; `alternate` is optional.
An option can occur at most once in practice; repeated options overwrite the
previous value during parsing.

### keyframe-scale

**Values:** signed decimal number; Mochi does not clamp scale to 0–1.

### keyframe-rotate

**Values:** signed finite number followed by `deg`; emitted as numeric degrees.

### keyframe-opacity

**Values:** signed decimal number. The keyframe parser does not clamp it to
0–1.

### keyframe-width

**Values:** signed decimal `px` or `%`; no `calc()` or `auto`.

### keyframe-height

**Values:** signed decimal `px` or `%`; no `calc()` or `auto`.

### keyframe-left

**Values:** signed decimal `px` or `%`; no `calc()`.

### keyframe-right

**Values:** signed decimal `px` or `%`; no `calc()`.

### keyframe-top

**Values:** signed decimal `px` or `%`; no `calc()`.

### keyframe-bottom

**Values:** signed decimal `px` or `%`; no `calc()`.

### keyframe-border-width

**Values:** non-negative `px`; sets the keyframed border width.

### keyframe-border-radius

**Values:** non-negative `px`.

### keyframe-border-color

**Values:** six-digit hex color only (`#RRGGBB`).

### keyframe-font-size

**Values:** non-negative `px`.

### keyframe-font-family

**Values:** supported Roblox font enum names listed under
[`font-family`](#font-family).

### keyframe-background

**Values:** six-digit hex color only.

### keyframe-color

**Values:** six-digit hex color only.

### keyframe-gap

**Values:** non-negative `px`.

### keyframe-padding

**Values:** one non-negative `px` value. The keyframe parser does not expand a
multi-side shorthand.

### keyframe-padding-top

**Values:** non-negative `px`.

### keyframe-padding-right

**Values:** non-negative `px`.

### keyframe-padding-bottom

**Values:** non-negative `px`.

### keyframe-padding-left

**Values:** non-negative `px`.

### keyframe-min-width

**Values:** non-negative `px`.

### keyframe-max-width

**Values:** non-negative `px`.

### keyframe-min-height

**Values:** non-negative `px`.

### keyframe-max-height

**Values:** non-negative `px`.

### keyframe-z-index

**Values:** signed integer.

### keyframe-order

**Values:** signed integer.

## Custom properties

Declare variables in `:root` as `--name: value;` and use them with
`var(--name)` in supported property values. Names must start with `--` and
contain letters, digits, `_`, or `-`; the `--mochi-*` namespace is reserved.
Variables require a `:root` declaration, do not accept fallback arguments,
and report unknown or circular references.

## Unsupported CSS syntax

Mochi does not implement CSS Grid, floats, wrapping, arbitrary CSS
shorthands, sibling selectors, selector lists, or arbitrary Roblox properties.
The LUML `<grid>` helper creates a Roblox `UIGridLayout`; it is not CSS Grid.
Legacy `anchor`, `corner-radius`, and `stroke` declarations are rejected with
migration suggestions.
