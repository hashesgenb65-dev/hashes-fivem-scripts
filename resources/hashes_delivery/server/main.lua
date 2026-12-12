-- The server owns all job state. The client never says where it is or what it earns.
local jobs = {}
local cooldowns = {}

local function notify(src, message)
    TriggerClientEvent('hashes_delivery:client:notify', src, message)
end

local function flag(src, reason)
    print(('[hashes_delivery] %s (id %d): %s'):format(GetPlayerName(src) or 'unknown', src, reason))
end

local function playerCoords(src)
    local ped = GetPlayerPed(src)
    if ped == 0 then return nil end
    return GetEntityCoords(ped)
end

RegisterNetEvent('hashes_delivery:server:start', function()
    local src = source
    if type(src) ~= 'number' or src <= 0 then return end
    if jobs[src] then return end

    local now = GetGameTimer()
    if cooldowns[src] and now < cooldowns[src] then
        notify(src, 'Wait a moment before starting another delivery.')
        return
    end

    local pos = playerCoords(src)
    if not pos or #(pos - Config.Depot) > Config.DepotRadius + 2.0 then
        flag(src, 'tried to start a delivery away from the depot')
        return
    end

    local index = math.random(#Config.Drops)
    jobs[src] = { drop = index, startedAt = now }
    TriggerClientEvent('hashes_delivery:client:started', src, Config.Drops[index])
    notify(src, 'Delivery started. Follow the marker on your map.')
end)

RegisterNetEvent('hashes_delivery:server:complete', function()
    local src = source
    local job = jobs[src]
    if not job then return end

    local now = GetGameTimer()
    local elapsed = now - job.startedAt

    if elapsed > Config.MaxJobTimeMs then
        jobs[src] = nil
        TriggerClientEvent('hashes_delivery:client:finished', src)
        notify(src, 'This delivery expired.')
        return
    end

    if elapsed < Config.MinJobTimeMs then
        flag(src, ('completed a delivery too fast (%d ms)'):format(elapsed))
        return
    end

    local pos = playerCoords(src)
    local drop = Config.Drops[job.drop]
    if not pos or #(pos - drop) > Config.DropRadius + 2.0 then
        flag(src, 'tried to complete a delivery away from the drop-off')
        return
    end

    if Config.RequireVehicle and GetVehiclePedIsIn(GetPlayerPed(src), false) == 0 then
        notify(src, 'You need to deliver with your vehicle.')
        return
    end

    jobs[src] = nil
    cooldowns[src] = now + Config.CooldownMs

    local pay = math.random(Config.PayMin, Config.PayMax)
    Bridge.AddMoney(src, pay)
    TriggerClientEvent('hashes_delivery:client:finished', src)
    notify(src, ('Delivery complete. You earned $%d.'):format(pay))
end)

RegisterNetEvent('hashes_delivery:server:cancel', function()
    local src = source
    if jobs[src] then
        jobs[src] = nil
        TriggerClientEvent('hashes_delivery:client:finished', src)
        notify(src, 'Delivery cancelled.')
    end
end)

AddEventHandler('playerDropped', function()
    local src = source
    jobs[src] = nil
    cooldowns[src] = nil
end)
