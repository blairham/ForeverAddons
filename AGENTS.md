# AGENTS.md — ForeverAddons

Packages the WoW Forever addons of Karrz's bot tree (Karrz1/ForeverCore `forever-bots`,
`src/modules/PlayerbotV2/Addon`) one zip per addon, for the ForeverCore launcher. The cross-tree agreements in
`~/Developer/github.com/blairham/AGENTS.md` apply; this file adds what is specific to this repo.

## Quick reference

| Target | Does |
|---|---|
| `make package` | `dist/<Addon>-<version>.zip` from the commit pinned in `UPSTREAM` (sparse, shallow fetch into `build/`) |
| `make check` | package, then `tools/check.py`: what the launcher's website (`web/app/community.py`) will accept |
| `make clean` | remove `dist/` and `build/` |

## Rules

- **Never edit the addons here.** This repo carries no addon code; fixes go upstream to Karrz1/ForeverCore (with
  Blair's go-ahead, since they go out under his name), then `REF` in `UPSTREAM` is bumped.
- A new addon is a `pack` line in `tools/package.sh`, a row in `EXPECTED` in `tools/check.py`, a README row, and a
  `sources.json` entry on the website (`{"repo": "blairham/ForeverAddons", "asset": "<Addon>-"}`). The prefix ends
  in `-` so `ForeverBots-` does not also match `ForeverBotsPanel-`.
- `ForeverBotsLang` must sit next to `ForeverBots`, so it ships inside the ForeverBots zip.
- Releases are `vX.Y.Z` tags, the first `v0.0.0`.
