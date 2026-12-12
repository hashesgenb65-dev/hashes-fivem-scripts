Config = {}

-- How often the server checks every player
Config.CheckIntervalMs = 15000

-- Kick a player who has not moved for this long
Config.KickAfterMs = 900000

-- Warn the player this long before the kick
Config.WarnBeforeMs = 60000

-- Moving less than this many units counts as standing still
Config.MoveThreshold = 2.0

-- Players with this ace permission are never kicked.
-- Example in server.cfg: add_ace group.admin hashes_afk.exempt allow
Config.ExemptAce = 'hashes_afk.exempt'

Config.KickMessage = 'You were kicked for being AFK.'
