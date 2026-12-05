# MMCheat 2.1.0 — Custom Party Snapshot Export

This is a custom fork of [MMCheat 2.0.2](https://github.com/might-and-magic/mmcheat) by Tom Chen and contributors. The original MIT license, credits and normal MMCheat functionality are preserved. The `main` branch remains upstream; `custom-export` contains the custom exporter. This is not an official upstream 2.1.0 release.

## Installation

1. Back up your game installation and saves, and completely close the game.
2. Use a compatible MMMerge installation with MMExtension 2.3 or later. The custom exporter was tested on Windows with MMMerge Revamp; other games/mods and Wine have not been validated.
3. Download `MMCheat-2.1.0-CustomExport.zip` from [the custom release](https://github.com/gunner007cd/mmcheat/releases/tag/v2.1.0-custom-export). Extract into the game directory, preserving the `Scripts` and `ExeMods` paths and root runtime DLL. The ZIP contains the upstream MMCheat dependencies but not MMExtension itself.
4. Launch the game and load a save. If upgrading an existing compatible MMCheat installation from upstream 2.0.2 or the older custom exporter, you can instead overlay the five Lua files listed below from this branch.

## Export methods

- **Ctrl + Shift + Backspace:** directly exports a party snapshot without opening MMCheat or initializing its IUP window.
- **Ctrl + Backspace:** opens normal MMCheat; click **Export Party Snapshot** above the main tabs. The old Characters → Items export button has been removed.

Both methods produce the same read-only snapshot. Two ascending electronic beeps (1200 Hz for 90 ms, then 1900 Hz for 130 ms) confirm that all four writers returned successfully. Sound playback itself is best effort; it adds about 220 ms when available. No confirmation dialog or dynamic IUP status change is used.

## Output

Each export creates a new folder under `%USERPROFILE%\Desktop`, for example:

```text
MMCheat_2026-12-05_09-30-15/
  inventory.tsv
  characters.tsv
  skills.tsv
  party.tsv
```

Same-second collisions use suffixes `_2`, `_3`, and so on. The timestamp is real-world local time; the party TSV also contains the in-game date/time.

- Inventory: items and equipment, bonuses and enchants, artifact/relic notes where supported, item flags and identifiers.
- Characters: classes, level, XP, HP/SP, combat values, effective/base attributes and resistances.
- Skills: learned skills, rank, mastery, effective values and raw skill encoding.
- Party: in-game date/time, food, gold, reputation, member count and melee recovery floor.

These TSV files can be opened in spreadsheet software or supplied to an AI for party analysis. No game/save changes are made by the exporter itself. The other MMCheat tools can modify gameplay.

## Troubleshooting and limitations

- If no folder appears, check `Scripts/Modules/MMCheat/MMCheatExportDebug.log` inside the game folder for success/failure traces.
- The tested exporter requires the standard `%USERPROFILE%\Desktop` directory. Redirected/OneDrive Desktop paths are not auto-detected.
- A failed export may leave a partially populated folder; do not treat it as a complete snapshot. Sound failure does not invalidate successfully written files.
- The hotkey handler registers once after map initialization and ignores repeated key-down events, fixing duplicate exports after map transitions.
- The protected data reads and artifact-only item Notes access from the original custom exporter are preserved. Save before use: differing memory layouts or native errors can still crash the game.

## Changed Lua files (relative to Scripts/Modules/MMCheat/)

| File | Change |
| --- | --- |
| `index.lua` | Direct export hotkey, one-time registration and repeat protection |
| `ui/main.lua` | Main window export button and silent logged callback |
| `ui/char_subtabs/items_tab.lua` | Restored upstream subtab; removed original export button |
| `util/inventory_export.lua` | Desktop folders, stable TSV names and success tones |
| `about.lua` | Custom version 2.1.0 and date |

## Testing

The four functional Lua files were tested in a Windows MMMerge Revamp installation. The user confirmed both export methods, distinct success tones, and one folder per direct export across three map transitions after the handler fix. The release packaging workflow checks DLL hashes and ZIP contents. Packaging checks are not a substitute for in-game testing of the final ZIP.

## Changelog — 2.1.0 (2026-12-05)

- Added direct export shortcut and always-visible main window export button.
- Replaced unstable modal success/error dialogs with diagnostic logging and audible confirmation.
- Added automatic per-export Desktop folders and collision handling.
- Fixed duplicate hotkey handlers on subsequent map loads; protected against key repeats.
- Retained all four TSV schemas and upstream credits.
