# Mochi UI Component Showcase

A local-only Roblox UI playground based on the current component design preview.
It uses `.luml` markup and `.luss` styles; it has no gameplay, networking,
saved progress, purchases, or rewards.

## Run the showcase

1. Run `mochi check` from this directory.
2. Run `mochi build` to generate the project in `out/`.
3. Install the Mochi Studio plugin, run `mochi serve --live`, and connect the
   matching project in Studio.
4. Press Play and scroll through the component board. Try the buttons, tabs,
   inventory, settings, quest, shop dialog, and volume slider.

All interactions are client-side previews. They do not change game state or
send requests to the server.

## Components

- Primary, secondary, reward, danger, and locked buttons
- Health and level bars with a currency display
- Selectable inventory slots and hotbar items
- A pet shop card with a local confirmation dialog
- A text input and music/sound toggle controls
- Selectable tabs, a sample leaderboard, and a daily quest
- A volume slider with pointer dragging and step buttons

The board adapts between one- and two-column layouts and uses pink `#F47798`
as its primary accent, with blue, gold, and red for secondary states.

## Project layout

- `mochi.project.json` maps `UI`, `Shared`, `Client`, and `Server` from `src/`.
- `src/UI/index.luml` defines the complete component board.
- `src/UI/styl.luss` contains the board's visual styles.
- `src/Client/init.client.luau` wires local preview interactions.
- `src/Server` and `src/Shared` retain the starter layout and contain no
  showcase gameplay systems.

The project no longer creates the old world-space showcase parts. Connecting
the plugin to this project still applies its complete project snapshot; use a
place with the matching project ID.
