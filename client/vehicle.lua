Vehicle = {}

local directions = { 'N', 'NW', 'W', 'SW', 'S', 'SE', 'E', 'NE' }
local beltClasses = { [8] = true, [13] = true, [14] = true, [15] = true, [16] = true, [21] = true }

local function gear(veh, speed)
    if speed < 1 then return 'N' end
    local current = GetVehicleCurrentGear(veh)
    if current == 0 then return 'R' end
    return tostring(current)
end

local function fuel(veh)
    local state = Entity(veh).state.fuel
    return math.floor(type(state) == 'number' and state or GetVehicleFuelLevel(veh))
end

local function seatbelt(veh)
    if beltClasses[GetVehicleClass(veh)] then return nil end
    local state = LocalPlayer.state
    return state.seatbelt == true or state.harness == true
end

local function location()
    local c = GetEntityCoords(cache.ped)
    local street = GetStreetNameFromHashKey(GetStreetNameAtCoord(c.x, c.y, c.z))
    local zone = GetLabelText(GetNameOfZone(c.x, c.y, c.z))
    local index = math.floor(((GetEntityHeading(cache.ped) + 22.5) % 360) / 45) + 1
    return { street = street, zone = zone, direction = directions[index] }
end

Vehicle.Location = location

function Vehicle.Collect(veh)
    local speed = GetEntitySpeed(veh) * (Config.SpeedUnit == 'mph' and 2.236936 or 3.6)
    local cfg = Config.Vehicle
    return {
        speed = math.floor(speed),
        rpm = GetVehicleCurrentRpm(veh),
        gear = gear(veh, speed),
        fuel = cfg.fuel and fuel(veh) or false,
        engine = cfg.engine and GetVehicleEngineHealth(veh) < cfg.lowEngine or false,
        seatbelt = cfg.seatbelt and seatbelt(veh),
        driver = GetPedInVehicleSeat(veh, -1) == cache.ped,
    }
end
