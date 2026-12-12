# hashes_hud

A small, clean NUI HUD for FiveM with no framework dependency.

## Features

- Health and armor bars
- Speedometer while in a vehicle (km/h or mph)
- Street name, area, and compass direction
- Hides itself while the pause menu is open
- Only sends data to the UI when something changes
- `/hud` toggles it on and off

## Install

1. Copy `hashes_hud` into your `resources/` folder.
2. Add `ensure hashes_hud` to `server.cfg`.
3. Adjust `config.lua` for units, refresh rate, and the toggle command.

The UI uses plain HTML, CSS, and JavaScript. Colors and positions are in `html/style.css`.

Copyright (c) 2026 hashes. All rights reserved.
