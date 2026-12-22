local bridge=exports['void_bridge_sixm']
local ok=bridge:RegisterIntegration({name='police_events',version='1.0',events={'police.arrest','police.duty'}})
if not ok then print('Integration requires a local grant');return end
RegisterCommand('void_test_police_events',function(source)
 if source~=0 then return end
 return bridge:SendEvent('police.arrest',{officer='Test officer',suspect='Test suspect',reason='Training',department='Police'})
end,true)
