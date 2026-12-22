local bridge=exports['void_bridge_sixm']
if not bridge:RegisterIntegration({name='player_log',version='1.0',events={'community.log'}}) then
 print('VOID registration denied. Check the local grant.');return
end
AddEventHandler('playerJoining',function(resource)
 local label=tostring(source):gsub('[^%w_%-]',''):sub(1,64)
 if label~='' then bridge:SendEvent('community.log',{summary='Player joined · '..label}) end
end)
AddEventHandler('playerDropped',function(resource)
 local label=tostring(source):gsub('[^%w_%-]',''):sub(1,64)
 if label~='' then bridge:SendEvent('community.log',{summary='Player disconnected · '..label}) end
end)
