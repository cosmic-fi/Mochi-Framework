---
title: LUML Attributes
description: Accepted LUML attributes, their values, element contexts, and whether the compiler applies them.
category: Reference
order: 3
---

# LUML Attributes

The parser rejects attributes not listed for an element. **Applied** means the
compiler emits the initial property, compile-time construct, or runtime
binding. **Recognized but not applied** means parsing accepts the spelling,
but generated UI does not use its value; do not rely on it at runtime.

The `placeholder`, `camera`, `image-color`, and `image-opacity` attributes
shown by older completion data are not accepted by the current parser.

## Identity and root attributes

### name

**Elements:** `ui`, `template`, `component`. **Applied.** `ui` requires a
Luau identifier and reserves `MochiRuntime`; template names must be Luau
identifiers. Component names are matched against the imported component
definition and use the component naming convention.

```luml
<ui name="Shop">...</ui>
```

### id

**Elements:** visual/layout elements and world-GUI roots. **Applied.** Must be
unique in a UI and match `[A-Za-z_][A-Za-z0-9_]*`. Template descendants cannot
have ids. IDs power the generated handle and advanced instance references.
For `<property type="instance">`, the same attribute names the target
element's id.

### class

**Elements:** visual controls, world-GUI roots, and layout helpers.
**Applied to ordinary visual controls.** A space-separated list of style-tag
names. Each name may contain letters, digits, `_`, and `-`, and must not start
with a digit. The current emitter does not add these class tags to world-GUI
roots or helper objects, so do not rely on their `class` values for those
instances. Classes on visual descendants support LUSS selectors and runtime
helpers such as background images.

### props

**Element:** `component`. **Applied at compile time.** Declare props as a
comma-separated list of `name: string`, `name: number`, or `name: boolean`,
optionally followed by a literal default (`"text"`, a number, `true`, or
`false`). Component usages must supply required props with matching types.

```luml
<component name="Card" props="title: string, count: number = 0">
  <frame><text>{title}</text></frame>
</component>
```

### from

**Element:** `import`. **Applied at compile time.** A relative `.luml`
component path; it cannot escape the configured UI input directory.

### href

**Element:** `link`. **Applied at compile time.** A relative path to a `.luss`
file in the UI input directory. Use a direct child of `<ui>` or the root
`<component>` element.

### enum

**Element:** `property`. **Applied.** The Roblox enum type name used with
`type="enum"`. `value` supplies the member name. Mochi emits `Enum.<enum>.<value>`;
it does not verify the Roblox enum/member exists.

### type

**Element:** `property`. **Applied.** One of `boolean`, `number`, `string`,
`enum`, `color`, or `instance`. Choose a type matching the Roblox property's
expected type. For `type="instance"`, use the `id` attribute to name a UI
element; it does not accept a path to an arbitrary Roblox instance.
As a `gradient` attribute, `type` is recognized but not applied; see
[`gradient-type`](#gradient-type).

### value

**Element:** `property`. **Applied.** Supplies the typed value. Booleans use
`true`/`false`; numbers must convert to finite numbers; strings are emitted as
strings; colors use a supported color literal; enums use `enum` plus a member
name; instance references use `id`. The checker does not verify every value
against the named Roblox property type.

## Boolean attributes

These attributes accept exactly `true` or `false`. The compiler writes the
matching Roblox boolean when marked **Applied**.

### enabled

**Elements:** `ui`, `billboard`, `surface`. **Applied.** Sets the GUI root's
`Enabled` state.

### reset-on-spawn

**Element:** `ui`. **Applied.** Sets `ScreenGui.ResetOnSpawn`.

### ignore-inset

**Element:** `ui`. **Applied.** Sets `ScreenGui.IgnoreGuiInset`.

### auto-localize

**Elements:** `ui`, `frame`, `scroll`, `text`, `button`, `input`, `image`,
`canvas`, `viewport`, and `video`. **Applied.** Sets `AutoLocalize`.

### clips-descendants

**Elements:** `ui`, visual GUI elements, `billboard`, `surface`. **Applied.**
Sets `ClipsDescendants`.

### visible

**Elements:** visual GUI elements. **Applied.** Sets `Visible`.

### active

**Elements:** visual GUI elements and `billboard`. **Applied.** Sets `Active`.

### selectable

**Elements:** `frame`, `scroll`, `text`, `button`, `input`, `image`, `canvas`,
`viewport`, and `video`. **Applied.** Sets `Selectable`.

### interactable

**Elements:** visual GUI elements. **Applied.** Sets `Interactable`.

### rich-text

**Elements:** `text`, `button`, `input`. **Applied.** Enables rich-text
interpretation for the control's `Text`.

### text-wrapped

**Elements:** `text`, `button`, `input`. **Applied.** Sets `TextWrapped`.

### text-scaled

**Elements:** `text`, `button`, `input`. **Applied.** Sets `TextScaled`.

### text-editable

**Element:** `input`. **Applied.** Sets `TextEditable`.

### clear-text-on-focus

**Element:** `input`. **Applied.** Sets `ClearTextOnFocus`.

### multi-line

**Element:** `input`. **Applied.** Sets `MultiLine`.

### scrolling-enabled

**Element:** `scroll`. **Applied.** Enables or disables scrolling.

### looped

**Element:** `video`. **Applied.** Sets `VideoFrame.Looped`.

### playing

**Element:** `video`. **Applied.** Sets the initial `Playing` state. Asset
permissions and playback support are controlled by Roblox.

### always-on-top

**Elements:** `billboard`, `surface`. **Applied.** Sets `AlwaysOnTop`.

### animated

**Element:** `pages`. **Recognized but not applied.** Use runtime Luau to
configure the page layout.

### circular

**Element:** `pages`. **Recognized but not applied.**

### fill-empty-space-columns

**Element:** `table`. **Recognized but not applied.**

### fill-empty-space-rows

**Element:** `table`. **Recognized but not applied.**

### gamepad-input-enabled

**Element:** `pages`. **Recognized but not applied.**

### scroll-wheel-input-enabled

**Element:** `pages`. **Recognized but not applied.**

### touch-input-enabled

**Element:** `pages`. **Recognized but not applied.**

## Numeric attributes

The checker validates finite numeric syntax only for the attributes explicitly
noted. For the others, use a finite number: their values are converted during
emission, but malformed input may produce invalid generated code or fail when
the UI module loads.

### display-order

**Element:** `ui`. **Applied.** Finite number assigned to `DisplayOrder`.

### z-index

**Elements:** visual GUI elements. **Applied.** Finite number assigned to
`ZIndex`.

### rotation

**Elements:** visual GUI elements. **Applied.** Finite number in degrees
assigned to `Rotation`.

### scroll-bar-thickness

**Element:** `scroll`. **Applied.** Finite number assigned to
`ScrollBarThickness`.

### volume

**Element:** `video`. **Applied.** Number from 0 to 1 inclusive.

### brightness

**Elements:** `billboard`, `surface`. **Applied.** Finite number assigned to
`Brightness`.

### max-distance

**Elements:** `billboard`, `surface`. **Applied.** Finite number assigned to
`MaxDistance`.

### light-influence

**Elements:** `billboard`, `surface`. **Applied.** Finite number assigned to
`LightInfluence`.

### pixels-per-stud

**Element:** `surface`. **Applied.** Finite number assigned to
`PixelsPerStud`.

### tool-punch-through-distance

**Element:** `surface`. **Applied.** Finite number assigned to
`ToolPunchThroughDistance`.

### z-offset

**Element:** `surface`. **Applied.** Finite number assigned to `ZOffset`.

### opacity

**Element:** `canvas`. **Recognized but not applied.** Although the parser
validates a number from 0 to 1, the current emitter does not assign group
transparency.

### ratio

**Element:** `aspect-ratio`. **Applied.** Finite numeric value assigned to
`AspectRatio`. The checker does not validate its numeric syntax or range; use
a positive finite number.

### thickness

**Element:** `stroke`. **Applied.** Finite number assigned to `Thickness`.
The checker does not validate its numeric syntax or range; use a finite
non-negative value as expected by Roblox.

### min-text-size

**Element:** `text-size-constraint`. **Applied.** Finite numeric value assigned
to `MinTextSize`. The checker does not validate numeric syntax or range; use a
non-negative finite number.

### max-text-size

**Element:** `text-size-constraint`. **Applied.** Finite numeric value
assigned to `MaxTextSize`. The checker does not validate numeric syntax or
range; use a non-negative finite number.

### grow-ratio

**Element:** `flex-item`. **Recognized but not applied.** Use LUSS
`flex-grow` on a direct child of a flex container.

### shrink-ratio

**Element:** `flex-item`. **Recognized but not applied.** Use LUSS
`flex-shrink` on a direct child of a flex container.

### tween-time

**Element:** `pages`. **Recognized but not applied.**

## Enum-like and string attributes

These values are emitted into Roblox enum lookups, but Mochi does not validate
the enum member in the checker. A typo can therefore become a runtime error
when the generated module is loaded.

### z-index-behavior

**Element:** `ui`. **Applied.** Accepted values are `Sibling` and `Global`.

### text-truncate

**Elements:** `text`, `button`. **Applied.** Accepted values: `None`,
`AtEnd`, `SplitWord`.

### automatic-canvas-size

**Element:** `scroll`. **Applied.** Accepted values: `None`, `X`, `Y`, `XY`.

### scroll-direction

**Element:** `scroll`. **Applied.** Accepted values: `XY`, `X`, `Y`.

### elastic-behavior

**Element:** `scroll`. **Applied.** Accepted values: `Never`, `Always`,
`WhenScrollable`.

### scale-type

**Element:** `image`. **Applied.** Accepted values: `Stretch`, `Slice`,
`Tile`, `Fit`, `Crop`.

### sizing-mode

**Element:** `surface`. **Applied.** Roblox `SurfaceGuiSizingMode` member
name. Mochi does not validate the member.

### fill-direction

**Elements:** `grid`, `table`, `pages`. **Applied.** Roblox `FillDirection`
member name; Mochi does not validate it.

### horizontal-alignment

**Elements:** `grid`, `table`, `pages`. **Applied.** Roblox
`HorizontalAlignment` member name; Mochi does not validate it.

### vertical-alignment

**Elements:** `grid`, `table`, `pages`. **Applied.** Roblox
`VerticalAlignment` member name; Mochi does not validate it.

### sort-order

**Elements:** `grid`, `table`, `pages`. **Applied.** Roblox `SortOrder` member
name; Mochi does not validate it.

### easing-direction

**Element:** `pages`. **Recognized but not applied.**

### easing-style

**Element:** `pages`. **Recognized but not applied.**

### major-axis

**Element:** `table`. **Recognized but not applied.**

### start-corner

**Element:** `grid`. **Recognized but not applied.**

### aspect-type

**Element:** `aspect-ratio`. **Recognized but not applied.**

### dominant-axis

**Element:** `aspect-ratio`. **Recognized but not applied.**

### flex-mode

**Element:** `flex-item`. **Recognized but not applied.** Use LUSS flex-item
properties for the currently supported behavior.

### item-line-alignment

**Element:** `flex-item`. **Recognized but not applied.** Use LUSS
`align-self` on a direct flex item.

### apply-stroke-mode

**Element:** `stroke`. **Recognized but not applied.**

### line-join-mode

**Element:** `stroke`. **Recognized but not applied.**

### stroke-sizing-mode

**Element:** `stroke`. **Recognized but not applied.**

### tile-mode

**Element:** `gradient`. **Recognized but not applied.**

### gradient-type

**Element:** `gradient`. **Recognized but not applied.**

## Pixel dimensions and compound attributes

These helper attributes are not CSS values: they initialize Roblox helper
objects. Only the applied entries below should be used for runtime behavior.

### radius

**Element:** `corner`. **Applied.** Use a non-negative pixel amount such as
`8px`. The checker does not validate the unit or numeric range; the emitter
parses a positive numeric prefix and updates the radius relative to the parent
size. This is a uniform radius; use LUSS `border-radius` for supported styling.

### top-left-radius

**Element:** `corner`. **Recognized but not applied.**

### top-right-radius

**Element:** `corner`. **Recognized but not applied.**

### bottom-left-radius

**Element:** `corner`. **Recognized but not applied.**

### bottom-right-radius

**Element:** `corner`. **Recognized but not applied.**

### top

**Element:** `padding`. **Applied** as a non-negative pixel amount converted
relative to the parent height. The parser does not validate its numeric form;
use a non-negative pixel value.

### right

**Element:** `padding`. **Applied** as a non-negative pixel amount converted
relative to the parent width. The parser does not validate its numeric form;
use a non-negative pixel value.

### bottom

**Element:** `padding`. **Applied** as a non-negative pixel amount converted
relative to the parent height. The parser does not validate its numeric form;
use a non-negative pixel value.

### left

**Element:** `padding`. **Applied** as a non-negative pixel amount converted
relative to the parent width. The parser does not validate its numeric form;
use a non-negative pixel value.

### cell-size

**Element:** `grid`. **Recognized but not applied.**

### cell-padding

**Element:** `grid`. **Recognized but not applied.**

### fill-direction-max-cells

**Element:** `grid`. **Recognized but not applied.**

### padding

**Elements:** `table`, `pages`. **Recognized but not applied** in both
contexts. This markup attribute is distinct from the LUSS `padding` property.

### min-size

**Element:** `size-constraint`. **Recognized but not applied.**

### max-size

**Element:** `size-constraint`. **Recognized but not applied.**

### color

**Element:** `stroke`. **Recognized but not applied.** Use LUSS `border` for
the supported simple outline.

### transparency

**Element:** `stroke`. **Recognized but not applied.**

### scale

**Element:** `gradient`. **Recognized but not applied.**

### offset

**Element:** `gradient`. **Recognized but not applied.**

### group-color

**Element:** `canvas`. **Recognized but not applied.**

### canvas-size

**Element:** `surface`. **Recognized but not applied.** Configure
`SurfaceGui.CanvasSize` in runtime Luau if needed.

## Asset and world-GUI bindings

### src

**Elements:** `image`, `video`. **Applied.** Required by both elements and
assigned to `Image` or `Video`. The checker treats it as a string; use a
Roblox-supported asset URI such as `rbxassetid://...`.

### adornee

**Elements:** `billboard`, `surface`. **Applied.** Required. Supplies a
Mochi-supported instance path, such as `workspace.SignPart`, used as the
world-GUI target. A `BillboardGui` receives it as `Adornee`; both world-GUI
types are parented to the target.

## Notes about data and runtime behavior

The emitted properties are initialization, not bindings to later changes in
the markup file. Generated modules create fresh instances each time they are
mounted. The `id` and `class` attributes are applied by the generated module;
classes are Roblox style tags, not a general HTML/CSS cascade for properties
outside Mochi's documented LUSS set.

Use the [element reference](./luml-elements) for tag structure and
[LUSS properties](./luss-properties) for stylesheet layout and visual values.
