local QBCore = exports['qb-core']:GetCoreObject()
RegisterNetEvent('bonezz:dealerBuy', function(name)
 local src = source; local Player = QBCore.Functions.GetPlayer(src); if not Player then return end
 local d = Config.Index[name]; if not d then return end
 if Player.Functions.RemoveMoney('cash', d.buy.price) then
  Player.Functions.AddItem(d.buy.item, 1, false, {})
  TriggerClientEvent('QBCore:Notify', src, ('Bought %s for $%s'):format(d.buy.item, d.buy.price), 'success')
 else TriggerClientEvent('QBCore:Notify', src, 'Not enough cash', 'error') end
end)
RegisterNetEvent('bonezz:dealerSell', function(name)
 local src = source; local Player = QBCore.Functions.GetPlayer(src); if not Player then return end
 local d = Config.Index[name]; if not d then return end
 if Player.Functions.RemoveItem(d.sell.item, 1) then
  Player.Functions.AddMoney('cash', d.sell.price)
  TriggerClientEvent('QBCore:Notify', src, ('Sold %s for $%s'):format(d.sell.item, d.sell.price), 'success')
 else TriggerClientEvent('QBCore:Notify', src, ("You don't have %s"):format(d.sell.item), 'error') end
end)
