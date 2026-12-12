# hashes-fivem-scripts

FiveM resources by hashes, built with server-side validation in mind.

## Resources

| Resource | Description | Frameworks |
|---|---|---|
| `hashes_template` | Starter resource showing a protected server event (cooldown + distance check) | Standalone |
| `hashes_delivery` | Delivery job with server-validated start and completion | Qbox, QBCore, ESX, standalone |
| `hashes_guard` | Server-side guard for net events: rate limits, argument checks, position and permission checks | Any framework |
| `hashes_afk` | Kicks idle players using server-side position checks, with a warning first | Any framework |
| `hashes_logs` | Discord webhook logging for joins, leaves and chat, plus an export for other resources | Any framework |
| `hashes_hud` | Minimal NUI HUD: health, armor, speed, street and compass | Any framework |

## Install

1. Copy the resource folder from `resources/` into your server's `resources/` directory.
2. Add `ensure hashes_template` to your `server.cfg`.
3. Edit the resource's `config.lua` to fit your server.

## Security approach

- The client only requests an action. The server decides whether it is allowed.
- Every server event checks the caller, a cooldown, and the player's position.
- Rewards are granted on the server only.

Copyright (c) 2026 hashes. All rights reserved.
