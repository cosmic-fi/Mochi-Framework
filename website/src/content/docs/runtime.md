---
title: Runtime
description: Mount, look up, template, and destroy generated Mochi UI.
category: Core
order: 1
---

# Runtime

Generated UI modules expose a mount API.

```lua
local ui = Shop.mount()

ui.coins
ui:getByClass("card")
ui.templates.ItemCard(ui.items, data)
ui:destroy()
```

`mount()` uses the local player's `PlayerGui` by default. `mount(customParent)` mounts beneath a caller-selected parent.
