# hashes_delivery

A delivery job where the server decides everything that matters.

## Features

- Auto-detects Qbox, QBCore, and ESX (or runs standalone)
- Server-side checks on every event: position, cooldown, minimum and maximum job time
- The client never sends coordinates, the drop-off, or the payout
- Random drop-offs and random payout, set in `config.lua`
- Suspicious attempts are logged to the server console

## Install

1. Copy `hashes_delivery` into your server's `resources/` folder.
2. In `server.cfg`, `ensure` it **after** your framework.
3. OneSync must be enabled (default on current servers).
4. Edit `config.lua`: depot, drop-offs, pay, and timing.

## Usage

Drive to the depot marker and press **E**. Follow the route to the drop-off and press **E** again.
Use `/canceldelivery` to cancel a job.

Copyright (c) 2026 hashes. All rights reserved.
