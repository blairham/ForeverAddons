# ForeverAddons

The WoW Forever addons from Karrz's bot tree ([Karrz1/ForeverCore](https://github.com/Karrz1/ForeverCore), branch
`forever-bots`, `src/modules/PlayerbotV2/Addon`), packaged one zip per addon so the ForeverCore launcher's Addons tab
can install and update them. Nothing here is a fork of the addons: the zips are built from the upstream commit pinned
in [`UPSTREAM`](UPSTREAM), unchanged, with the GPL text added beside each one.

| Zip | Folders | What it is | By |
|---|---|---|---|
| `ForeverBots-<v>.zip` | `ForeverBots`, `ForeverBotsLang` | One-click bot companions: add any class and role, call, dismiss and command your bots; hired-bot realms | Karrz; Remastered by Oxide (Tempritscher) |
| `ForeverBotsPanel-<v>.zip` | `ForeverBotsPanel` | A movable bot orders panel, 12 languages (`/fbp`) | Tempritscher |
| `ForeverDots-<v>.zip` | `ForeverDots` | Countdown bars for your damage-over-time spells (`/dots`) | Karrz |
| `ForeverCombatNameplates-<v>.zip` | `ForeverCombatNameplates` | Native nameplates for your combat opponents | contributed to WoW Forever |
| `ForeverGMPanel-<v>.zip` | `ForeverGMPanel` | Game Master window: players, items, creatures, teleports, server and bots (`/fgm`) | Tempritscher |

## Using it

- `make check` packages every addon into `dist/` and checks each zip the way the launcher's website reads it
  (forward-slash paths, the expected folders, interface 16001, the GPL text).
- **Shipping newer addons:** set `REF` in `UPSTREAM` to a newer `forever-bots` commit, merge, then tag `vX.Y.Z`.
  `release.yml` publishes the zips; the website picks them up on its next sync (every six hours).
- The website lists each addon with a `sources.json` entry: `{"repo": "blairham/ForeverAddons", "asset": "ForeverDots-"}`.

## License and credits

GPL-2.0-or-later, like the tree they come from ([`LICENSE`](LICENSE); its `NOTICE.md` has the full credits). WoW
Forever Bots is by Karrz (Karrz1); the Remastered edition of ForeverBots, ForeverBotsPanel and ForeverGMPanel are by
Tempritscher (Oxide); ForeverBots' self-play guide is scoon's. Report bugs in the addons upstream.
