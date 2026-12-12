Config = {}

-- Discord webhook URL. Leave empty to print logs to the server console instead.
-- Never commit a real webhook URL to a public repository.
Config.WebhookUrl = ''

Config.BotName = 'hashes_logs'

-- What to log
Config.LogConnections = true
Config.LogChat = true

-- Discord allows about 30 webhook messages per minute, so messages are sent through a queue
Config.SendIntervalMs = 2500
Config.MaxQueue = 50

-- Embed colors
Config.Colors = {
    join = 5763719,
    leave = 15548997,
    chat = 5793266,
    custom = 10181046,
}
