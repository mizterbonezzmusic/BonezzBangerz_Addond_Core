fx_version 'cerulean'
game 'gta5'
lua54 'yes'
author 'mizterbonezzmusic'
description 'RM Gangs (drop-in)'
client_scripts {'client/*.lua'}
server_scripts {'@oxmysql/lib/MySQL.lua','server/*.lua'}
dependencies { 'qb-core', 'oxmysql' }
