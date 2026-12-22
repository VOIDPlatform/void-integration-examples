local bridge=exports['void_bridge_sixm']
local ok=bridge:RegisterIntegration({name='server_status',version='1.0',events={'server.status'}})
if not ok then print('Integration requires a local grant');return end
RegisterCommand('void_test_server_status',function(source)
 if source~=0 then return end
 return bridge:SendEvent('server.status',{summary='Players online '..#GetPlayers()})
end,true)
