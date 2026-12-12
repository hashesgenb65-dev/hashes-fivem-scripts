Config = {}

-- 'auto' detects qbx_core, qb-core or es_extended. Or force: 'qbox', 'qb', 'esx', 'standalone'
Config.Framework = 'auto'

-- Where players start a delivery (example coordinates, replace with your own)
Config.Depot = vector3(215.76, -810.12, 30.73)
Config.DepotRadius = 3.0

-- Possible drop-off points (example coordinates, replace with your own)
Config.Drops = {
    vector3(-47.0, -1757.0, 29.4),
    vector3(373.9, 326.9, 103.6),
    vector3(-707.5, -914.3, 19.2),
    vector3(1135.8, -982.3, 46.4),
    vector3(25.7, -1347.3, 29.5),
}
Config.DropRadius = 6.0

-- Payment per completed delivery (random between min and max, cash)
Config.PayMin = 250
Config.PayMax = 400

-- Timing, in milliseconds
Config.CooldownMs = 60000      -- wait between deliveries
Config.MinJobTimeMs = 20000    -- faster than this is treated as cheating
Config.MaxJobTimeMs = 900000   -- a job expires after this long

-- The player must be inside a vehicle when completing the delivery
Config.RequireVehicle = true
