local dropCoords = nil
local blip = nil

local function helpText(text)
    BeginTextCommandDisplayHelp('STRING')
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayHelp(0, false, true, -1)
end

local function drawMarker(coords, r, g, b)
    DrawMarker(1, coords.x, coords.y, coords.z - 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
        2.0, 2.0, 1.0, r, g, b, 120, false, false, 2, false, nil, nil, false)
end

local function clearJob()
    dropCoords = nil
    if blip then
        RemoveBlip(blip)
        blip = nil
    end
end

RegisterNetEvent('hashes_delivery:client:notify', function(message)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(message)
    EndTextCommandThefeedPostTicker(false, true)
end)

RegisterNetEvent('hashes_delivery:client:started', function(coords)
    clearJob()
    dropCoords = coords
    blip = AddBlipForCoord(coords.x, coords.y, coords.z)
    SetBlipSprite(blip, 1)
    SetBlipColour(blip, 5)
    SetBlipRoute(blip, true)
    BeginTextCommandSetBlipName('STRING')
    AddTextComponentSubstringPlayerName('Delivery drop-off')
    EndTextCommandSetBlipName(blip)
end)

RegisterNetEvent('hashes_delivery:client:finished', clearJob)

RegisterCommand('canceldelivery', function()
    TriggerServerEvent('hashes_delivery:server:cancel')
end, false)

CreateThread(function()
    while true do
        local wait = 1000
        local pos = GetEntityCoords(PlayerPedId())

        if not dropCoords then
            local dist = #(pos - Config.Depot)
            if dist < 20.0 then
                wait = 0
                drawMarker(Config.Depot, 0, 200, 255)
                if dist < Config.DepotRadius then
                    helpText('Press ~INPUT_CONTEXT~ to start a delivery')
                    if IsControlJustReleased(0, 38) then
                        TriggerServerEvent('hashes_delivery:server:start')
                    end
                end
            end
        else
            local dist = #(pos - dropCoords)
            if dist < 40.0 then
                wait = 0
                drawMarker(dropCoords, 255, 200, 0)
                if dist < Config.DropRadius then
                    helpText('Press ~INPUT_CONTEXT~ to hand over the delivery')
                    if IsControlJustReleased(0, 38) then
                        TriggerServerEvent('hashes_delivery:server:complete')
                    end
                end
            end
        end

        Wait(wait)
    end
end)
