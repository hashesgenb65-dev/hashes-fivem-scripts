Config = {}

-- Rate limit applied when an event does not set its own maxPerMinute
Config.DefaultMaxPerMinute = 60

-- Longest allowed string argument when an event does not set maxStringLength
Config.DefaultMaxStringLength = 200

-- Kick a player after this many blocked requests within StrikeWindowMs. 0 turns kicking off.
Config.KickAfterStrikes = 10
Config.StrikeWindowMs = 600000

-- Optional Discord webhook URL for block alerts. Leave empty to only log to the console.
Config.WebhookUrl = ''
