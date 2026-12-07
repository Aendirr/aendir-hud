Status = {}

local needs = { hunger = 100, thirst = 100, stress = 0 }
local QBCore

if Config.Framework == 'qb' then
    QBCore = exports['qb-core']:GetCoreObject()
end

local function playerData()
    if Config.Framework == 'qbx' then return exports.qbx_core:GetPlayerData() end
    if QBCore then return QBCore.Functions.GetPlayerData() end
    return nil
end

local function readNeeds()
    if Config.Framework == 'esx' then return end
    local state = LocalPlayer.state
    local data = playerData()
    local meta = data and data.metadata or {}
    for key in pairs(needs) do
        local value = state[key] or meta[key]
        if type(value) == 'number' then needs[key] = value end
    end
end

AddEventHandler('esx_status:onTick', function(data)
    for _, status in ipairs(data) do
        if needs[status.name] ~= nil then needs[status.name] = status.percent end
    end
end)

local function clamp(value)
    return math.floor(math.max(0, math.min(100, value)) + 0.5)
end

local function health(ped)
    local max = GetEntityMaxHealth(ped) - 100
    if max <= 0 then return 0 end
    return clamp((GetEntityHealth(ped) - 100) / max * 100)
end

local function voice()
    local state = LocalPlayer.state
    local proximity = state.proximity or {}
    return {
        talking = NetworkIsPlayerTalking(cache.playerId),
        level = proximity.index or 2,
        radio = (state.radioChannel or 0) > 0,
    }
end

function Status.Collect()
    local ped = cache.ped
    readNeeds()
    return {
        health = health(ped),
        armour = clamp(GetPedArmour(ped)),
        hunger = clamp(needs.hunger),
        thirst = clamp(needs.thirst),
        stress = clamp(needs.stress),
        stamina = clamp(100 - GetPlayerSprintStaminaRemaining(cache.playerId)),
        oxygen = IsPedSwimmingUnderWater(ped) and clamp(GetPlayerUnderwaterTimeRemaining(cache.playerId) * 10) or false,
        voice = voice(),
    }
end

function Status.LoggedIn()
    if Config.Framework == 'esx' then return true end
    return LocalPlayer.state.isLoggedIn == true
end
