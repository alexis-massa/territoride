# Changelog

All notable changes to this project are documented here. Format loosely
follows [Keep a Changelog](https://keepachangelog.com/). Versions are cut
and tagged on `main` by hand.

## Unreleased

## v0.10.2 - 2026-12-30
- fix: Changelog, Leaderboard and Profile show an error when their data fails to load, instead of nothing
- chore: stricter checks from pi-kit v0.7.1: unhandled promises, unused code and dependencies (Knip, cargo-machete), long functions, a secret scan before each commit; `just lint` prints one line when it passes (#72)
- chore: a healthy deploy removes the app's old images from the Pi; only the current and previous versions stay (pi-kit v0.6.1) (#72)

## v0.10.1 - 2026-12-15
- fix: climbs imported before v0.10.0 get their moving time and Relative Effort on the next sync, so they score too; a Relative Effort Strava adds later is picked up the same way (#68)

## v0.10.0 - 2026-12-15
- feat: climbing sessions score by effort: Strava's Relative Effort × 3.5, never below moving minutes × 2 (the only rule without Relative Effort); kept without GPS like swims (#61)

## v0.9.1 - 2026-12-10
- chore: pi-kit v0.5.0: releases with cargo-release (`just release LEVEL`, `just tag`); CI runs on pull requests only (not docs- or content-only ones) and on main only when a lockfile, the toolchain or the workflow changes (#63)

## [0.9.0] - 2026-12-02
- feat: every Strava webhook event is also forwarded to fittracker (`STRAVA_FORWARD_URL`, `STRAVA_FORWARD_SECRET`; off when empty), in the background and without retry (#57)
- chore: `release.yml` publishes a GitHub Release (notes from this file) when a `vX.Y.Z` tag is pushed; CLAUDE.md says to release before deploying (#51)

## [0.8.2] - 2026-11-24
- fix: the Rules and Leaderboard buttons work again (clicks were falling through to the map)
- fix: on a touch screen, tapping your name opens the account menu (Profile, Sync from Strava, Import activity, Log out) instead of going straight to the profile
- chore: CI (GitHub Actions: lint, tests, builds) and Dependabot for the actions, from pi-kit v0.4.2
- test: the integration tests drop their databases
- chore: pi-kit v0.4.4 (headers only; no code change)
- chore: `src/routes.rs` split into `src/routes/` (account, game, strava, import); no change for players
- chore: Strava webhook events are read into a typed struct; malformed ones are logged and still answered 200
- chore: one POI label table (`PoiType::label`) instead of two
- chore: the database pool is held once in the router state

## [0.8.1] - 2026-11-15
- chore: migration 3 records the drop of the unused PostGIS extensions (tiger geocoder, topology,
  fuzzystrmatch), done on the Pi when the app moved to an ordinary database role; no change for players

## [0.8.0] - 2026-11-15
- chore: rewrite in Rust (axum, sqlx, h3o) and a Svelte PWA, one small static image; same game, same data
- feat: the admin's jobs are commands (`list-users`, `delete-activity`, `recapture`, ...)
- feat: the daily release of expired captures runs inside the server
- fix: a Strava webhook event is answered at once and handled in the background
- fix: a revoked Strava authorisation clears the stored tokens
- fix: player names are never interpreted as HTML in map tooltips

## [0.7.0] - 2026-11-09
- feat: "only my activity" map mode, colouring own tiles, rides and passes by recency
- feat: remember each player's latest visit per tile so 'only my activity' shows tiles since lost
- feat: store each territory cell's centroid for spatial bbox queries
- perf: filter territory and routes geojson to the viewport bbox like POIs, and reload them on pan/zoom
- perf: abort stale map requests, pad the bbox, and skip reloads still covered
- perf: cluster POI markers at low zoom instead of rendering every point
- perf: simplify routes to the viewport, slim POI payload, gzip geojson, reuse centroids
- perf: build point/line geometries directly instead of round-tripping through GeoJSON strings
- perf: load usernames once per geojson request instead of per feature
- test: cover geojson bbox views, centroids, and player colors

## [0.6.0] - 2026-10-28
- Feature: installable PWA for mobile home screens
- feat: add a release-and-delete admin action for activities, to avoid dangling ownership
- feat: add a recapture-all admin action, for use after importing new POIs
- feat: give summits a distinct map icon from mountain passes
- chore: ignore the app's log directory
- feat: show scan progress during OSM POI extraction
- feat: add an offline Geofabrik-extract pipeline for POIs, as an alternative to live Overpass queries
- fix: don't blindly query regions anymore, keep track

## [0.5.0] - 2026-10-14
- feat: stream summit import as each region fetches, so stopping early loses nothing
- fix: raise the request budget and shuffle region order to stop systematic undercounting
- fix: back off adaptively (doubling to 60s cap) instead of a flat request pace
- fix: pace Overpass requests to stop self-inflicted cascading timeouts

## [0.4.2] - 2026-10-14
- fix: summit import no longer crashes on persistent 5xx/429 from Overpass

## [0.4.1] - 2026-10-14
- fix: summit import now splits regions that time out instead of silently returning nothing

## [0.4.0] - 2026-10-13
- feat: import summits from OpenStreetMap, filtered by elevation/wikipedia/prominence
- feat: support multiple POI types (mountain passes, summits) with per-type map filters
- chore: remove the grid overlay, it was slow and added no visual value
- fix: captured tiles no longer fade to near-invisible near expiry

## [0.3.1] - 2026-10-12
- fix: stop applying sport multiplier to mountain pass points
- chore: cut v0.3.0, backfill missed v0.2.1/v0.2.2 changelog sections

## [0.3.0] - 2026-09-21
- feat: move sync/import into the profile dropdown, keep rules/leaderboard visible
- feat: show capture breakdown on profile page
- fix: swim points don't depend on holding the tile
- fix: player colors are assigned by join order, can't collide
- fix: territory/POI capture respects recording time, not import order
- style: trim docstrings and comments to one-liners across game and accounts

## [0.2.2] - 2026-09-18
- fix: pool swims have no GPS, get points without capturing tiles (track now optionnal)

## [0.2.1] - 2026-09-11
- fix: capture the single tile for activities with no GPS track
- chore: make db reachable from other apps
- chore: cut v0.2.0

## [0.2.0] - 2026-09-10
- feat: score tiles/passes by sport, swimming weighted by distance
- chore: revise caddy setup and reduce gunicorn worker count
- chore: don't generate changelog during rebase and cherry-pick
- feat: release tiles on activity deletion
- feat: score based on whole days + compass on map
- feat: show point calculation breakdown and per-ride detail on leaderboard
- feat: add setup.sh for one-command dev environment setup
- chore: add changelog, MIT license, and changelog commit hook

## [0.1.0] - 2026-09-08

First public-ish version - a friend-group hobby game, playable end to end.

### Added
- Strava-only login (OAuth popup), tokens encrypted at rest
- Territory capture: the world is a grid of small hexagonal tiles, claimed by
  riding through them (or enclosing them with a closed loop)
- Mountain pass POIs, imported worldwide from OpenStreetMap, claimed by
  riding within range of one
- Time-based decay: captures fade to zero value over 30 days, then release
  back to unclaimed automatically
- Leaderboard and per-player profile pages with a score breakdown
- Three ways to get activities in: manual GPX upload, one-click "Sync from
  Strava", and a real-time Strava webhook
- Rules page and a first-visit welcome popup explaining the game and the
  Strava login's security model
- Self-service account deletion, including Strava deauthorization and
  correctly handing captured territory back to whoever else rode it
- Production deployment on a Raspberry Pi: Docker Compose, Caddy for
  automatic HTTPS, DuckDNS for a stable address
