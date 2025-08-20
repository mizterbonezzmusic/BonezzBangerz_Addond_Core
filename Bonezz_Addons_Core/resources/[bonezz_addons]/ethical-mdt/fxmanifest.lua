fx_version 'cerulean'
game 'gta5'
lua54 'yes'
author 'mizterbonezzmusic'
description 'Ethical MDT (drop-in)'
client_scripts {'client.lua'}
server_scripts {'@oxmysql/lib/MySQL.lua','server.lua'}
ui_page 'html/index.html'
files {'html/**.*'}
dependencies { 'qb-core', 'oxmysql' }
