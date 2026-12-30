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

Use a child selector for direct labels and a descendant selector for nested
content; use a state selector for visual feedback:

```luss
.panel > text { color: #242429; }
.panel button.primary:hover { background: #e96789; }
```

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

Example: `.content { width: calc(100% - 24px); padding: 12px; }` fills its
parent while leaving a 12px inset on each side.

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

For example, `.panel { width: 320px; }` maintains a 320-pixel width as its
parent changes size, while `.panel { width: 80%; }` remains proportional.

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

Example: `.energy { background: linear-gradient(to right, #52d1dc, #2e6ee8); }`
uses a directional color transition for a progress surface.

## Layout properties

### width

**Context:** `GuiObject`, not the `ui` ScreenGui root. **Values:** `auto`, a
non-negative `px` or `%` dimension, or supported `calc()`. Emits the object's
horizontal size; pixel lengths are parent-relative bindings.

```luss
.card { width: 320px; }
```

Use a fixed width for a desktop-style card; use `%` or `calc()` when the card
should adapt to its parent rather than stay at a fixed pixel width.

### height

**Context:** `GuiObject`, not `ui`. Same grammar and conversion as `width`.

Example: `.card { height: 180px; }` reserves vertical space for a card image
and its content.

### min-width

**Context:** `GuiObject`. Non-negative `px` only. Emits a `UISizeConstraint`;
cannot exceed `max-width` when both are specified.

Use it to keep a dialog usable on a narrow viewport:
`.dialog { min-width: 240px; }`.

### max-width

**Context:** `GuiObject`. Non-negative `px` only. Cannot be below
`min-width`.

Use it to stop a wide panel from consuming the whole screen:
`.dialog { max-width: 520px; }`.

### min-height

**Context:** `GuiObject`. Non-negative `px` only. Cannot exceed `max-height`.

Use it to keep a short control from collapsing below its readable height:
`.button { min-height: 40px; }`.

### max-height

**Context:** `GuiObject`. Non-negative `px` only. Cannot be below
`min-height`.

Use it to keep a resizable message panel within a viewport:
`.message { max-height: 360px; }`.

### display

**Context:** any non-root `GuiObject`; `ui` cannot be a flex container.
**Values:** `flex`, `none`. `flex` creates a non-wrapping Roblox list-layout
flow; `none` removes the element from that flow.

Use `flex` when child controls should participate in Mochi's layout flow and
`none` to hide a conditional row without deleting it:
`.toolbar { display: flex; }` and `.loading { display: none; }`.

### flex-direction

**Context:** flex container. **Values:** `row`, `column`. Sets the main axis.
Defaults to `row`.

Use `column` for vertically stacked form fields:
`.settings-form { display: flex; flex-direction: column; }`.

### flex-grow

**Context:** direct child of a flex container; cannot combine with absolute
positioning or `display: none`. **Values:** finite non-negative number.
Configures a Roblox `UIFlexItem`; defaults to 0.

Use a positive grow value for the flexible middle section of a toolbar:
`.toolbar-search { flex-grow: 1; }` on a direct child of the flex container.

### flex-shrink

**Context:** direct child of a flex container with the same restrictions as
`flex-grow`. **Values:** finite non-negative number. Defaults to 1.

Use `0` to keep an item from shrinking below its basis:
`.icon { flex-shrink: 0; }` on a direct flex child.

### flex-basis

**Context:** direct child of a flex container. **Values:** `auto` or a
non-negative `px`, `%`, or supported `calc()` dimension. Selects the
main-axis size before flex distribution.

Use a basis when a row should start from an intended width before grow/shrink:
`.sidebar { flex-basis: 220px; }`.

### align-self

**Context:** direct flex item. **Values:** `auto`, `start`, `center`, `end`,
`stretch`. `auto` uses the container's alignment. Other values override that
item's cross-axis alignment.

Use `align-self: center` for one button in a container whose other children
stretch: `.toolbar-action { align-self: center; }`.

### order

**Context:** direct flex item. **Values:** safe integer, including negatives.
Items are ordered numerically; ties preserve source order.

Use a negative order to move a status badge before the other flow items:
`.status-badge { order: -1; }`.

### gap

**Context:** flex container. **Values:** unitless `0` or non-negative `px`,
`%`, or supported `calc()`. Sets spacing between flow items.

Use a gap for consistent space between controls without adding margins:
`.toolbar { gap: 8px; }`.

### justify-content

**Context:** flex container. **Values:** `start`, `center`, `end`,
`space-between`. Aligns items along the main axis.

Use `space-between` to keep a title at the start and actions at the end of a
toolbar: `.toolbar { justify-content: space-between; }`.

### align-items

**Context:** flex container. **Values:** `start`, `center`, `end`, `stretch`.
Defaults to `stretch`; aligns items across the cross axis.

Use `center` to vertically align controls in a row:
`.toolbar { align-items: center; }`.

### place-content

**Context:** flex container. **Values:** `start`, `center`, `end`,
`space-between`, `stretch`. Convenience alignment shorthand interpreted by
Mochi; it is not CSS multi-value syntax.

Use `space-between` to distribute content along the flex axis:
`.toolbar { place-content: space-between; }`. This sets one Mochi alignment
value; it is not the CSS `place-content` pair shorthand.

### place-items

**Context:** flex container. **Values:** `start`, `center`, `end`, `stretch`.
Convenience shorthand for item alignment.

Use it to center all items across the flex cross-axis:
`.toolbar { place-items: center; }`.

### place-self

**Context:** direct flex item. **Values:** `auto`, `start`, `center`, `end`,
`stretch`. Convenience shorthand for self alignment.

Use it to center one direct flex child without changing its siblings:
`.toolbar-action { place-self: center; }`.

### position

**Context:** `GuiObject`. **Value:** `absolute`. Enables edge positioning
outside the parent's flex flow.

Use absolute positioning for overlays such as a dismiss button over a card:
`.dismiss { position: absolute; right: 8px; top: 8px; }`.

### left

**Context:** element with `position: absolute`. **Values:** unitless `0`, a
finite `px` or `%` offset, or finite two-term `calc()`. Cannot combine with
`right` on the same axis.

Use `left` to anchor a tooltip to the parent's left edge:
`.tooltip { position: absolute; left: 12px; }`.

### right

**Context:** absolute element. Same value grammar as `left`; cannot combine
with `left`. The value is measured from the parent's right edge.

Use `right` for an overlay aligned to the parent's right edge:
`.close { position: absolute; right: 8px; }`.

### top

**Context:** absolute element. Same value grammar as `left`; cannot combine
with `bottom`.

Use `top` to pin an overlay near the top of its parent:
`.close { position: absolute; top: 8px; }`.

### bottom

**Context:** absolute element. Same value grammar as `left`; cannot combine
with `top`. The value is measured from the parent's bottom edge.

Use `bottom` for a notification docked to the parent's lower edge:
`.toast { position: absolute; bottom: 12px; }`.

### margin

**Context:** direct flex item; cannot be used with absolute positioning or
`display: none`. **Values:** one to four non-negative `px` lengths or `0`.
Mochi lowers nonzero margins through private wrapper frames.

Use a shorthand to separate direct flex items from their neighbors:
`.toolbar-action { margin: 0 4px; }`. Margins are item spacing, not container
padding.

### margin-top

**Context and values:** same as `margin`; sets the top item margin.

Use it to separate a flex item from the row above:
`.section-title { margin-top: 8px; }`.

### margin-right

**Context and values:** same as `margin`; sets the right item margin.

Use it for a small end gap on an item not already covered by `gap`:
`.inline-icon { margin-right: 6px; }`.

### margin-bottom

**Context and values:** same as `margin`; sets the bottom item margin.

Use it to separate a direct flex item from the next row:
`.section-title { margin-bottom: 8px; }`.

### margin-left

**Context and values:** same as `margin`; sets the left item margin.

Use it to indent one item within a flex row:
`.secondary-action { margin-left: 8px; }`.

### padding

**Context:** `GuiObject`, not `ui`. **Values:** one to four non-negative
`px` lengths or `0`. Lowers to `UIPadding`.

Use padding to keep text away from a panel's border:
`.dialog { padding: 16px; }`.

### padding-top

**Context and values:** same as `padding`; sets the top inner spacing.

Use a top-only inset when the panel needs header clearance:
`.dialog { padding-top: 20px; }`.

### padding-right

**Context and values:** same as `padding`; sets the right inner spacing.

Use it when trailing content needs extra breathing room:
`.dialog { padding-right: 16px; }`.

### padding-bottom

**Context and values:** same as `padding`; sets the bottom inner spacing.

Use it to keep the final row above the panel edge:
`.dialog { padding-bottom: 20px; }`.

### padding-left

**Context and values:** same as `padding`; sets the left inner spacing.

Use it to align content with a panel's left inset:
`.dialog { padding-left: 16px; }`.

## Appearance properties

### border-radius

**Context:** `GuiObject`. **Values:** non-negative `px` or `0`. Lowers to a
uniform `UICorner` radius and updates with the parent's dimensions.

Use it to soften a panel or button without choosing a per-corner shape:
`.card { border-radius: 10px; }`.

### border

**Context:** `GuiObject`. **Grammar:** `<finite px width> solid <color>`.
Width may be zero; color uses the LUSS color grammar. Lowers to a Roblox
`UIStroke`.

Use it for a simple focus or selection outline:
`.selected { border: 2px solid #ffd166; }`.

### box-shadow

**Context:** `GuiObject`. **Grammar:** optional `inset`, then 2–4 pixel
lengths (`x y [blur [spread]]`), then a color. X and Y may be negative;
omitted blur and spread default to zero. `0` is allowed as a zero length.
Pixel lengths are converted relative to the parent. Pseudo-state shadow
changes can be used with transitions.

```luss
.panel { box-shadow: 0px 4px 12px #00000040; }
```

Use a shadow to lift a popup from the panel behind it; the fourth value is an
optional spread amount.

### background

**Context:** `GuiObject`. **Values:** supported color or `linear-gradient()`.
Gradient stops require colors and optionally percentages. See
[colors and gradients](#colors).

Use a solid color for a quiet surface, or a gradient for a highlighted card:
`.reward { background: linear-gradient(to bottom, #ffe08a, #f59e0b); }`.

### color

**Context:** text-bearing controls and inheritable text color. **Value:** a
supported LUSS color. It is resolved at compile time for descendants that
inherit color.

Use a color on a container to give its text descendants a shared default:
`.dialog { color: #f5f5f7; }`; a more specific child rule can override it.

### overflow

**Context:** `GuiObject`. **Values:** `hidden`, `visible`. Controls clipping;
use `<scroll>` for scrollable content.

Use `hidden` to clip decorative overflow at a card boundary:
`.card { overflow: hidden; }`. Use a LUML `<scroll>` element when players must
move through overflowing content.

### font-size

**Context:** text-bearing controls. **Value:** positive `px` length. This
native Roblox text property remains pixel-based.

Use a fixed pixel font size for body copy whose reading size should not track
parent geometry: `.body-copy { font-size: 16px; }`.

### font-family

**Context:** text-bearing controls. **Values:** `Gotham`, `Arial`,
`SourceSansPro`, `BuilderSans`, `FredokaOne`, `LuckiestGuy`, `Bangers`,
`GothamBold`, `GothamBlack`, `Arcade`, `Cartoon`.

Use a display font for a short heading while keeping body copy in a more
neutral family: `.hero-title { font-family: GothamBold; }`.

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

Use it for decorative class-based artwork behind a short label; use `<image>`
when the artwork is content with its own sizing/identity.

### background-size

**Context:** same class rule as `background-image`. **Values:** `cover`,
`contain`, `stretch`. Defaults to `stretch`.

Use `contain` when the entire logo must remain visible:
`.brand { background-image: url("rbxassetid://1234567890"); background-size: contain; }`.

### background-slice

**Context:** same class rule as `background-image`. **Grammar:** three
non-negative integer pixel lengths: `inset image-width image-height`. Both
source dimensions must be strictly greater than twice the inset.

Use nine-slice sizing for a resizable panel image whose corners should remain
undistorted: `.panel-art { background-image: url("rbxassetid://1234567890"); background-slice: 12px 64px 64px; }`.

## Animation and state properties

### animation

**Context:** one class selector; the named `@keyframes` must exist in the same
stylesheet. **Grammar:** `<name> <positive duration> [easing] [count |
infinite] [alternate]`. Duration is a positive number with `ms` or `s`.
Easings are `linear`, `ease-in`, `ease-out`, `ease-in-out`, `back-out`, and
`bounce-out`. The positive integer repeat count defaults to 1; `infinite`
repeats indefinitely. `alternate` reverses direction on alternate repeats.
Options may appear in any order. If omitted, easing defaults to `ease-in-out`.

Use an animation for decorative motion that should repeat without a player
hover, such as a gentle pulse:
`.reward { animation: pulse 0.6s ease-in-out infinite alternate; }`.

### transition

**Context:** one class selector. A positive duration in `ms` or `s` is
required; optional tokens are `all` and one supported easing
(`linear`, `ease-in`, `ease-out`, `ease-in-out`, `back-out`, `bounce-out`).
Transitions are generated for supported property changes in matching
`.class:hover` and `.class:active` rules. If easing is omitted, it defaults to
`ease-out`.

Use a transition for a supported visual change on hover, such as a button
background color:
`.action { transition: 0.18s ease-out; }`
`.action:hover { background: #e96789; }`.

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

Use keyframes when the visual needs intermediate states or repeated motion.
For a one-off state change, prefer `:hover`/`:active` plus `transition`.

### animation-options

Durations use positive finite numbers plus `ms` or `s`. Easing options are
`linear`, `ease-in`, `ease-out`, `ease-in-out`, `back-out`, and `bounce-out`.
Repeat options are a positive integer or `infinite`; `alternate` is optional.
An option can occur at most once in practice; repeated options overwrite the
previous value during parsing.

Example: `.action { animation: pulse 400ms ease-out 2 alternate; }` runs two
alternating repeats. Keep one duration, one easing, and one repeat option per
declaration for predictable results.

### keyframe-scale

**Values:** signed decimal number; Mochi does not clamp scale to 0–1.

Use it for a small pulse or pop; inside a keyframe stop:
`to { scale: 1.08; }`.

### keyframe-rotate

**Values:** signed finite number followed by `deg`; emitted as numeric degrees.

Use it to rotate a badge slightly during a reveal:
`to { rotate: 8deg; }`.

### keyframe-opacity

**Values:** signed decimal number. The keyframe parser does not clamp it to
0–1.

Use it to fade a visual in or out:
`from { opacity: 0; }`.

### keyframe-width

**Values:** signed decimal `px` or `%`; no `calc()` or `auto`.

Use it to animate a bar growing to its final width:
`to { width: 100%; }`.

### keyframe-height

**Values:** signed decimal `px` or `%`; no `calc()` or `auto`.

Use it to expand a reveal panel vertically:
`to { height: 180px; }`.

### keyframe-left

**Values:** signed decimal `px` or `%`; no `calc()`.

Use it to slide a notification in from the left:
`from { left: -24px; }`.

### keyframe-right

**Values:** signed decimal `px` or `%`; no `calc()`.

Use it to animate an overlay toward the parent's right edge:
`to { right: 12px; }`.

### keyframe-top

**Values:** signed decimal `px` or `%`; no `calc()`.

Use it to move a badge down into its resting position:
`from { top: -8px; }`.

### keyframe-bottom

**Values:** signed decimal `px` or `%`; no `calc()`.

Use it to move a toast upward from its lower resting edge:
`from { bottom: -16px; }`.

### keyframe-border-width

**Values:** non-negative `px`; sets the keyframed border width.

Use it to reveal a selection outline:
`to { border-width: 2px; }`.

### keyframe-border-radius

**Values:** non-negative `px`.

Use it to animate a card from square to softly rounded:
`to { border-radius: 12px; }`.

### keyframe-border-color

**Values:** six-digit hex color only (`#RRGGBB`).

Use it to shift a border from neutral to an accent:
`to { border-color: #ff9ebb; }`.

### keyframe-font-size

**Values:** non-negative `px`.

Use it to emphasize a short heading during a reward reveal:
`to { font-size: 24px; }`.

### keyframe-font-family

**Values:** supported Roblox font enum names listed under
[`font-family`](#font-family).

Use it to switch a heading to a supported display face during an animation:
`to { font-family: GothamBold; }`.

### keyframe-background

**Values:** six-digit hex color only.

Use it to animate the surface color of a panel:
`to { background: #ffd166; }`.

### keyframe-color

**Values:** six-digit hex color only.

Use it to highlight text as an action becomes available:
`to { color: #ff9ebb; }`.

### keyframe-gap

**Values:** non-negative `px`.

Use it to open the spacing between items during an emphasis animation:
`to { gap: 12px; }`.

### keyframe-padding

**Values:** one non-negative `px` value. The keyframe parser does not expand a
multi-side shorthand.

Use it to grow all four inner insets uniformly:
`to { padding: 12px; }`.

### keyframe-padding-top

**Values:** non-negative `px`.

Use it to reveal extra space above a highlighted row:
`to { padding-top: 8px; }`.

### keyframe-padding-right

**Values:** non-negative `px`.

Use it to add trailing inset during a panel transition:
`to { padding-right: 12px; }`.

### keyframe-padding-bottom

**Values:** non-negative `px`.

Use it to give the bottom edge more room as content appears:
`to { padding-bottom: 12px; }`.

### keyframe-padding-left

**Values:** non-negative `px`.

Use it to add a leading inset to an animated panel:
`to { padding-left: 12px; }`.

### keyframe-min-width

**Values:** non-negative `px`.

Use it to animate a panel's lower width bound:
`to { min-width: 240px; }`.

### keyframe-max-width

**Values:** non-negative `px`.

Use it to raise a panel's width cap during a reveal:
`to { max-width: 520px; }`.

### keyframe-min-height

**Values:** non-negative `px`.

Use it to keep an expanding message above a minimum height:
`to { min-height: 80px; }`.

### keyframe-max-height

**Values:** non-negative `px`.

Use it to animate the maximum height of a reveal container:
`to { max-height: 240px; }`.

### keyframe-z-index

**Values:** signed integer.

Use it to bring an animated overlay in front of nearby siblings:
`to { z-index: 10; }`.

### keyframe-order

**Values:** signed integer.

Use it to move one item earlier in the flex order during a keyframe:
`to { order: -1; }`.

## Custom properties

Declare variables in `:root` as `--name: value;` and use them with
`var(--name)` in supported property values. Names must start with `--` and
contain letters, digits, `_`, or `-`; the `--mochi-*` namespace is reserved.
Variables require a `:root` declaration, do not accept fallback arguments,
and report unknown or circular references.

Use tokens for colors that should stay consistent across multiple component
rules:

```luss
:root { --accent: #ff9ebb; }
.primary { background: var(--accent); }
.primary:hover { background: #e96789; }
```

## Unsupported CSS syntax

Mochi does not implement CSS Grid, floats, wrapping, arbitrary CSS
shorthands, sibling selectors, selector lists, or arbitrary Roblox properties.
The LUML `<grid>` helper creates a Roblox `UIGridLayout`; it is not CSS Grid.
Legacy `anchor`, `corner-radius`, and `stroke` declarations are rejected with
migration suggestions.
