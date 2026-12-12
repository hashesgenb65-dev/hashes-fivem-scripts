-- Framework bridge. Start this resource AFTER your framework in server.cfg.
Bridge = {}

local framework = Config.Framework
local QBCore, ESX

if framework == 'auto' then
    if GetResourceState('qbx_core') == 'started' then
        framework = 'qbox'
    elseif GetResourceState('qb-core') == 'started' then
        framework = 'qb'
    elseif GetResourceState('es_extended') == 'started' then
        framework = 'esx'
    else
        framework = 'standalone'
    end
end

if framework == 'qb' then
    QBCore = exports['qb-core']:GetCoreObject()
elseif framework == 'esx' then
    ESX = exports['es_extended']:getSharedObject()
end

print(('[hashes_delivery] framework: %s'):format(framework))

function Bridge.AddMoney(src, amount)
    if framework == 'qbox' then
        exports.qbx_core:AddMoney(src, 'cash', amount, 'delivery-job')
    elseif framework == 'qb' then
        local player = QBCore.Functions.GetPlayer(src)
        if player then player.Functions.AddMoney('cash', amount, 'delivery-job') end
    elseif framework == 'esx' then
        local player = ESX.GetPlayerFromId(src)
        if player then player.addMoney(amount) end
    else
        print(('[hashes_delivery] standalone mode: would pay %s $%d'):format(GetPlayerName(src), amount))
    end
end
