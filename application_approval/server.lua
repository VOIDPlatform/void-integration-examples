local bridge=exports['void_bridge_sixm']
local ok=bridge:RegisterIntegration({name='application_approval',version='1.0',events={'application.approved'}})
if not ok then print('Integration requires a local grant');return end
RegisterCommand('void_test_application_approval',function(source)
 if source~=0 then return end
 -- The local account adapter must independently verify identity and approval.
 if not VerifiedApproval then return false end
 local account,reference=VerifiedApproval()
 if not account or not reference then return false end
 return bridge:SendEvent('application.approved',{account=account,reference=reference})
end,true)
