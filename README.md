# aendir-hud

A clean, glassmorphic player and vehicle HUD for FiveM. Works with QBox, QBCore and ESX.

[Türkçe](README.tr.md)

## Features

- Frosted-glass status dock with animated rings: voice, health, armour, hunger, thirst, stress, stamina, oxygen
- Voice ring shows your proximity level, glows while you talk, and shows a RADIO badge on a radio channel (pma-voice)
- Armour, stress, stamina and oxygen only appear when they matter; low values pulse
- Vehicle panel: speed, gear, RPM bar, fuel, seatbelt and engine warning
- Compass direction, street and zone while driving
- Minimap only in vehicles (configurable)
- Hides itself in the pause menu and before character selection
- Replaces `qbx_hud` without deleting it: `qbx_hud` is stopped while aendir-hud runs and started again when aendir-hud stops
- Languages: English, Türkçe, Deutsch, Italiano, Русский, العربية, हिन्दी

## Requirements

- [ox_lib](https://github.com/overextended/ox_lib)
- Optional: pma-voice, ox_fuel, qbx_seatbelt (read automatically when present)

## Installation

1. The folder must be named **`aendir-hud`**.
2. Add it to `server.cfg` after ox_lib and your framework:
   ```
   ensure aendir-hud
   ```
3. To let aendir-hud stop and restart `qbx_hud`, give it permission in `server.cfg`:
   ```
   add_ace resource.aendir-hud command.stop allow
   add_ace resource.aendir-hud command.ensure allow
   ```
4. Set `Config.Locale`, `Config.Framework` and `Config.SpeedUnit` in `config.lua`.

To replace a different HUD, put its resource name in `Config.ReplaceResources`. Leave the list empty to run alongside your current HUD.

## Configuration

- `Config.Status`: turn each ring on or off.
- `Config.Vehicle`: fuel, seatbelt, engine warning, street display, low fuel and engine thresholds.
- `Config.Colors`: ring colours.
- `Config.MinimapOnFoot`: show the minimap while walking.
- `Config.UpdateInterval`: refresh rate on foot and in vehicles (ms).

## Data sources

| Value | Source |
|---|---|
| Hunger, thirst, stress | `LocalPlayer.state` (QBox), player metadata (QBCore), `esx_status` (ESX) |
| Voice | pma-voice state bags (`proximity`, `radioChannel`) |
| Fuel | `Entity(vehicle).state.fuel` (ox_fuel), otherwise the native fuel level |
| Seatbelt | `LocalPlayer.state.seatbelt` / `harness` |

## License

MIT
