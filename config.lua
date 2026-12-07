Config = {}
Locales = {}

Config.Locale = 'tr'

Config.Framework = 'qbx'

Config.ReplaceResources = {}

Config.SpeedUnit = 'kmh'
Config.MinimapOnFoot = true

Config.Minimap = {
    round = false,
    minimap = { 0.025, -0.03, 0.153, 0.24 },
    mask = { 0.135, 0.12, 0.093, 0.164 },
    blur = { 0.012, 0.022, 0.256, 0.337 },
    ring = { left = 0.030, bottom = 0.040, size = 0.225 },
}

Config.UpdateInterval = {
    onFoot = 250,
    inVehicle = 80,
}

Config.Status = {
    health = true,
    armour = true,
    hunger = true,
    thirst = true,
    stress = true,
    stamina = true,
    oxygen = true,
    voice = true,
}

Config.Vehicle = {
    fuel = true,
    seatbelt = true,
    engine = true,
    street = true,
    lowFuel = 15,
    lowEngine = 400,
}

Config.Colors = {
    health = '#ff5c7a',
    armour = '#5ca8ff',
    hunger = '#ffb347',
    thirst = '#4fd1ff',
    stress = '#c77dff',
    stamina = '#7cf29c',
    oxygen = '#8fe3ff',
    voice = '#ffffff',
}
