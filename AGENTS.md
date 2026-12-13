# AGENTS.md — ForeverAddons

Our copy of the WoW Forever addons, forked from Karrz's bot tree (Karrz1/ForeverCore `forever-bots`,
`src/modules/PlayerbotV2/Addon`) into `addons/`, and packaged one zip per addon for the ForeverCore launcher. The
cross-tree agreements in `~/Developer/github.com/blairham/AGENTS.md` apply; this file adds what is specific to this repo.

## Quick reference

| Target | Does |
|---|---|
| `make package` | `dist/<Addon>-<version>.zip` from `addons/` |
| `make check` | package, then `tools/check.py`: what the launcher's website (`web/app/community.py`) will accept |
| `make sync REF=<ref>` | merge upstream's changes since `REF` in `UPSTREAM` into `addons/` (three-way), then bump `REF` |
| `make clean` | remove `dist/` and `build/` |

## Rules

- **`addons/` is the source of truth and ours to edit.** Edit the Lua/XML/TOC there; the next tag ships it. Keep the
  original authors' credits in each TOC and README, and note our changes in the addon's own changelog if it has one.
- **Upstream changes come in by `make sync`, never by copying folders over.** `tools/sync.sh` diffs upstream between
  `REF` and the new commit and applies that diff with `git apply --3way`, so our edits survive and overlapping edits
  stop as conflict markers. Commit the sync (with the `UPSTREAM` bump) as its own commit, separate from our edits.
- Don't reformat upstream's files (whitespace, line endings, renames): every byte we change needlessly is a future
  sync conflict. That is why the whitespace hooks and misspell skip `addons/`.
- A fix worth having upstream can still go to Karrz1/ForeverCore, but only with Blair's go-ahead, since it goes out
  under his name.
- A new addon is a folder in `addons/`, a `pack` line in `tools/package.sh`, a row in `EXPECTED` in `tools/check.py`,
  a README row, and a `sources.json` entry on the website (`{"repo": "blairham/ForeverAddons", "asset": "<Addon>-"}`).
  The prefix ends in `-` so `ForeverBots-` does not also match `ForeverBotsPanel-`.
- `ForeverBotsLang` must sit next to `ForeverBots`, so it ships inside the ForeverBots zip.
- Every TOC must keep `## Interface:` listing 16001; `make check` fails otherwise.
- Releases are `vX.Y.Z` tags, the first `v0.0.0`.
