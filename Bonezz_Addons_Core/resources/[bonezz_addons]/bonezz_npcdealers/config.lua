Config = {}
Config.Dealers = {
 { name = 'chamberlain', model = `s_m_y_dealer_01`, coords = vec4(-228.05, -1418.98, 31.26, 140.0), buy = {item = 'weed_bag', price = 500}, sell = {item = 'weed_bag', price = 300} },
 { name = 'grove', model = `g_m_y_ballasout_01`, coords = vec4(107.74, -1942.98, 20.80, 48.0), buy = {item = 'cokebaggy', price = 1200}, sell = {item = 'cokebaggy', price = 900} },
}
Config.Index = {}; for _, d in pairs(Config.Dealers) do Config.Index[d.name] = d end
