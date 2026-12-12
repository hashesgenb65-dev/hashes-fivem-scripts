-- The server decides who is idle from positions it reads itself.
-- A modified client cannot fake movement or hide from this check.
local tracked = {}

CreateThread(function()
    while true do
        Wait(Config.CheckIntervalMs)
        local now = GetGameTimer()

        for _, id in ipairs(GetPlayers()) do
            local src = tonumber(id)
            if src and not IsPlayerAceAllowed(src, Config.ExemptAce) then
                local ped = GetPlayerPed(src)
                if ped ~= 0 then
                    local coords = GetEntityCoords(ped)
                    local entry = tracked[src]

                    if not entry or #(coords - entry.coords) > Config.MoveThreshold then
                        tracked[src] = { coords = coords, since = now, warned = false }
                    else
                        local idle = now - entry.since
                        if idle >= Config.KickAfterMs then
                            tracked[src] = nil
                            DropPlayer(src, Config.KickMessage)
                        elseif not entry.warned and idle >= Config.KickAfterMs - Config.WarnBeforeMs then
                            entry.warned = true
                            TriggerClientEvent('hashes_afk:client:warn', src, math.ceil(Config.WarnBeforeMs / 1000))
                        end
                    end
                end
            end
        end
    end
end)

AddEventHandler('playerDropped', function()
    tracked[source] = nil
end)
