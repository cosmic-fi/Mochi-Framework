---
title: Templates
description: Reuse UI layouts with Mochi template factories.
category: Languages
order: 3
---

# Templates

Templates let one LUML definition create repeated UI with data supplied at runtime.

```xml
<template name="ItemCard">
  <frame id="card">
    <text id="title">{title}</text>
  </frame>
</template>
```

After mounting, generated modules expose each template through `ui.templates`.
Call a template factory with a parent and placeholder data:

```lua
local card = ui.templates.ItemCard(ui.items, {
  title = "Iron sword",
})
```

Template names become Luau factories, placeholder names must match supported
template content, and every template must close. See the
[template element reference](./reference/luml-elements#template), the
[LUML template guide](./languages/luml#templates), and the
[runtime API](./runtime).
