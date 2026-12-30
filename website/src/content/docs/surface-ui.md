---
title: Surface UI
description: Place Mochi UI on Roblox world surfaces.
category: Languages
order: 4
---

# Surface UI

Use the `<surface>` element when a Mochi interface must appear on a world
surface. Mochi creates a `SurfaceGui` and requires an adornee so Roblox knows
where to attach it.

```xml
<surface adornee="workspace.Display">
  <frame>
    <text>World label</text>
  </frame>
</surface>
```

The outer `SurfaceGui` uses Roblox native sizing properties. Mochi applies
LUSS layout inside the surface canvas, and the runtime supports mounted
content beneath `SurfaceGui` and `BillboardGui` parents. Use Roblox's native
surface sizing settings for the outer canvas and LUSS for child geometry.

See [SurfaceGui sizing](./reference/luml-attributes#sizing-mode), the
[surface element reference](./reference/luml-elements#surface), and
[world-GUI LUSS behavior](./reference/luss-properties).
