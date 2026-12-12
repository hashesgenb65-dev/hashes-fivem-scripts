# hashes_afk

Kicks idle players so they stop holding a slot on a full server.

## How it works

Every 15 seconds the server reads each player's position. If a player has barely
moved for the configured time, they get a warning, then a kick. Because the server
reads the positions itself, a modified client cannot fake activity.

## Install

1. Copy `hashes_afk` into `resources/` and add `ensure hashes_afk` to `server.cfg`.
2. Adjust the timings in `config.lua`.
3. Exempt staff with `add_ace group.admin hashes_afk.exempt allow`.

## Note

Standing still in roleplay counts as idle. Set `KickAfterMs` high enough for your
server, or exempt roles that stay in one place.

Copyright (c) 2026 hashes. All rights reserved.
