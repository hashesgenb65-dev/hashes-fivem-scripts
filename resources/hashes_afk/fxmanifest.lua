fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'hashes'
description 'Kicks idle players using server-side position checks, with a warning first'
version '1.0.0'

shared_scripts {
    'config.lua'
}

client_scripts {
    'client/main.lua'
}

server_scripts {
    'server/main.lua'
}
