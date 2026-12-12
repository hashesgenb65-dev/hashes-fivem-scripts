-- The client only asks. The server decides.
RegisterCommand('claim', function()
    TriggerServerEvent('hashes_template:server:claim')
end, false)

RegisterNetEvent('hashes_template:client:notify', function(message)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(message)
    EndTextCommandThefeedPostTicker(false, true)
end)
