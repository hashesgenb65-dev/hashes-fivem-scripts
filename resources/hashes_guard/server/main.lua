-- hashes_guard: call exports.hashes_guard:Check(...) at the top of a server event.
-- The guard never trusts the client. It only uses what the server can see.
local state = {}
local strikes = {}

local function report(src, eventName, reason)
    local line = ('[hashes_guard] %s (id %d) blocked on %s: %s'):format(
        GetPlayerName(src) or 'unknown', src, eventName, reason)
    print(line)

    if Config.WebhookUrl ~= '' then
        PerformHttpRequest(Config.WebhookUrl, function() end, 'POST', json.encode({
            username = 'hashes_guard',
            content = line:sub(1, 1900),
            allowed_mentions = { parse = {} },
        }), { ['Content-Type'] = 'application/json' })
    end
end

local function addStrike(src)
    if Config.KickAfterStrikes <= 0 then return end
    local now = GetGameTimer()
    local entry = strikes[src]
    if not entry or now - entry.last > Config.StrikeWindowMs then
        entry = { count = 0, last = now }
        strikes[src] = entry
    end
    entry.count = entry.count + 1
    entry.last = now
    if entry.count >= Config.KickAfterStrikes then
        strikes[src] = nil
        DropPlayer(src, 'Kicked: too many blocked requests.')
    end
end

local function block(src, eventName, reason)
    report(src, eventName, reason)
    addStrike(src)
    return false, reason
end

local function getState(src, eventName)
    state[src] = state[src] or {}
    state[src][eventName] = state[src][eventName] or { last = 0, count = 0, windowStart = 0 }
    return state[src][eventName]
end

-- Returns true when the request may continue, or false plus a reason.
-- opts (all optional):
--   cooldown        minimum ms between calls from one player
--   maxPerMinute    hard cap per minute
--   args            list of expected types, e.g. { 'string', 'number', 'string?' }
--                   a trailing ? allows nil, 'any' allows any type
--   maxStringLength longest allowed string argument
--   position        { coords = vector3(...), radius = 5.0 } player must be near this point
--   ace             ace permission the player must have, e.g. 'group.admin'
local function Check(src, eventName, opts, ...)
    if type(src) ~= 'number' or src <= 0 then return false, 'invalid source' end
    if type(eventName) ~= 'string' then return false, 'invalid event name' end
    opts = opts or {}

    local now = GetGameTimer()
    local s = getState(src, eventName)

    -- Rolling one-minute rate limit
    if now - s.windowStart >= 60000 then
        s.windowStart = now
        s.count = 0
    end
    s.count = s.count + 1
    if s.count > (opts.maxPerMinute or Config.DefaultMaxPerMinute) then
        return block(src, eventName, 'rate limit exceeded')
    end

    -- Cooldown: ignore early repeats quietly
    local cooldown = opts.cooldown or 0
    if cooldown > 0 and now - s.last < cooldown then
        return false, 'cooldown'
    end

    -- Argument types and sizes
    if opts.args then
        if select('#', ...) > #opts.args then
            return block(src, eventName, 'too many arguments')
        end
        local maxLen = opts.maxStringLength or Config.DefaultMaxStringLength
        for i, expected in ipairs(opts.args) do
            local value = select(i, ...)
            local optional = expected:sub(-1) == '?'
            local base = optional and expected:sub(1, -2) or expected

            if value == nil then
                if not optional then
                    return block(src, eventName, ('argument %d is missing'):format(i))
                end
            elseif base ~= 'any' then
                if type(value) ~= base then
                    return block(src, eventName, ('argument %d should be %s, got %s'):format(i, base, type(value)))
                end
                if base == 'string' and #value > maxLen then
                    return block(src, eventName, ('argument %d is too long'):format(i))
                end
                if base == 'number' and (value ~= value or value == math.huge or value == -math.huge) then
                    return block(src, eventName, ('argument %d is not a valid number'):format(i))
                end
            end
        end
    end

    -- Position, checked against the server's own view of the player
    if opts.position then
        local ped = GetPlayerPed(src)
        if ped == 0 then return false, 'no player ped' end
        local c = opts.position.coords
        local target = vector3(c.x, c.y, c.z)
        if #(GetEntityCoords(ped) - target) > opts.position.radius then
            return block(src, eventName, 'too far from the allowed position')
        end
    end

    -- Permission
    if opts.ace and not IsPlayerAceAllowed(src, opts.ace) then
        return block(src, eventName, ('missing permission %s'):format(opts.ace))
    end

    s.last = now
    return true
end

exports('Check', Check)

AddEventHandler('playerDropped', function()
    local src = source
    state[src] = nil
    strikes[src] = nil
end)
