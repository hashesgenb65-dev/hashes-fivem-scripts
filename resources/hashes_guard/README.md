# hashes_guard

A small server-side guard for net events. Add one call at the top of an event and it
rejects spam, malformed arguments, and requests from the wrong place.

## What it checks

- Rate limit per player per event (rolling minute) and optional cooldown
- Argument count, types, and string length (catches `nil`, tables, `NaN`, huge strings)
- Player position, using the server's own coordinates
- Ace permissions
- Repeated violations are logged, optionally sent to a Discord webhook, and the player can be kicked

## Install

1. Copy `hashes_guard` into your `resources/` folder.
2. Add `ensure hashes_guard` to `server.cfg` **before** the resources that use it.
3. Adjust `config.lua`.

## Usage

```lua
RegisterNetEvent('myshop:server:buy', function(item, amount)
    local src = source

    local ok = exports.hashes_guard:Check(src, 'myshop:server:buy', {
        cooldown = 500,
        args = { 'string', 'number' },
        position = { coords = vector3(25.7, -1347.3, 29.5), radius = 4.0 },
    }, item, amount)
    if not ok then return end

    -- The guard blocked bad requests. Still check that the item exists,
    -- the amount is in range, and the player can afford it.
end)
```

`Check(source, eventName, opts, ...)` returns `true`, or `false` plus a reason.
The arguments after `opts` are the event's arguments, in order.

| Option | Meaning |
|---|---|
| `cooldown` | Minimum milliseconds between calls from one player |
| `maxPerMinute` | Hard cap per minute |
| `args` | Expected types, for example `{ 'string', 'number', 'string?' }` (`?` allows nil, `any` allows anything) |
| `maxStringLength` | Longest allowed string argument |
| `position` | `{ coords = vector3(...), radius = 5.0 }` |
| `ace` | Ace permission such as `group.admin` |

## Limits

This blocks common abuse. It does not replace checking game logic: item prices,
inventory, ownership, and anything else only your resource knows.

Copyright (c) 2026 hashes. All rights reserved.
