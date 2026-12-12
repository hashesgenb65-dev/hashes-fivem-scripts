local lastClaim = {}

RegisterNetEvent('hashes_template:server:claim', function()
    local src = source
    if type(src) ~= 'number' or src <= 0 then return end

    -- Cooldown check
    local now = GetGameTimer()
    if lastClaim[src] and (now - lastClaim[src]) < Config.CooldownMs then
        return
    end

    -- Position check, done with the server's own view of the player
    local ped = GetPlayerPed(src)
    if ped == 0 then return end
    local coords = GetEntityCoords(ped)
    if #(coords - Config.Location) > Config.MaxDistance then
        print(('[hashes_template] %s tried to claim from too far away'):format(GetPlayerName(src)))
        return
    end

    lastClaim[src] = now

    -- Grant the reward here, on the server only (ESX / QBCore / Qbox bridge)
    TriggerClientEvent('hashes_template:client:notify', src, 'Reward claimed.')
end)

AddEventHandler('playerDropped', function()
    lastClaim[source] = nil
end)
