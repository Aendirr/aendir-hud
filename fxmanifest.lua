fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'aendir-hud'
author 'Aendir Development'
version '1.0.0'
description 'Glassmorphic player and vehicle HUD for QBox / QBCore / ESX'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
    'locales/*.lua',
    'shared/locale.lua',
}

client_scripts {
    'client/status.lua',
    'client/vehicle.lua',
    'client/minimap.lua',
    'client/main.lua',
}

server_scripts {
    'server/main.lua',
}

ui_page 'web/index.html'

files {
    'web/index.html',
    'web/style.css',
    'web/vehicle.css',
    'web/status.js',
    'web/gauge.js',
    'web/app.js',
    'web/mapmask.png',
}

dependencies {
    'ox_lib',
}
