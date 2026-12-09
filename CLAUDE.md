# TerritoRide – instructions for Claude Code

PROGRESS.md is the handoff between sessions; DECISIONS.md records choices.

## Branches
- `main` is the only long-lived branch and the GitHub default. What is on `main` is what runs on the Pi:
  `just deploy` runs from an up-to-date `main` only. Releases are tags `vX.Y.Z` on `main`.
- **Releases (do this properly).** Every change that reaches the Pi is released first; nothing is deployed from an untagged commit, except content-only commits (question bank, content) and docs/CI-only changes, which need no release.
  1. Add the changes under `## Unreleased` in CHANGELOG.md as you work (user-visible features also get their `data/whatsnew.json` note, if the repo has one).
  2. Pick the version: patch = fixes and internal changes, minor = features, major = breaking.
  3. `just release patch|minor|major` (cargo-release, `release.toml`): branch `release/vX.Y.Z` from `origin/main` with `Cargo.toml`, `Cargo.lock` and the CHANGELOG heading bumped and committed. Push it, open the PR "Release vX.Y.Z", merge it.
  4. `just tag`: tags the commit that set `origin/main`'s version and pushes the tag. `release.yml` publishes the GitHub Release from the CHANGELOG section.
  5. Check `gh release list` shows vX.Y.Z as Latest and the `release` run is green, then `just deploy` (the image must be named exactly `vX.Y.Z`: `git describe --tags` prints no `-N-g...` suffix).
  Never retag, move or delete a tag or release: fix forward with the next patch. Log the release and deploy in PROGRESS.md if the repo has one.
- One branch per issue: `feature/N-short-slug` from an up-to-date `origin/main`, PR into `main` with
  `Closes #N` (the issue closes on merge). CI runs on PRs (not docs- or content-only ones), and on `main` only when a lockfile, the toolchain or `ci.yml` changes.
- Never force-push `main`; never delete a branch with an open PR.

## Code graph (Graphify)
- For code structure (definitions, callers, change impact, tests, "where is X handled") use the Graphify MCP
  tools first, with `repository_id` `alexis-massa/territoride`; read only the files they point to.
- The graph is built from the commit in `commitSha`: read the current files for anything changed since
  then, or when a result is empty or partial. Use text search for literals, config values and docs.
