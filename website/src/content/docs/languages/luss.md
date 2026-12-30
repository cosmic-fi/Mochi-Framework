---
title: LUSS
description: Style Mochi UI with a strict CSS-inspired stylesheet language.
category: Languages
order: 2
---

# LUSS

LUSS is Mochi's strict stylesheet language. It borrows familiar CSS syntax, but
only the selectors, properties, and value forms documented here are accepted.
Mochi validates styles in Node.js and compiles them to Roblox StyleSheets,
layout objects, and runtime bindings.

```luss
.panel {
  display: flex;
  flex-direction: column;
  gap: 12px;
  padding: 16px;
  background: #fff1f4;
  border-radius: 12px;
}

.panel > text {
  color: #242429;
}

.action:hover {
  background: #e96789;
}
```

See the complete [LUSS property reference](../reference/luss-properties) for
accepted values, contexts, and behavior for every property.

## Selectors

LUSS supports element/tag selectors (`button`), class selectors (`.primary`),
id selectors (`#title`), descendant selectors (`.panel text`), direct-child
selectors (`.panel > text`), and the `:hover` and `:active` pseudo-selectors.
Combine these forms where valid. Comma-separated selector lists, sibling
combinators, attribute selectors, and other pseudo-selectors are unsupported.

Classes become CollectionService tags on ordinary UI controls. Use the same
class name in LUML and LUSS:

```luml
<button id="buy" class="primary">Buy</button>
```

```luss
button.primary { background: #ff91ad; }
```

## Variables and colors

Declare design tokens in a `:root` rule and use `var(--name)` in supported
property values. Variables must be declared in `:root`; `var()` has no fallback
argument. Unknown and circular references are diagnostics. The `--mochi-*`
namespace is reserved.

```luss
:root {
  --accent: hsl(345, 100%, 78%);
}

.primary {
  background: var(--accent);
}
```

Mochi colors accept `transparent`, supported named colors, 3/4/6/8-digit hex,
`rgb()`/`rgba()`, and `hsl()`/`hsla()` forms. RGB channels and alpha may use
numbers or percentages; modern space/slash-alpha and comma-separated forms
are accepted. Gradient color stops use the same color parser.

## Dimensions and responsive behavior

LUSS uses `border-box` sizing. `width` and `height` accept `auto`, a
non-negative `px` or `%` dimension, or a supported `calc()` expression.
`min-width`, `max-width`, `min-height`, and `max-height` accept non-negative
`px` values only. A `calc()` expression contains two `px`/`%` terms joined by
one `+` or `-`; size dimensions must have non-negative scale and offset terms.

For geometry represented by Roblox `UDim` or `UDim2`, Mochi emits scale values
with zero offsets. A `px` term is converted at runtime to
`px / parentSize` and recalculated when its parent changes size. Percentages
remain scale fractions. This applies to element sizes and positions, flex gaps,
margins, padding, corner radii, and box shadows, including hover/active shadow
rules.

The parent size is the containing `GuiObject`, the camera viewport for
`ScreenGui`, `CanvasSize` for `SurfaceGui`, or the actual `AbsoluteSize` for
other `GuiBase2d` parents such as `BillboardGui`. Nested content inside a
`SurfaceGui` is measured in the owning SurfaceGui's canvas coordinates. A
zero-sized parent is guarded until it has usable dimensions.

This conversion preserves the authored pixel amount; it does not make
pixel-authored values grow with the viewport or add breakpoints. Use `%` and
flex layout when a value should occupy a changing fraction of its parent.
`font-size` and min/max size constraints remain pixel-based because their
Roblox properties are not `UDim`/`UDim2`. Explicit tagged `UDim` and `UDim2`
values in project manifest properties are not rewritten.

For `<billboard>` and `<surface>`, LUSS `px` does not convert the outer world
GUI `Size`; those containers use Roblox's world-GUI sizing model. Their
children still use parent-relative conversion.

## Layout and positioning

Children flow only when their parent has `display: flex`. Flex defaults to a
row, no wrapping, start justification, and stretch alignment. Use the
container properties `flex-direction`, `gap`, `justify-content`, and
`align-items`; use item properties `flex-grow`, `flex-shrink`, `flex-basis`,
`align-self`, and `order` on direct flex children. Margins also require a
direct flex item. Margins, padding, and gap are non-negative; margin/padding
shorthands accept one to four `px` lengths or unitless `0`.

`position: absolute` enables edge positioning. Use at most one edge on each
axis: `left` or `right`, and `top` or `bottom`. Edges are measured from the
corresponding parent edge; an omitted axis starts at its start edge. Layout
and sizing properties cannot be used in `:hover` or `:active` rules.

`display: none` removes an element from flex flow. `overflow: hidden` clips
descendants and `overflow: visible` allows them outside the bounds; use the
`<scroll>` element for scrollable content.

## Backgrounds and borders

`background` accepts a solid Mochi color or `linear-gradient(...)`. Gradients
accept an optional direction/angle and at least two color stops; stop positions
are percentages from 0% to 100%.

`background-image` is a separate class-based feature. Put it in a single
`.class` rule, use a quoted `url()` with a Roblox asset URI (`rbxassetid://`,
`rbxasset://`, or `rbxthumb://`), and add any size/slice options in the same
rule:

```luss
.welcome {
  background-image: url("rbxassetid://123456");
  background-size: cover;
}
```

It applies to `<frame>`, `<canvas>`, `<button>`, or `<text>` targets. This also
works for class-tagged targets within a `SurfaceGui` or `BillboardGui` whose
StyleLink uses the same stylesheet; targets added after mount are handled too.
It does not apply to the world-GUI root itself. `background-size` accepts
`cover`, `contain`, or `stretch` (default). `background-slice` accepts
`inset width height` in pixels, with each source dimension greater than twice
the inset.

`border` accepts a pixel width, the literal `solid`, and a color;
`border-radius` accepts a non-negative pixel length or `0`. `box-shadow`
accepts `[inset] x y blur [spread] color`, using `px` lengths. See the
[background and border property entries](../reference/luss-properties#background-image).

## Animations and transitions

Declare at least two stops in `@keyframes` in the same stylesheet as the rule
that uses the animation. Stops are `from`, `to`, or percentages from 0% to
100%. Animations and transitions are restricted to a single class selector.
Animation requires a positive duration; optional values include an easing,
positive repeat count or `infinite`, and `alternate`. Transition requires a
positive duration, optional easing, and applies supported changes from
`:hover` and `:active`.

The implemented keyframe properties and exact value grammar are listed in the
[animation reference](../reference/luss-properties#keyframes).

## Strict support boundary

Unsupported selectors, properties, and values produce diagnostics and are not
passed through to Roblox. `grid`, floats, flex wrapping, CSS shorthands not
listed in the reference, and logic in markup are not LUSS features. The
`<grid>` LUML helper is a distinct Roblox layout object and does not imply CSS
Grid support.

## Property reference

Every supported property has an anchor with its grammar, context, and
lowering behavior:

- Sizing: [`width`](../reference/luss-properties#width),
  [`height`](../reference/luss-properties#height),
  [`min-width`](../reference/luss-properties#min-width),
  [`max-width`](../reference/luss-properties#max-width),
  [`min-height`](../reference/luss-properties#min-height),
  [`max-height`](../reference/luss-properties#max-height).
- Flex: [`display`](../reference/luss-properties#display),
  [`flex-direction`](../reference/luss-properties#flex-direction),
  [`flex-grow`](../reference/luss-properties#flex-grow),
  [`flex-shrink`](../reference/luss-properties#flex-shrink),
  [`flex-basis`](../reference/luss-properties#flex-basis),
  [`align-self`](../reference/luss-properties#align-self),
  [`order`](../reference/luss-properties#order),
  [`gap`](../reference/luss-properties#gap),
  [`justify-content`](../reference/luss-properties#justify-content),
  [`align-items`](../reference/luss-properties#align-items),
  [`place-content`](../reference/luss-properties#place-content),
  [`place-items`](../reference/luss-properties#place-items),
  [`place-self`](../reference/luss-properties#place-self).
- Position and spacing: [`position`](../reference/luss-properties#position),
  [`left`](../reference/luss-properties#left),
  [`right`](../reference/luss-properties#right),
  [`top`](../reference/luss-properties#top),
  [`bottom`](../reference/luss-properties#bottom),
  [`margin`](../reference/luss-properties#margin),
  [`margin-top`](../reference/luss-properties#margin-top),
  [`margin-right`](../reference/luss-properties#margin-right),
  [`margin-bottom`](../reference/luss-properties#margin-bottom),
  [`margin-left`](../reference/luss-properties#margin-left),
  [`padding`](../reference/luss-properties#padding),
  [`padding-top`](../reference/luss-properties#padding-top),
  [`padding-right`](../reference/luss-properties#padding-right),
  [`padding-bottom`](../reference/luss-properties#padding-bottom),
  [`padding-left`](../reference/luss-properties#padding-left).
- Appearance: [`border-radius`](../reference/luss-properties#border-radius),
  [`border`](../reference/luss-properties#border),
  [`box-shadow`](../reference/luss-properties#box-shadow),
  [`background`](../reference/luss-properties#background),
  [`color`](../reference/luss-properties#color),
  [`overflow`](../reference/luss-properties#overflow),
  [`font-size`](../reference/luss-properties#font-size),
  [`font-family`](../reference/luss-properties#font-family).
- Background images and animation:
  [`background-image`](../reference/luss-properties#background-image),
  [`background-size`](../reference/luss-properties#background-size),
  [`background-slice`](../reference/luss-properties#background-slice),
  [`animation`](../reference/luss-properties#animation),
  [`transition`](../reference/luss-properties#transition),
  [`@keyframes`](../reference/luss-properties#keyframes),
  [animation options](../reference/luss-properties#animation-options).
