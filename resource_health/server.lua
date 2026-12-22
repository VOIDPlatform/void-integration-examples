local bridge=exports['void_bridge_sixm']
if not bridge:RegisterIntegration({name='resource_health',version='1.0',events={'community.log'}}) then
 print('VOID registration denied. Check the local grant.');return
end
AddEventHandler('onResourceStart',function(resource)
 local label=tostring(resource):gsub('[^%w_%-]',''):sub(1,64)
 if label~='' then bridge:SendEvent('community.log',{summary='Resource started · '..label}) end
end)
AddEventHandler('onResourceStop',function(resource)
 local label=tostring(resource):gsub('[^%w_%-]',''):sub(1,64)
 if label~='' then bridge:SendEvent('community.log',{summary='Resource stopped · '..label}) end
end)
