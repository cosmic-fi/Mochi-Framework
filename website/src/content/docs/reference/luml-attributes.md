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
<ui name="Shop">
  <frame />
</ui>
```

Use the `name` you plan to require from Luau; it becomes the generated module
name, for example `require(ReplicatedStorage.MochiUI.Shop)`.

### id

**Elements:** visual/layout elements and world-GUI roots. **Applied.** Must be
unique in a UI and match `[A-Za-z_][A-Za-z0-9_]*`. Template descendants cannot
have ids. IDs power the generated handle and advanced instance references.
For an instance-typed `<property>`, the same attribute names the target
element's id.

Use an id when Luau needs a stable handle to a particular control:
`<button id="confirm">Confirm</button>` becomes `ui.confirm` after mounting.

### class

**Elements:** visual controls, world-GUI roots, and layout helpers.
**Applied to ordinary visual controls.** A space-separated list of style-tag
names. Each name may contain letters, digits, `_`, and `-`, and must not start
with a digit. The current emitter does not add these class tags to world-GUI
roots or helper objects, so do not rely on their `class` values for those
instances. Classes on visual descendants support LUSS selectors and runtime
helpers such as background images.

Use classes for reusable style roles rather than one-off instance lookup:
`<frame class="inventory-card featured"><text>Iron sword</text></frame>` can
match `.inventory-card` and `.featured` LUSS rules. Prefer ordinary visual
descendants for class-based runtime helpers; helper-object and world-root
classes are not emitted.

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

Use props for data that varies between instances, such as a card title or
quantity. Defaults keep optional presentation values local to the component.

### from

**Element:** `import`. **Applied at compile time.** A relative `.luml`
component path; it cannot escape the configured UI input directory.

Example: `<import name="Card" from="./Card.luml" />` includes a neighboring
component source file. The path is relative to the importing `.luml` file.

### href

**Element:** `link`. **Applied at compile time.** A relative path to a `.luss`
file in the UI input directory. Use a direct child of `<ui>` or the root
`<component>` element.

Example: `<link href="./theme.luss" />` lets a screen keep styles in a separate
file. See the [link element example](./luml-elements#link).

### enum

**Element:** `property`. **Applied.** The Roblox enum type name used with
`type="enum"`. `value` supplies the member name. Mochi emits `Enum.<enum>.<value>`;
it does not verify the Roblox enum/member exists.

Example: `<property name="Font" type="enum" enum="Font" value="Gotham" />`
sets an enum-valued property; use the exact Roblox enum type and member names.

### type

**Element:** `property`. **Applied.** One of `boolean`, `number`, `string`,
`enum`, `color`, or `instance`. Choose a type matching the Roblox property's
expected type. For `type="instance"`, use the `id` attribute to name a UI
element; it does not accept a path to an arbitrary Roblox instance.
As a `gradient` attribute, `type` is recognized but not applied; see
[`gradient-type`](#gradient-type).

Example: `<property name="Visible" type="boolean" value="true" />` chooses the
value parser for a boolean property. Do not use `type="instance"` with a
world path; reference another element by its `id`.

### value

**Element:** `property`. **Applied.** Supplies the typed value. Booleans use
`true`/`false`; numbers must convert to finite numbers; strings are emitted as
strings; colors use a supported color literal; enums use `enum` plus a member
name; instance references use `id`. The checker does not verify every value
against the named Roblox property type.

Use the value that matches the declared type and Roblox property:
`<property name="BackgroundTransparency" type="number" value="0.2" />` is
appropriate for a transparency property, but not for a boolean one.

## Boolean attributes

These attributes accept exactly `true` or `false`. The compiler writes the
matching Roblox boolean when marked **Applied**.

### enabled

**Elements:** `ui`, `billboard`, `surface`. **Applied.** Sets the GUI root's
`Enabled` state.

Use `enabled="false"` to load a world GUI without showing it until a client
script is ready: `<billboard adornee="workspace.Sign" enabled="false"><text>Sign</text></billboard>`.

### reset-on-spawn

**Element:** `ui`. **Applied.** Sets `ScreenGui.ResetOnSpawn`.

Use `false` for a persistent menu that should survive character respawns:
`<ui name="Inventory" reset-on-spawn="false" />`.

### ignore-inset

**Element:** `ui`. **Applied.** Sets `ScreenGui.IgnoreGuiInset`.

Use `true` when a full-screen background should extend behind Roblox's top
bar: `<ui name="Title" ignore-inset="true" />`.

### auto-localize

**Elements:** `ui`, `frame`, `scroll`, `text`, `button`, `input`, `image`,
`canvas`, `viewport`, and `video`. **Applied.** Sets `AutoLocalize`.

Use `false` only for intentionally non-localized text, such as a player name:
`<text auto-localize="false">Builder42</text>`.

### clips-descendants

**Elements:** `ui`, visual GUI elements, `billboard`, `surface`. **Applied.**
Sets `ClipsDescendants`.

Use it when children must be cropped at a panel boundary:
`<frame clips-descendants="true"><text>Panel content</text></frame>`.

### visible

**Elements:** visual GUI elements. **Applied.** Sets `Visible`.

Use `false` for a tooltip that exists but should appear only after a state
change: `<frame id="tooltip" visible="false"><text>Help</text></frame>`.

### active

**Elements:** visual GUI elements and `billboard`. **Applied.** Sets `Active`.

Use it when a frame should participate in input handling:
`<frame id="drag_surface" active="true" />`.

### selectable

**Elements:** `frame`, `scroll`, `text`, `button`, `input`, `image`, `canvas`,
`viewport`, and `video`. **Applied.** Sets `Selectable`.

Use it when gamepad users should be able to focus a non-button control:
`<frame selectable="true" />`.

### interactable

**Elements:** visual GUI elements. **Applied.** Sets `Interactable`.

Use `false` to temporarily disable a visible action while a modal is open:
`<button interactable="false">Continue</button>`.

### rich-text

**Elements:** `text`, `button`, `input`. **Applied.** Enables rich-text
interpretation for the control's `Text`.

Use it when text is assigned from Luau and intentionally contains Roblox rich
text tags. Markup itself treats angle brackets as elements:

```luml
<text id="rarity" rich-text="true">Epic</text>
```

```lua
ui.rarity.Text = "<b>Epic</b>"
```

### text-wrapped

**Elements:** `text`, `button`, `input`. **Applied.** Sets `TextWrapped`.

Use wrapping for paragraphs in a width-constrained panel:
`<text text-wrapped="true">The next round starts soon</text>`.

### text-scaled

**Elements:** `text`, `button`, `input`. **Applied.** Sets `TextScaled`.

Use scaling when text should fit its control bounds; pair it with a
`text-size-constraint` when readable minimum and maximum sizes matter:
`<text text-scaled="true">Round starts soon</text>`.

### text-editable

**Element:** `input`. **Applied.** Sets `TextEditable`.

Use `false` for a TextBox that displays a value but should not accept edits:
`<input text-editable="false" />`.

### clear-text-on-focus

**Element:** `input`. **Applied.** Sets `ClearTextOnFocus`.

Use `true` for a search field whose old query should be discarded on focus:
`<input clear-text-on-focus="true" />`. Keep it `false` when players may need
to revise the current value.

### multi-line

**Element:** `input`. **Applied.** Sets `MultiLine`.

Use it for notes or chat content that may span lines:
`<input multi-line="true" text-wrapped="true" />`.

### scrolling-enabled

**Element:** `scroll`. **Applied.** Enables or disables scrolling.

Use `false` when the control should clip content without allowing scroll input:
`<scroll scrolling-enabled="false" />`.

### looped

**Element:** `video`. **Applied.** Sets `VideoFrame.Looped`.

Use `true` for ambient looping media and `false` for a one-shot clip:
`<video src="rbxassetid://1234567890" looped="true" />`.

### playing

**Element:** `video`. **Applied.** Sets the initial `Playing` state. Asset
permissions and playback support are controlled by Roblox.

Use `false` to wait for player input or client setup before starting:
`<video id="intro_clip" src="rbxassetid://1234567890" playing="false" />`.

### always-on-top

**Elements:** `billboard`, `surface`. **Applied.** Sets `AlwaysOnTop`.

Use it for an important world prompt that should remain readable over nearby
geometry: `<billboard adornee="workspace.Npc.Head" always-on-top="true"><text>Talk</text></billboard>`.

### animated

**Element:** `pages`. **Recognized but not applied.** Use runtime Luau to
configure the page layout.

Example syntax: `<pages animated="true" />` is accepted but does not animate
the layout. Configure the emitted `UIPageLayout` from Luau instead.

### circular

**Element:** `pages`. **Recognized but not applied.**

Example syntax: `<pages circular="true" />` currently has no runtime effect;
configure circular page navigation in Luau if the experience needs it.

### fill-empty-space-columns

**Element:** `table`. **Recognized but not applied.**

Example syntax: `<table fill-empty-space-columns="true" />` leaves the default
table behavior unchanged. Configure `UITableLayout` in Luau if empty-space
filling is required.

### fill-empty-space-rows

**Element:** `table`. **Recognized but not applied.**

Example syntax: `<table fill-empty-space-rows="true" />` leaves the default
table behavior unchanged; use runtime Luau for this Roblox setting.

### gamepad-input-enabled

**Element:** `pages`. **Recognized but not applied.**

Example syntax: `<pages gamepad-input-enabled="true" />` does not enable page
input. Configure the emitted `UIPageLayout` from Luau instead.

### scroll-wheel-input-enabled

**Element:** `pages`. **Recognized but not applied.**

Example syntax: `<pages scroll-wheel-input-enabled="true" />` has no runtime
effect; configure the corresponding page-layout input setting from Luau.

### touch-input-enabled

**Element:** `pages`. **Recognized but not applied.**

Example syntax: `<pages touch-input-enabled="true" />` has no runtime effect;
configure the corresponding page-layout input setting from Luau.

## Numeric attributes

The checker validates finite numeric syntax only for the attributes explicitly
noted. For the others, use a finite number: their values are converted during
emission, but malformed input may produce invalid generated code or fail when
the UI module loads.

### display-order

**Element:** `ui`. **Applied.** Finite number assigned to `DisplayOrder`.

Use it to keep a modal above a HUD ScreenGui; higher display orders render
later: `<ui name="PauseMenu" display-order="20" />`.

### z-index

**Elements:** visual GUI elements. **Applied.** Finite number assigned to
`ZIndex`.

Use it to raise a tooltip above its sibling controls:
`<text id="tooltip" z-index="10">Press E to interact</text>`.

### rotation

**Elements:** visual GUI elements. **Applied.** Finite number in degrees
assigned to `Rotation`.

Use small rotations for a deliberately angled badge or icon:
`<image src="rbxassetid://1234567890" rotation="-8" />`.

### scroll-bar-thickness

**Element:** `scroll`. **Applied.** Finite number assigned to
`ScrollBarThickness`.

Use a thicker bar when a touch player needs a larger visible scroll target:
`<scroll scroll-bar-thickness="10" />`.

### volume

**Element:** `video`. **Applied.** Number from 0 to 1 inclusive.

Use a value below `1` to balance a clip against game audio:
`<video src="rbxassetid://1234567890" volume="0.35" />`.

### brightness

**Elements:** `billboard`, `surface`. **Applied.** Finite number assigned to
`Brightness`.

Use a lower value for a world label that should blend with scene lighting:
`<surface adornee="workspace.Sign" brightness="0.5"><text>Shop</text></surface>`.

### max-distance

**Elements:** `billboard`, `surface`. **Applied.** Finite number assigned to
`MaxDistance`.

Use it to avoid displaying a world prompt when the player is far away:
`<billboard adornee="workspace.Npc.Head" max-distance="60"><text>Talk</text></billboard>`.

### light-influence

**Elements:** `billboard`, `surface`. **Applied.** Finite number assigned to
`LightInfluence`.

Use a low value when a label should stay legible in dark or changing lighting:
`<billboard adornee="workspace.Sign" light-influence="0.2"><text>Exit</text></billboard>`.

### pixels-per-stud

**Element:** `surface`. **Applied.** Finite number assigned to
`PixelsPerStud`.

Use this to tune how many UI pixels represent one stud on a world surface:
`<surface adornee="workspace.Terminal" pixels-per-stud="50"><text>Terminal UI</text></surface>`.

### tool-punch-through-distance

**Element:** `surface`. **Applied.** Finite number assigned to
`ToolPunchThroughDistance`.

Use it when deciding how far a tool ray may pass through the SurfaceGui:
`<surface adornee="workspace.Terminal" tool-punch-through-distance="0"><text>Terminal UI</text></surface>`.

### z-offset

**Element:** `surface`. **Applied.** Finite number assigned to `ZOffset`.

Use a small offset to separate overlapping SurfaceGuis on a part:
`<surface adornee="workspace.Sign" z-offset="0.01"><text>Open</text></surface>`.

### opacity

**Element:** `canvas`. **Recognized but not applied.** Although the parser
validates a number from 0 to 1, the current emitter does not assign group
transparency.

Example syntax: `<canvas opacity="0.5"><text>Badge</text></canvas>` is accepted
but does not change opacity. After mounting, set the CanvasGroup's
`GroupTransparency` in Luau instead.

### ratio

**Element:** `aspect-ratio`. **Applied.** Finite numeric value assigned to
`AspectRatio`. The checker does not validate its numeric syntax or range; use
a positive finite number.

Use `1` for square content or `1.7778` for a 16:9 preview:
`<aspect-ratio ratio="1" />`. Parent this helper to the GUI object whose shape
it should constrain.

### thickness

**Element:** `stroke`. **Applied.** Finite number assigned to `Thickness`.
The checker does not validate its numeric syntax or range; use a finite
non-negative value as expected by Roblox.

Use it to tune the width of a `UIStroke`; pair it with `enabled="true"`:
`<stroke enabled="true" thickness="2" />`. For a stylesheet outline, prefer
LUSS `border`.

### min-text-size

**Element:** `text-size-constraint`. **Applied.** Finite numeric value assigned
to `MinTextSize`. The checker does not validate numeric syntax or range; use a
non-negative finite number.

Use it as the lower readability bound when `text-scaled="true"`:
`<text-size-constraint min-text-size="14" />`. See the
[text-size constraint example](./luml-elements#text-size-constraint) for the
runtime parenting required by LUML's content rules.

### max-text-size

**Element:** `text-size-constraint`. **Applied.** Finite numeric value
assigned to `MaxTextSize`. The checker does not validate numeric syntax or
range; use a non-negative finite number.

Use it as the upper bound for scaled headings:
`<text-size-constraint max-text-size="28" />`. See the
[text-size constraint example](./luml-elements#text-size-constraint) for the
runtime parenting required by LUML's content rules.

### grow-ratio

**Element:** `flex-item`. **Recognized but not applied.** Use LUSS
`flex-grow` on a direct child of a flex container.

Example syntax: `<flex-item grow-ratio="1" />` is accepted, but the ratio is
ignored. Put `flex-grow: 1` on the actual direct child in LUSS instead.

### shrink-ratio

**Element:** `flex-item`. **Recognized but not applied.** Use LUSS
`flex-shrink` on a direct child of a flex container.

Example syntax: `<flex-item shrink-ratio="0" />` is accepted, but does not
change shrinking. Put `flex-shrink: 0` on the actual flex child in LUSS.

### tween-time

**Element:** `pages`. **Recognized but not applied.**

Example syntax: `<pages tween-time="0.3" />` does not set the page transition
duration. Configure `UIPageLayout.TweenTime` from Luau.

## Enum-like and string attributes

These values are emitted into Roblox enum lookups, but Mochi does not validate
the enum member in the checker. A typo can therefore become a runtime error
when the generated module is loaded.

### z-index-behavior

**Element:** `ui`. **Applied.** Accepted values are `Sibling` and `Global`.

Use `Sibling` when overlapping order should stay within one ScreenGui:
`<ui name="Hud" z-index-behavior="Sibling" />`. Choose `Global` only when
display order should also affect sibling ScreenGuis.

### text-truncate

**Elements:** `text`, `button`. **Applied.** Accepted values: `None`,
`AtEnd`, `SplitWord`.

Use `AtEnd` when a long label should end with an ellipsis instead of wrapping:
`<text text-truncate="AtEnd">A very long player title</text>`.

### automatic-canvas-size

**Element:** `scroll`. **Applied.** Accepted values: `None`, `X`, `Y`, `XY`.

Use `Y` when content is a vertical list and should size its canvas vertically:
`<scroll automatic-canvas-size="Y"><text>Quest row</text></scroll>`.

### scroll-direction

**Element:** `scroll`. **Applied.** Accepted values: `XY`, `X`, `Y`.

Use `Y` for a vertically scrolling inventory:
`<scroll scroll-direction="Y"><text>Inventory item</text></scroll>`.

### elastic-behavior

**Element:** `scroll`. **Applied.** Accepted values: `Never`, `Always`,
`WhenScrollable`.

Use `WhenScrollable` to allow elastic movement only when the list has
overflowing content: `<scroll elastic-behavior="WhenScrollable" />`.

### scale-type

**Element:** `image`. **Applied.** Accepted values: `Stretch`, `Slice`,
`Tile`, `Fit`, `Crop`.

Use `Fit` to keep an item's full icon visible inside its bounds:
`<image src="rbxassetid://1234567890" scale-type="Fit" />`.

### sizing-mode

**Element:** `surface`. **Applied.** Roblox `SurfaceGuiSizingMode` member
name. Mochi does not validate the member.

Example: `<surface adornee="workspace.Screen" sizing-mode="PixelsPerStud"><text>Control panel</text></surface>`
selects the native SurfaceGui sizing mode. Use a valid member for the Roblox
enum; Mochi does not catch a misspelling before runtime.

### fill-direction

**Elements:** `grid`, `table`, `pages`. **Applied.** Roblox `FillDirection`
member name; Mochi does not validate it.

Use `Horizontal` for a row-oriented layout:
`<grid fill-direction="Horizontal" />`.

### horizontal-alignment

**Elements:** `grid`, `table`, `pages`. **Applied.** Roblox
`HorizontalAlignment` member name; Mochi does not validate it.

Use `Center` to center the layout's child cells horizontally:
`<grid horizontal-alignment="Center" />`.

### vertical-alignment

**Elements:** `grid`, `table`, `pages`. **Applied.** Roblox
`VerticalAlignment` member name; Mochi does not validate it.

Use `Center` when cells should align around the middle of their row:
`<grid vertical-alignment="Center" />`.

### sort-order

**Elements:** `grid`, `table`, `pages`. **Applied.** Roblox `SortOrder` member
name; Mochi does not validate it.

Use `LayoutOrder` when child order should follow each instance's
`LayoutOrder`: `<grid sort-order="LayoutOrder" />`.

### easing-direction

**Element:** `pages`. **Recognized but not applied.**

Example syntax: `<pages easing-direction="InOut" />` is accepted but does not
set easing. Configure the page transition from Luau.

### easing-style

**Element:** `pages`. **Recognized but not applied.**

Example syntax: `<pages easing-style="Quad" />` currently has no effect. Set
the Roblox easing style through the runtime `UIPageLayout` instead.

### major-axis

**Element:** `table`. **Recognized but not applied.**

Example syntax: `<table major-axis="RowMajor" />` does not choose the table's
major axis. Configure the `UITableLayout` from Luau if this matters.

### start-corner

**Element:** `grid`. **Recognized but not applied.**

Example syntax: `<grid start-corner="TopLeft" />` leaves the native default
unchanged. Set the grid helper's start corner from Luau instead.

### aspect-type

**Element:** `aspect-ratio`. **Recognized but not applied.**

Example syntax: `<aspect-ratio aspect-type="ScaleWithParentSize" />` does not
select an aspect mode. The applied `ratio` is the only LUML setting for this
helper today.

### dominant-axis

**Element:** `aspect-ratio`. **Recognized but not applied.**

Example syntax: `<aspect-ratio dominant-axis="Width" />` does not choose the
dominant axis. Set that property from Luau when required.

### flex-mode

**Element:** `flex-item`. **Recognized but not applied.** Use LUSS flex-item
properties for the currently supported behavior.

Example syntax: `<flex-item flex-mode="Fill" />` does not change sizing. Use
LUSS `flex-grow`, `flex-shrink`, or `flex-basis` on the direct flex child.

### item-line-alignment

**Element:** `flex-item`. **Recognized but not applied.** Use LUSS
`align-self` on a direct flex item.

Example syntax: `<flex-item item-line-alignment="Center" />` does not align
the item. Use `align-self: center` in LUSS on the actual direct child.

### apply-stroke-mode

**Element:** `stroke`. **Recognized but not applied.**

Example syntax: `<stroke apply-stroke-mode="Border" />` does not change the
stroke mode. Use LUSS `border` for the supported outline behavior.

### line-join-mode

**Element:** `stroke`. **Recognized but not applied.**

Example syntax: `<stroke line-join-mode="Round" />` currently has no effect;
configure the `UIStroke` from Luau if the line join is important.

### stroke-sizing-mode

**Element:** `stroke`. **Recognized but not applied.**

Example syntax: `<stroke stroke-sizing-mode="FixedSize" />` does not set the
stroke sizing mode. Use LUSS `border` for a supported simple border.

### tile-mode

**Element:** `gradient`. **Recognized but not applied.**

Example syntax: `<gradient tile-mode="Tile" />` does not tile the gradient.
Use a LUSS `linear-gradient()` background or configure `UIGradient` in Luau.

### gradient-type

**Element:** `gradient`. **Recognized but not applied.**

Example syntax: `<gradient type="Linear" />` does not set the gradient type.
For a stylesheet gradient, use LUSS `background: linear-gradient(...)`.

## Pixel dimensions and compound attributes

These helper attributes are not CSS values: they initialize Roblox helper
objects. Only the applied entries below should be used for runtime behavior.

### radius

**Element:** `corner`. **Applied.** Use a non-negative pixel amount such as
`8px`. The checker does not validate the unit or numeric range; the emitter
parses a positive numeric prefix and updates the radius relative to the parent
size. This is a uniform radius; use LUSS `border-radius` for supported styling.

Use it for one consistent corner radius on a helper object:
`<corner radius="8px" />`.

### top-left-radius

**Element:** `corner`. **Recognized but not applied.**

Example syntax: `<corner top-left-radius="4px" />` is accepted but does not
round this corner independently. Use the uniform `radius` attribute or LUSS
`border-radius`.

### top-right-radius

**Element:** `corner`. **Recognized but not applied.**

Example syntax: `<corner top-right-radius="4px" />` has no runtime effect.
The applied helper setting is one uniform `radius`.

### bottom-left-radius

**Element:** `corner`. **Recognized but not applied.**

Example syntax: `<corner bottom-left-radius="4px" />` has no runtime effect.
Use LUSS `border-radius` for the supported rounded style.

### bottom-right-radius

**Element:** `corner`. **Recognized but not applied.**

Example syntax: `<corner bottom-right-radius="4px" />` has no runtime effect.
Use LUSS `border-radius` for the supported rounded style.

### top

**Element:** `padding`. **Applied** as a non-negative pixel amount converted
relative to the parent height. The parser does not validate its numeric form;
use a non-negative pixel value.

Use it for vertical inner spacing: `<padding top="12px" />`.

### right

**Element:** `padding`. **Applied** as a non-negative pixel amount converted
relative to the parent width. The parser does not validate its numeric form;
use a non-negative pixel value.

Use it for right-side inner spacing: `<padding right="16px" />`.

### bottom

**Element:** `padding`. **Applied** as a non-negative pixel amount converted
relative to the parent height. The parser does not validate its numeric form;
use a non-negative pixel value.

Use it for vertical inner spacing below content: `<padding bottom="12px" />`.

### left

**Element:** `padding`. **Applied** as a non-negative pixel amount converted
relative to the parent width. The parser does not validate its numeric form;
use a non-negative pixel value.

Use it for left-side inner spacing: `<padding left="16px" />`.

### cell-size

**Element:** `grid`. **Recognized but not applied.**

Example syntax: `<grid cell-size="64, 64" />` does not set cell dimensions.
Set `UIGridLayout.CellSize` from Luau; LUSS sizing is not a substitute for
this native grid property.

### cell-padding

**Element:** `grid`. **Recognized but not applied.**

Example syntax: `<grid cell-padding="8, 8" />` does not add spacing between
cells. Configure `UIGridLayout.CellPadding` from Luau.

### fill-direction-max-cells

**Element:** `grid`. **Recognized but not applied.**

Example syntax: `<grid fill-direction-max-cells="4" />` does not limit the
number of cells on the fill axis. Set `FillDirectionMaxCells` in Luau.

### padding

**Elements:** `table`, `pages`. **Recognized but not applied** in both
contexts. This markup attribute is distinct from the LUSS `padding` property.

Example syntax: `<pages padding="8px" />` is ignored. For padding on a
container, use a LUSS `padding` rule on the containing `frame`.

### min-size

**Element:** `size-constraint`. **Recognized but not applied.**

Example syntax: `<size-constraint min-size="120, 80" />` does not constrain
the instance. Use LUSS `min-width` and `min-height` instead.

### max-size

**Element:** `size-constraint`. **Recognized but not applied.**

Example syntax: `<size-constraint max-size="480, 320" />` does not constrain
the instance. Use LUSS `max-width` and `max-height` instead.

### color

**Element:** `stroke`. **Recognized but not applied.** Use LUSS `border` for
the supported simple outline.

Example syntax: `<stroke color="#ffffff" />` does not color the outline. Use
`border: 1px solid #ffffff` in LUSS instead.

### transparency

**Element:** `stroke`. **Recognized but not applied.**

Example syntax: `<stroke transparency="0.5" />` does not change transparency.
Set `UIStroke.Transparency` from Luau when needed.

### scale

**Element:** `gradient`. **Recognized but not applied.**

Example syntax: `<gradient scale="1, 1" />` does not change gradient scale.
Use LUSS `background: linear-gradient(...)` for the supported visual effect.

### offset

**Element:** `gradient`. **Recognized but not applied.**

Example syntax: `<gradient offset="0, 0" />` does not move the gradient.
Configure `UIGradient.Offset` in Luau if required.

### group-color

**Element:** `canvas`. **Recognized but not applied.**

Example syntax: `<canvas group-color="#ffffff" />` does not tint the group.
Set `CanvasGroup.GroupColor3` in Luau after mount.

### canvas-size

**Element:** `surface`. **Recognized but not applied.** Configure
`SurfaceGui.CanvasSize` in runtime Luau if needed.

Example syntax: `<surface adornee="workspace.Screen" canvas-size="800, 600" />`
does not change the canvas. Give the surface an `id`, then assign its
`CanvasSize` from Luau.

## Asset and world-GUI bindings

### src

**Elements:** `image`, `video`. **Applied.** Required by both elements and
assigned to `Image` or `Video`. The checker treats it as a string; use a
Roblox-supported asset URI such as `rbxassetid://...`.

Use an `rbxassetid://` URI for an uploaded image or video asset:
`<image src="rbxassetid://1234567890" />`. Confirm that the experience has
permission to use the asset.

### adornee

**Elements:** `billboard`, `surface`. **Applied.** Required. Supplies a
Mochi-supported instance path, such as `workspace.SignPart`, used as the
world-GUI target. A `BillboardGui` receives it as `Adornee`; both world-GUI
types are parented to the target.

Use a path to the part or attachment the GUI belongs to:
`<billboard adornee="workspace.Vendor.Head"><text>Potions</text></billboard>`.
The target must exist when the UI is mounted.

## Notes about data and runtime behavior

The emitted properties are initialization, not bindings to later changes in
the markup file. Generated modules create fresh instances each time they are
mounted. The `id` and `class` attributes are applied by the generated module;
classes are Roblox style tags, not a general HTML/CSS cascade for properties
outside Mochi's documented LUSS set.

Use the [element reference](./luml-elements) for tag structure and
[LUSS properties](./luss-properties) for stylesheet layout and visual values.
