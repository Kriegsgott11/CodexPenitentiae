![Codex Penitentiae](docs/cover.png)

# Codex Penitentiae — Penance Overview

A single-screen penance tracker for Warhammer 40,000: Darktide on PC. Open **Penances → Overview** to see every category, its completed count, a progress bar and your overall percentage. Click a card to open that category in the native browser.

![Overview with banner preview](docs/overview-1.0.0.webp)

*In-game screenshot with the banner preview active at 99.8%. Full completion turns the percentage and laurels gold.*

## Install

[Download PenanceOverview 1.0.0 for PC](https://github.com/Kriegsgott11/CodexPenitentiae/raw/main/PenanceOverview-1.0.0.zip)

1. Install [Darktide Mod Loader](https://github.com/Darktide-Mod-Framework/Darktide-Mod-Loader) and [Darktide Mod Framework](https://github.com/Darktide-Mod-Framework/Darktide-Mod-Framework).
2. Close Darktide. Copy the PenanceOverview folder into the game's mods directory. Check for `mods/PenanceOverview/PenanceOverview.mod`.
3. Add `PenanceOverview` once on its own line in `mods/mod_load_order.txt`. Start the game.

For updates, back up the old folder outside mods, then replace it. To disable the mod, remove its load order entry. [Guía en español](LEEME.txt).

## Progress and banners

Each penance counts equally. The overall percentage uses completed and available counts across all categories. Only full completion unlocks gold laurels and two animated standards. Type `/codexpreview` aboard the Mourningstar to see the banners on the next visit without changing your score. This is a local display. Other players do not receive your results.

The mod supplies English, Spanish, French, German, Italian, Polish, Russian and Brazilian Portuguese labels. Category names and icons come from the game.

## Development

Run `lua test.lua` from the root with Lua 5.4. The mocked framework checks layout, input callbacks, counters and completion states. See [release checks](docs/QA.md) for the remaining in-game checks. The install ZIP contains PenanceOverview, INSTALL.txt and LEEME.txt.

Unofficial community mod. The Lua code references the game's own UI materials at runtime. Thanks to the Darktide Mod Framework community and the maintainers of the [Darktide Lua reference](https://github.com/Aussiemon/Darktide-Source-Code).
