Minimap = {}

local rect
local textureReady = false

local function aspectOffset()
    local base = 1920 / 1080
    local w, h = GetActiveScreenResolution()
    local aspect = w / h
    if aspect > base then return ((base - aspect) / 3.6) - 0.008 end
    return 0.0
end

local function loadMaskTexture()
    if textureReady then return end
    local txd = CreateRuntimeTxd('aendir_hud_map')
    CreateRuntimeTextureFromImage(txd, 'circle', 'web/mapmask.png')
    AddReplaceTexture('platform:/textures/graphics', 'radarmasksm', 'aendir_hud_map', 'circle')
    AddReplaceTexture('platform:/textures/graphics', 'radarmask1g', 'aendir_hud_map', 'circle')
    textureReady = true
end

local scaleform

local function hideHealthBars()
    scaleform = scaleform or RequestScaleformMovie('minimap')
    if not HasScaleformMovieLoaded(scaleform) then return end
    BeginScaleformMovieMethod(scaleform, 'SETUP_HEALTH_ARMOUR')
    ScaleformMovieMethodAddParamInt(3)
    EndScaleformMovieMethod()
end

local function place(name, values, offset)
    SetMinimapComponentPosition(name, 'L', 'B', values[1] + offset, values[2], values[3], values[4])
end

local function position()
    local cfg, offset = Config.Minimap, aspectOffset()
    SetMinimapClipType(1)
    place('minimap', cfg.minimap, offset)
    place('minimap_mask', cfg.mask, offset)
    place('minimap_blur', cfg.blur, offset)
    SetBigmapActive(true, false)
    Wait(0)
    SetBigmapActive(false, false)
end

local function ringRect()
    local ring = Config.Minimap.ring
    return { left = ring.left + aspectOffset(), bottom = ring.bottom, size = ring.size }
end

local function reset()
    RemoveReplaceTexture('platform:/textures/graphics', 'radarmasksm')
    RemoveReplaceTexture('platform:/textures/graphics', 'radarmask1g')
    textureReady = false
    SetMinimapClipType(0)
    SetMinimapComponentPosition('minimap', 'L', 'B', -0.0045, 0.002, 0.150, 0.188888)
    SetMinimapComponentPosition('minimap_mask', 'L', 'B', 0.020, 0.032, 0.111, 0.159)
    SetMinimapComponentPosition('minimap_blur', 'L', 'B', -0.03, 0.022, 0.266, 0.237)
    SetBigmapActive(true, false)
    Wait(0)
    SetBigmapActive(false, false)
end

function Minimap.Apply()
    if not Config.Minimap.round then
        reset()
        hideHealthBars()
        rect = nil
        return { square = true }
    end
    loadMaskTexture()
    position()
    hideHealthBars()
    rect = ringRect()
    return rect
end

function Minimap.Changed()
    if not rect then return false end
    return math.abs(ringRect().left - rect.left) > 0.0001
end

RegisterCommand('hudring', function(_, args)
    local ring = Config.Minimap.ring
    ring.left = tonumber(args[1]) or ring.left
    ring.bottom = tonumber(args[2]) or ring.bottom
    ring.size = tonumber(args[3]) or ring.size
    rect = nil
    TriggerEvent('aendir-hud:client:reinit')
    print(('[aendir-hud] ring = { left = %.3f, bottom = %.3f, size = %.3f }'):format(ring.left, ring.bottom, ring.size))
end, false)

local function guard()
    if IsBigmapActive() or IsBigmapFull() then
        SetBigmapActive(false, false)
        SetRadarBigmapEnabled(false, false)
    end
    DisableControlAction(0, 20, true)
end

CreateThread(function()
    local nextHide = 0
    while true do
        guard()
        if GetGameTimer() > nextHide then
            hideHealthBars()
            nextHide = GetGameTimer() + 1000
        end
        Wait(0)
    end
end)
