# Contributing

Thanks for considering a contribution. This is an early-stage set of standalone Luau utilities; keep changes focused and describe behavior honestly.

## Before you start

- Search existing issues and pull requests before opening a duplicate.
- For a larger change, open an issue first to discuss the API and scope.
- Do not include credentials, private game data, or assets you do not have permission to share.

## Development workflow

1. Fork the repository and create a branch for your change.
2. Keep each utility independent and avoid runtime dependencies without discussion.
3. Add or update typed Luau specs in `tests/` and an example or API note when public behavior changes.
4. Format and lint changed files with StyLua and Selene. Build the Rojo project before opening a pull request.
5. Open a pull request with the reason for the change, behavior changes, and checks you actually ran. If a check could not be run, say so.

## Code expectations

- Use strict Luau typing for public modules.
- Validate public inputs when invalid values could produce surprising results.
- Keep side effects explicit. Utility modules should not connect to global Roblox services during `require`.
- Document lifecycle behavior, ordering, and edge cases.
- Do not claim compatibility, test coverage, or performance results without evidence.

## Scope

The current v0.1.0 scope is `Cleanup`, `ViewportScale`, and `PlayerSort`. New modules and package distribution are not implemented commitments; discuss them before contributing a broad feature.
