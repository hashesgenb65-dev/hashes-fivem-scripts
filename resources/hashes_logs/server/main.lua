local queue = {}

local function enqueue(title, description, color)
    if Config.WebhookUrl == '' then
        print(('[hashes_logs] %s: %s'):format(title, description))
        return
    end
    if #queue >= Config.MaxQueue then
        table.remove(queue, 1)
    end
    queue[#queue + 1] = {
        title = tostring(title):sub(1, 250),
        description = tostring(description):sub(1, 3900),
        color = color,
    }
end

CreateThread(function()
    while true do
        Wait(Config.SendIntervalMs)
        local item = table.remove(queue, 1)
        if item and Config.WebhookUrl ~= '' then
            PerformHttpRequest(Config.WebhookUrl, function() end, 'POST', json.encode({
                username = Config.BotName,
                allowed_mentions = { parse = {} },
                embeds = {{
                    title = item.title,
                    description = item.description,
                    color = item.color,
                    timestamp = os.date('!%Y-%m-%dT%H:%M:%SZ'),
                }},
            }), { ['Content-Type'] = 'application/json' })
        end
    end
end)

local function license(src)
    return GetPlayerIdentifierByType(src, 'license') or 'unknown'
end

if Config.LogConnections then
    AddEventHandler('playerConnecting', function(name)
        local src = source
        enqueue('Player connecting', ('**%s**\n`%s`'):format(name, license(src)), Config.Colors.join)
    end)

    AddEventHandler('playerDropped', function(reason)
        local src = source
        enqueue('Player left', ('**%s** (id %d)\nReason: %s'):format(
            GetPlayerName(src) or 'unknown', src, tostring(reason)), Config.Colors.leave)
    end)
end

if Config.LogChat then
    AddEventHandler('chatMessage', function(src, name, message)
        if type(message) ~= 'string' or message == '' then return end
        enqueue('Chat', ('**%s** (id %d)\n%s'):format(tostring(name), src, message), Config.Colors.chat)
    end)
end

-- Other resources can log through this:
--   exports.hashes_logs:Log('Shop purchase', 'Player 12 bought a repair kit')
exports('Log', function(title, description)
    if type(title) ~= 'string' or type(description) ~= 'string' then return false end
    enqueue(title, description, Config.Colors.custom)
    return true
end)
