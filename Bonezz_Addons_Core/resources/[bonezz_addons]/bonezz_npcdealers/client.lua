local QBCore = exports['qb-core']:GetCoreObject()
local spawned = {}
local function draw3d(x,y,z,text)
 SetDrawOrigin(x,y,z,0)
 SetTextFont(4); SetTextScale(0.35,0.35); SetTextColour(255,255,255,215)
 SetTextEntry('STRING'); AddTextComponentString(text); DrawText(0.0,0.0); ClearDrawOrigin()
end
local function spawnDealer(d)
 RequestModel(d.model); while not HasModelLoaded(d.model) do Wait(0) end
 local ped = CreatePed(4, d.model, d.coords.x, d.coords.y, d.coords.z-1.0, d.coords.w or 0.0, false, true)
 SetBlockingOfNonTemporaryEvents(ped,true); FreezeEntityPosition(ped,true); SetEntityInvincible(ped,true)
 TaskStartScenarioInPlace(ped, 'WORLD_HUMAN_DRUG_DEALER', 0, true)
 table.insert(spawned, {ped=ped,data=d})
end
CreateThread(function()
 for _,d in pairs(Config.Dealers) do spawnDealer(d) end
 while true do
  local wait = 750
  local p = PlayerPedId()
  local pos = GetEntityCoords(p)
  for _,ent in pairs(spawned) do
   local d = ent.data
   if #(pos - vector3(d.coords.x,d.coords.y,d.coords.z)) < 2.0 then
    wait = 0
    draw3d(d.coords.x, d.coords.y, d.coords.z+1.0, '~g~E~w~ Buy  |  ~r~G~w~ Sell')
    if IsControlJustPressed(0,38) then TriggerServerEvent('bonezz:dealerBuy', d.name) end
    if IsControlJustPressed(0,47) then TriggerServerEvent('bonezz:dealerSell', d.name) end
   end
  end
  Wait(wait)
 end
end)
