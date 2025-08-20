fx_version 'cerulean'
game 'gta5'
lua54 'yes'
author 'mizterbonezzmusic'
description 'NPC Drug Dealers (simple buy/sell)'
shared_scripts {'config.lua'}
client_scripts {'client.lua'}
server_scripts {'@oxmysql/lib/MySQL.lua','server.lua'}
dependencies { 'qb-core', 'oxmysql' }
