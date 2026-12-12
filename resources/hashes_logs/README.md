# hashes_logs

Sends server activity to a Discord channel through a webhook.

## Features

- Player connecting (name and license) and leaving (with the drop reason)
- Chat and command logging
- A queue that respects Discord's webhook rate limit
- Mentions are disabled in every message, so player names can't ping anyone
- `exports.hashes_logs:Log(title, description)` for logging from your own resources

## Install

1. Create a webhook in a Discord channel: Channel settings, Integrations, Webhooks.
2. Copy `hashes_logs` into `resources/` and add `ensure hashes_logs` to `server.cfg`.
3. Put the webhook URL in `config.lua`. Do not commit it to a public repository.
4. With an empty URL, logs print to the server console instead.

## Privacy

Chat logging records what players type. Turn it off with `Config.LogChat = false`,
and tell your players what you log.

Copyright (c) 2026 hashes. All rights reserved.
