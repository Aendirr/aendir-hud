local ready = false

local function shouldShow()
    return ready and Status.LoggedIn() and not IsPauseMenuActive() and not IsScreenFadedOut()
end

local function sendInit()
    SendNUIMessage({
        action = 'init',
        text = Config.Text.ui,
        rtl = Config.Text.rtl == true,
        colors = Config.Colors,
        status = Config.Status,
        vehicle = Config.Vehicle,
        unit = Config.SpeedUnit,
        minimap = Minimap.Apply() or false,
    })
end

AddEventHandler('aendir-hud:client:reinit', function()
    if ready then sendInit() end
end)

RegisterNUICallback('ready', function(_, cb)
    ready = true
    cb(true)
    sendInit()
end)

local function tick()
    if Minimap.Changed() then sendInit() end
    local show = shouldShow()
    local veh = cache.vehicle
    local radar = show and (veh ~= false and veh ~= nil or Config.MinimapOnFoot)
    DisplayRadar(radar)
    if not show then
        SendNUIMessage({ action = 'update', show = false })
        return Config.UpdateInterval.onFoot
    end
    SendNUIMessage({
        action = 'update',
        show = true,
        status = Status.Collect(),
        vehicle = veh and Vehicle.Collect(veh) or false,
        map = radar,
        location = radar and Config.Vehicle.street and Vehicle.Location() or false,
    })
    return veh and Config.UpdateInterval.inVehicle or Config.UpdateInterval.onFoot
end

CreateThread(function()
    while true do
        Wait(tick())
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    DisplayRadar(true)
end)
