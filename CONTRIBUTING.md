# Contributing

Thanks for helping improve Mochi. Keep changes focused, follow the existing
patterns, and report unsupported syntax or mappings as diagnostics rather
than silently accepting them. Do not change the public Luau runtime API or
the Studio sync protocol without owner approval.

## Project areas

- `src/` contains the TypeScript parser, checker, compiler, CLI, and servers.
- `runtime/` contains the Luau runtime used by generated UI modules.
- `plugin/` contains the Roblox Studio sync plugin.
- `tests/` contains the automated test suite.

## Development checks

Use Node.js 24 or newer. From the repository root, install development
dependencies and run the tests and build:

```powershell
npm.cmd install
npm.cmd test
npm.cmd run build
```

Automated tests cannot verify Roblox Studio behavior. For plugin changes,
follow the manual validation checklist in [plugin/README.md](plugin/README.md),
including the relevant ownership, sync, permissions, and Undo cases. Do not
claim Studio behavior has been tested without owner-provided Studio results.

## Pull requests

Describe the change and the checks you ran. Include relevant manual Studio
validation for plugin work, or state that it was not run.
