# Roblox Developer Toolkit

Small, modular Luau utilities for Roblox projects.

**Status:** early development. Version `0.1.0` is scoped to `Cleanup`, `ViewportScale`, and `PlayerSort`. The APIs and limits below describe the starter implementation in this repository.

## Modules

| Module | Purpose | Status |
| --- | --- | --- |
| `Cleanup` | Own and release connections, instances, and cleanup callbacks. | Implemented |
| `ViewportScale` | Calculate a clamped scale from a viewport size. The caller applies it to UI. | Implemented |
| `PlayerSort` | Return players sorted by name, case-insensitively, with a UserId tie-break. | Implemented |

No package release or Roblox runtime compatibility matrix is published yet. Wally packaging is planned for later.

## Quick start

The project uses [Rojo](https://rojo.space/) to map `src/` into a Roblox `ModuleScript` tree. After syncing the project, require the desired module from its location in your game:

```lua
local Cleanup = require(path.to.Cleanup)

local cleanup = Cleanup.new()
cleanup:Add(workspace.SomePart)
cleanup:Destroy()
```

See [`examples/`](examples/) for usage and [`docs/`](docs/) for module behavior. Tests under `tests/` are TestEZ-style specs. The GitHub Actions workflow checks formatting, linting, and Rojo project builds; it does not execute the specs in Roblox Studio. No test or CI run is claimed by these commits.

## Development

Install [Rokit](https://github.com/rojo-rbx/rokit) using its setup instructions, then run `rokit install` to install the pinned project tools. Run these commands from the repository root:

```sh
rokit install
rojo build default.project.json -o build.rbxlx
stylua --check src tests examples
selene src examples
```

See [CONTRIBUTING.md](CONTRIBUTING.md) for contribution guidance. Test execution currently requires Roblox Studio and TestEZ to be supplied by the project maintainer.

## License

MIT. See [LICENSE](LICENSE).
