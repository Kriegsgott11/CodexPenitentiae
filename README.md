![Codex Penitentiae](docs/cover.png)

# Codex Penitentiae — Penance Overview

A single-screen penance tracker for Warhammer 40,000: Darktide on PC. Open **Penances → Overview** to see every category, its completed count, a progress bar and your overall percentage. Click a card to open that category in the native browser.

Version **1.0.1** removes the banner preview. The [1.0.0 screenshot](docs/overview-1.0.0.webp) shows the former preview at 99.8%. In 1.0.1 the banners appear only at full completion.

## Install

[Download PenanceOverview 1.0.1 for PC](https://github.com/Kriegsgott11/CodexPenitentiae/raw/main/PenanceOverview-1.0.1.zip)

1. Install [Darktide Mod Loader](https://github.com/Darktide-Mod-Framework/Darktide-Mod-Loader) and [Darktide Mod Framework](https://github.com/Darktide-Mod-Framework/Darktide-Mod-Framework).
2. Close Darktide. Copy the PenanceOverview folder into the game's mods directory. Check for `mods/PenanceOverview/PenanceOverview.mod`.
3. Add `PenanceOverview` once on its own line in `mods/mod_load_order.txt`. Start the game.

For updates, back up the old folder outside mods, then replace it. To disable the mod, remove its load order entry. [Guía en español](LEEME.txt).

## Progress and banners

Each penance counts equally. Overview divides the total completed count by the total available across all categories. It shows “—” when none are available and caps incomplete progress at 99.9%. Completing every available penance turns the percentage and laurels gold and displays two banners. The mod only reads your progress.

The mod supplies English, Spanish, French, German, Italian, Polish, Russian and Brazilian Portuguese labels. Category names and icons come from the game.

## Development

Run `lua test.lua` from the root with Lua 5.4. The mocked framework checks layout, input callbacks, counters and completion states. See [release checks](docs/QA.md) for the remaining in-game checks. The install ZIP contains only the `PenanceOverview` folder.

Unofficial community mod. The Lua code references the game's own UI materials at runtime. Thanks to the Darktide Mod Framework community and the maintainers of the [Darktide Lua reference](https://github.com/Aussiemon/Darktide-Source-Code).
