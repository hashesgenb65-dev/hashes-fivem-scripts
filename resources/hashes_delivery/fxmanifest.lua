fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'hashes'
description 'Delivery job with server-validated start and completion'
version '1.0.0'

shared_scripts {
    'config.lua'
}

client_scripts {
    'client/main.lua'
}

server_scripts {
    'server/bridge.lua',
    'server/main.lua'
}
