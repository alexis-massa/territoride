# TerritoRide – instructions for Claude Code

PROGRESS.md is the handoff between sessions; DECISIONS.md records choices.

## Branches
- `main` is the only long-lived branch and the GitHub default. What is on `main` is what runs on the Pi:
  `just deploy` runs from an up-to-date `main` only. Releases are tags `vX.Y.Z` on `main`.
- **Releases.** Nothing is deployed from an untagged commit, except content-only and docs/CI-only changes.
  1. Changes go under `## Unreleased` in CHANGELOG.md as you work; a user-visible feature also adds a note to
     `data/whatsnew.json` (next id), in the same PR.
  2. `just release patch|minor|major` (fixes and internal | features | breaking), push `release/vX.Y.Z`, open the
     PR "Release vX.Y.Z", merge it, then `just tag`. `release.yml` publishes the GitHub Release.
  3. `gh release list` shows vX.Y.Z as Latest and the `release` run is green, then `just deploy` from `main` with
     `git describe --tags` printing exactly `vX.Y.Z`. Log it in PROGRESS.md.
  Never retag, move or delete a tag or release: fix forward with the next patch.
- One branch per issue: `feature/N-short-slug` from an up-to-date `origin/main`, PR into `main` with
  `Closes #N` (the issue closes on merge). CI runs on PRs (not docs- or content-only ones), and on `main` only when a lockfile, the toolchain or `ci.yml` changes.
- Never force-push `main`; never delete a branch with an open PR.

## Code graph (Graphify)
- For code structure (definitions, callers, change impact, tests, "where is X handled") use the Graphify MCP
  tools first, with `repository_id` `alexis-massa/territoride`; read only the files they point to.
- The graph is built from the commit in `commitSha`: read the current files for anything changed since
  then, or when a result is empty or partial. Use text search for literals, config values and docs.
