# Mochi Studio plugin

The Mochi plugin consumes full protocol-v2 project snapshots from
`mochi serve`. It does not parse `.luml` or `.luss`; the Node library compiles
those files before they reach Studio. The standalone plugin source is
[`src/Plugin.server.luau`](src/Plugin.server.luau).

## Install or refresh the local plugin

1. In Studio settings, enable **Plugin Debugging Enabled**.
2. Insert a temporary `Script` under `ServerStorage` and paste the contents of
   `plugin/src/Plugin.server.luau`.
3. Select the script in Explorer and choose **Plugins > Save as Local Plugin**.
4. Confirm the **Mochi** toolbar button appears and opens the dock widget.
5. Remove the temporary `ServerStorage` script. When refreshing an existing
   plugin, replace its saved source and use **Save and Reload Plugin**.

## Toolbar icon

The toolbar button uses the fixed Roblox asset `rbxassetid://140467371397819`.
There is no icon-entry field or per-user plugin setting.

The plugin is native Studio plugin source. It does not require a Rojo project or
create game instances until it applies a project snapshot.

## Connect to a Mochi project

1. In the project directory containing `mochi.project.json`, run
   `mochi.cmd serve` in PowerShell (or `mochi serve` in Command Prompt).
2. In Studio, open the **Mochi** toolbar widget and click **Connect**.
3. Allow HTTP requests and the plugin's script-writing permission when Studio
   requests them. If either permission is disabled, the plugin reports the
   connection or script-injection failure; it does not apply a revision.
4. Keep the server running while editing. The plugin polls once per second and
   displays project diagnostics.
5. Click **Disconnect** before stopping the server.

The plugin requests `http://localhost:34900/v2/sync`; the Node server binds to
`127.0.0.1:34900` and rejects requests carrying an `Origin` header. The
`localhost` hostname is intentional.

## Live UI preview

The **Mochi Preview** toolbar button opens a separate dock widget. It requests
the compiler-generated preview at `http://localhost:34900/v2/preview` while
the widget is open; it does not require the sync widget to be connected.
Run `mochi serve --live`, then open the preview widget to load the latest
compiled UI modules. Choose a `.luml` file from the left sidebar and use the
viewport button to cycle through Phone (390 x 844), Tablet (768 x 1024),
and Desktop (1365 x 768). The preview fills the remaining dock area while
preserving the selected viewport's aspect ratio. The background has a grid;
drag empty canvas to pan and use the mouse wheel to zoom around the pointer.
Use **-**, **+**, and **Fit** for button-based zoom; Fit recenters the selected
device preview. The preview automatically reloads its UI list when the server
restarts, even if the new server reuses the previous numeric revision. Preview
protocol v2 requires the current Mochi server and Studio plugin; refresh both
when upgrading.

The preview materializes common colors, text styles, sizes, and Roblox flex
layouts in the dock, including gaps, padding, and flex sizing, without executing
client Luau or creating instances in the experience. It is a static visual
preview: game scripts, button actions, input behavior, and animations do not
run. The root ScreenGui's `enabled` setting is ignored so disabled UI modules
remain inspectable. SurfaceGui and BillboardGui content is shown as a labeled
flat preview. ViewportFrame and video content use explicit placeholders. On
compile errors, the widget shows diagnostics and retains the last valid preview.

Roblox limits a script's `Source` to fewer than 200,000 characters. Mochi Sync
rejects an oversized generated module before changing the project; split a
large UI across multiple `.luml` files to keep each generated module under
that limit.

Each changed snapshot is validated and preflighted before one
`ChangeHistoryService` recording applies its creates, updates, and stale
cleanup. Studio Undo should reverse the complete revision.

Project instances written by sync carry `MochiManaged = true` and
`MochiProjectId = <mochi.project.json id>`. Only same-project managed
instances can be updated or removed. An unmanaged target-name collision
refuses the whole revision. A stale managed parent containing an unmanaged
descendant also refuses the revision rather than deleting that descendant.
Instances marked only `LumlManaged` are not adopted, changed, or removed.
An instance managed by a different Mochi project ID initially blocks sync.
The plugin shows both project IDs and the count of old-project managed
instances, then offers **Confirm override & sync**. Confirming authorizes only
that old project ID for the current server project and current connection.
Mochi-managed instances in the snapshot are transferred; stale instances
absent from the snapshot are removed in the same undoable revision. Unmanaged
instances and unmanaged descendants remain protected. To avoid a transfer,
restore the original `mochi.project.json` ID or remove the old project's
managed instances yourself.

To display generated UI, require its module from a client `LocalScript` and
call `mount()`. It uses the local player's `PlayerGui` by default:

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HelloWorld = require(ReplicatedStorage.MochiUI.HelloWorld)

HelloWorld.mount()
```

Adjust the module path to the project's configured `uiTarget` and UI module
name. Use `mount(customParent)` only when a custom parent is needed.

## Legacy UI-only projects

A project configured with `luml.toml` continues to use the protocol-v1
UI-only server. It requires the matching protocol-v1 Studio plugin. The
current Mochi plugin uses protocol v2 and is only for projects with
`mochi.project.json`; it will refuse a v1 server with a protocol mismatch.

## Studio verification checklist

The automated Node suite checks protocol and safety contracts in the plugin
source, but it cannot execute Roblox Studio. Before release, refresh the
plugin and run these checks in Studio:

- Start `mochi serve` for a manifest project. Connect and verify the expected
  service hierarchy appears, including a server `Script`, a client
  `LocalScript`, a `ModuleScript`, and generated UI under `uiTarget`.
- Add the client-side mount call for a generated UI module and verify it
  mounts under the local player's `PlayerGui`.
- Disable HTTP requests and verify the plugin displays the underlying
  connection failure. Stop the server and verify the same error path.
- Deny script-writing permission and verify the plugin reports the permission
  failure without applying the revision; then grant permission and confirm
  source can be synchronized.
- Create an unmanaged instance with a desired project path/name. Verify the
  complete revision is refused and no other node is changed.
- Remove a mapped source node and sync again. Verify only stale nodes marked
  `MochiManaged = true` for the matching `MochiProjectId` are removed.
- Put an unmanaged descendant under a stale same-project managed parent.
  Verify the revision is refused and neither instance is deleted.
- Apply one revision containing a create, update, and stale deletion. Use one
  Studio Undo and verify all of that revision is reverted together.
- Sync against instances managed by another Mochi project ID. Verify both IDs
  and the affected count are shown, no changes occur before confirmation, and
  **Confirm override & sync** transfers only managed instances. Verify stale
  old-ID instances are removed in the same undoable revision, while unmanaged
  collisions and descendants still block the complete revision.
- Place an old `LumlManaged` instance at a target path and verify it remains
  untouched; it must not be treated as Mochi ownership.
- Change the server protocol and verify the plugin reports that the server or
  plugin needs updating.
- Disconnect and verify polling stops. Confirm requests do not overlap.
- Open **Mochi Preview** with `mochi serve` running. Verify UI selection,
  including screens whose root `enabled` is false, and all three device sizes,
  grid visibility, blank-canvas dragging, wheel zoom around the pointer in
  every device mode, Fit recentering, and centered previews after switching
  sizes. Also verify live updates and a server restart with a
  reused numeric revision refreshing the full UI list.
  Compile-error diagnostics should retain the last valid preview; rendered
  flex layouts/styles, flat world-UI/unsupported-content placeholders, and the
  absence of preview instances in the experience should remain unchanged.
  Verify a preview protocol mismatch is reported until the server and plugin
  are updated together. Close the widget and verify preview polling stops;
  reopen it to load the latest revision.

Do not report these Studio-only checks as passed until their results have been
observed in Studio.
