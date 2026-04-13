local _A = false
local _B = {["transit"]=true,["transitxxx"]=true,["transitxxx2"]=true}
local _C = {["extra_4"]={t=-0.5,s=-0.2,r=255,g=255,b=255,ra=40.0,w=60.0},["extra_8"]={t=-0.5,s=0.2,r=255,g=255,b=255,ra=40.0,w=60.0},["extra_6"]={t=-0.15,s=-1.5,r=255,g=255,b=255,ra=45.0,w=40.0},["extra_7"]={t=-0.15,s=1.5,r=255,g=255,b=255,ra=45.0,w=40.0}}
local function _D(_E)
if not _E or _E==0 or not DoesEntityExist(_E) then return false end
local _F = GetEntityModel(_E)
for _G,_ in pairs(_B) do if _F == GetHashKey(_G) then return true end end
return false
end
local function _H(_I)
local _J,_K,_L,_M = GetEntityMatrix(_I)
local _N = _J*-1.0
for _O,_P in pairs(_C) do
local _Q = GetEntityBoneIndexByName(_I,_O)
if _Q ~= -1 then
local _R = GetWorldPositionOfEntityBone(_I,_Q)
local _S = (_O=="extra_4" or _O=="extra_8") and _N or _J
local _T = _S+(_K*_P.s)+(_L*_P.t)
DrawSpotLight(_R.x,_R.y,_R.z,_T.x,_T.y,_T.z,_P.r,_P.g,_P.b,_P.ra,3.0,5.0,_P.w,0.5)
end
end
end
RegisterCommand("hakuvalo",function()
local _U = PlayerPedId()
local _V = GetVehiclePedIsIn(_U,false)
if _V ~= 0 and GetPedInVehicleSeat(_V,-1)==_U and _D(_V) then
_A = not _A
Entity(_V).state:set('hakuvalo',_A,true)
SendNUIMessage({action="show",type=_A and "on" or "off"})
end
end,false)
RegisterKeyMapping("hakuvalo","Toggle Hakuvalo","keyboard","L")
CreateThread(function()
while true do
local _W = 500
local _X = GetGamePool('CVehicle')
local _Y = PlayerPedId()
for _,_Z in ipairs(_X) do
if _D(_Z) then
local _0 = Entity(_Z).state.hakuvalo
if _0 then
_W = 0
if not IsVehicleExtraTurnedOn(_Z,1) then SetVehicleExtra(_Z,1,0) end
SetVehicleEngineOn(_Z,true,true,true)
local _1 = GetPedInVehicleSeat(_Z,-1)
if _1 == 0 then SetVehicleLights(_Z,1) else SetVehicleLights(_Z,2) end
SetVehicleLightMultiplier(_Z,1.5)
_H(_Z)
else
if IsVehicleExtraTurnedOn(_Z,1) then
SetVehicleExtra(_Z,1,1)
SetVehicleLights(_Z,0)
SetVehicleLightMultiplier(_Z,1.0)
if GetVehiclePedIsIn(_Y,false) ~= _Z then SetVehicleEngineOn(_Z,false,true,true) end
end
end
end
end
Wait(_W)
end
end)