# Mochi UI for VS Code

![Mochi UI for VS Code banner](https://github.com/cosmic-fi/Mochi-Framework/raw/HEAD/editors/vscode-mochi/banner.png)

Language support for Mochi `.luml` markup and `.luss` stylesheets.

## Features

- Syntax highlighting and language configuration
- Tag, attribute, style-property, and value completions
- Context-aware hover documentation and reference links
- Language-specific `<!-- ... -->` LUML and `/* ... */` LUSS comments with formatting support
- Component definitions, imports, slots, and imported component completion
- `@keyframes` animation completions and context-aware property documentation
- Luau completions and type hovers for UI handles returned by literal `mount("Name")` calls
- Deterministic `.luml` and `.luss` formatting that follows VS Code's indentation settings and preserves content
- `mochi check` diagnostics when a supported file opens or saves

## Requirements

- Visual Studio Code 1.90 or newer
- The Mochi CLI available on `PATH`
- Node.js 24 or newer for the CLI

Install the CLI separately:

```sh
npm install --global mochi-roblox-ui
```

Open a folder containing `mochi.project.json` or `luml.toml`, then open a
`.luml` or `.luss` file. Configure `mochi.command` if the executable is not
available as `mochi` on `PATH`.

In Luau files, Mochi UI handle IntelliSense supports bindings such as
`local hud = mount("Hud")`. Completions after `hud.` show the generated UI
fields, templates, and handle methods; hovering a generated field shows its
Roblox instance class. Metadata is loaded through `mochi ui-types --json` and
refreshed when `.luml`, `.luss`, `mochi.project.json`, or `luml.toml` files
change.

Formatting uses the active editor's `insertSpaces` and `tabSize` settings.
Run **Format Document** to format the current `.luml` or `.luss` file.

## Settings

| Setting | Default | Purpose |
| --- | --- | --- |
| `mochi.checkOnSave` | `true` | Run `mochi check` when a `.luml` or `.luss` file opens or saves |
| `mochi.command` | `mochi` | CLI executable used for diagnostics and UI handle IntelliSense |
| `mochi.docsBaseUrl` | `""` | Documentation site base URL used by hover links; when empty, links open the corresponding Markdown file on GitHub |

For example, set `mochi.docsBaseUrl` to `https://mochi.example.com` when
hosting the docs there. Hover links preserve any path prefix in the configured
URL. If unset or blank, the extension links to the repository's documentation
sources on GitHub.

## Package locally

From this directory:

```sh
npm install
npm run package
```

This creates `mochi-language-0.1.0.vsix`. Install it in VS Code with:

```sh
code --install-extension mochi-language-0.1.0.vsix
```

The Marketplace publisher ID is `mochi`. Publishing requires access to that
publisher account and is intentionally separate from packaging.

## License

The extension is licensed under the MIT License; the license text is included
in the `LICENSE` file.
