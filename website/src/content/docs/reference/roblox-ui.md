---
title: Roblox UI Reference
description: Navigate Mochi's supported LUML elements, attributes, and LUSS properties.
category: Reference
order: 1
---

# Roblox UI Reference

Mochi provides a strict markup and stylesheet language for Roblox GUI instances.
Use these references to check supported tags, syntax, values, runtime behavior,
and known parser/emitter boundaries.

## LUML

- [Element reference](./luml-elements): all supported tags, their Roblox
  classes or compile-time role, content rules, and examples.
- [Attribute reference](./luml-attributes): accepted element attributes,
  values, and whether the compiler applies them. Recognized-but-not-applied
  attributes are explicitly marked and are not runtime features.
- [LUML language guide](../languages/luml): document structure, templates,
  components, imports, slots, IDs, classes, and stylesheet links.

## LUSS

- [Property reference](./luss-properties): selector forms, every implemented
  property, value grammar, layout context, background images, and animations.
- [LUSS language guide](../languages/luss): responsive dimensions, style
  behavior, world-GUI boundaries, and unsupported CSS syntax.

LUSS dimensions and positions that Roblox represents with `UDim`/`UDim2`
convert `px` into parent-relative scale at runtime; percentages remain scale
fractions. For world-space interfaces, child geometry is relative to the
world-GUI canvas or parent, but the outer `BillboardGui` and `SurfaceGui` size
uses Roblox's native world-GUI sizing model.

Background images use a quoted Roblox asset URL in a single class rule. They
support class-tagged `frame`, `canvas`, `button`, and `text` targets, including
targets beneath stylesheet-linked `SurfaceGui` and `BillboardGui` roots that
are added after mounting. See [background-image](./luss-properties#background-image).

Unsupported tags, attributes, selectors, properties, and values are
diagnostics, not arbitrary Roblox property assignments. Some declared LUML
helper attributes are currently recognized by the parser but ignored by the
emitter; their status is listed in the [attribute reference](./luml-attributes).
