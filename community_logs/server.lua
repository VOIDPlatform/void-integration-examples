local bridge=exports['void_bridge_sixm']
local ok=bridge:RegisterIntegration({name='community_logs',version='1.0',events={'community.log'}})
if not ok then print('Integration requires a local grant');return end
RegisterCommand('void_test_community_logs',function(source)
 if source~=0 then return end
 return bridge:SendEvent('community.log',{summary='Example server maintenance log'})
end,true)
