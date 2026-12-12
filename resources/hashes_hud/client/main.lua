local COMPASS = { 'N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW' }
local lastPayload = nil
local lastVisible = nil
local hudEnabled = true

local function compass(heading)
    -- GTA headings grow counter-clockwise, compass bearings grow clockwise
    local bearing = (360.0 - heading) % 360.0
    local index = math.floor((bearing + 22.5) / 45.0) % 8 + 1
    return COMPASS[index]
end

local function setVisible(visible)
    if lastVisible == visible then return end
    lastVisible = visible
    SendNUIMessage({ type = 'visible', value = visible })
end

RegisterCommand(Config.ToggleCommand, function()
    hudEnabled = not hudEnabled
end, false)

CreateThread(function()
    while true do
        local show = hudEnabled and not IsPauseMenuActive()
        setVisible(show)

        if show then
            local ped = PlayerPedId()
            local maxHealth = GetEntityMaxHealth(ped) - 100
            local health = math.max(0, GetEntityHealth(ped) - 100)
            local healthPercent = maxHealth > 0 and math.floor(health / maxHealth * 100) or 0

            local vehicle = GetVehiclePedIsIn(ped, false)
            local speed = 0
            if vehicle ~= 0 then
                local metersPerSecond = GetEntitySpeed(vehicle)
                speed = math.floor(metersPerSecond * (Config.Units == 'mph' and 2.236936 or 3.6))
            end

            local street, zone = '', ''
            if Config.ShowLocation then
                local pos = GetEntityCoords(ped)
                local streetHash = GetStreetNameAtCoord(pos.x, pos.y, pos.z)
                street = GetStreetNameFromHashKey(streetHash)
                zone = GetLabelText(GetNameOfZone(pos.x, pos.y, pos.z))
            end

            local payload = {
                health = math.min(100, healthPercent),
                armor = GetPedArmour(ped),
                inVehicle = vehicle ~= 0,
                speed = speed,
                unit = Config.Units == 'mph' and 'mph' or 'km/h',
                street = street,
                zone = zone,
                heading = compass(GetEntityHeading(ped)),
                showLocation = Config.ShowLocation,
            }

            -- Only talk to the UI when something changed
            local encoded = json.encode(payload)
            if encoded ~= lastPayload then
                lastPayload = encoded
                SendNUIMessage({ type = 'hud', data = payload })
            end
        end

        Wait(Config.UpdateMs)
    end
end)
