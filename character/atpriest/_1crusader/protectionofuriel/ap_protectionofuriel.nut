
function sq_AddFunctionName(CQj2JqEB8)
{
	CQj2JqEB8.sq_AddFunctionName("proc", "proc_appendage_ProtectionOfUriel")
	CQj2JqEB8.sq_AddFunctionName("onStart", "onStart_appendage_ProtectionOfUriel")
	CQj2JqEB8.sq_AddFunctionName("onEnd", "onEnd_appendage_ProtectionOfUriel")
	CQj2JqEB8.sq_AddFunctionName("getImmuneTypeDamageRate", "getImmuneTypeDamageRate_appendage_ProtectionOfUriel")

}

function onEnd_appendage_ProtectionOfUriel(CQEKmInyqs)
{
	if(!CQEKmInyqs)	return;
	
	local CQ4I2CdcF43Y = CQEKmInyqs.getParent();
	CQ4I2CdcF43Y = sq_GetCNRDObjectToActiveObject(CQ4I2CdcF43Y);
	if(!CQ4I2CdcF43Y) return;
	if(CQ4I2CdcF43Y.getVar("SendMessage").getBool(0))					
	{
		sq_SendMessage(CQ4I2CdcF43Y, CQEKmInyqs.getVar("sendMe").getBool(0) ? OBJECT_MESSAGE_INVINCIBLE:OBJECT_MESSAGE_SUPERARMOR, 0, 0);		
		CQ4I2CdcF43Y.getVar("SendMessage").setBool(0, false);
	}
	return;
}

function getImmuneTypeDamageRate_appendage_ProtectionOfUriel(CQQWUfP8x, CQLv1UwPaEd, CQlgiEje)
{
	if (!CQQWUfP8x)
		return CQLv1UwPaEd;
	local CQIhRZ1lWU = CQQWUfP8x.getParent();
	local CQ74D8SZLoJp = CQQWUfP8x.getSource();
	if(!CQIhRZ1lWU || !CQ74D8SZLoJp)
	{
		CQQWUfP8x.setValid(false);
		return;
	}
	local CQrZYvrsn = CQQWUfP8x.getVar().get_vector(0);
	
	local CQCPVo6qAvB = "character/atpriest/_1crusader/holylight/ap_holylight.nut";
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQIhRZ1lWU, CQCPVo6qAvB))
	{
		local CQcyWJJ4 = CNSquirrelAppendage.sq_GetAppendage(CQIhRZ1lWU, CQCPVo6qAvB).getVar("HolyLight").get_vector(2);
		CQrZYvrsn = CQrZYvrsn > CQcyWJJ4 ? CQrZYvrsn:CQcyWJJ4;
	}
	
	CQLv1UwPaEd = CQLv1UwPaEd - CQrZYvrsn;
	return CQLv1UwPaEd;
}

function proc_appendage_ProtectionOfUriel(CQAnV6iJoB)
{
    if(!CQAnV6iJoB)	return;
    local CQdjWcYoBcE7 = CQAnV6iJoB.getParent();
    local CQy67y7hl = CQAnV6iJoB.getSource();
    if(!CQdjWcYoBcE7 || !CQy67y7hl)
    {
        CQAnV6iJoB.setValid(false);
        return;
    }
    local CQNCIGK1GCS = CQAnV6iJoB.getVar().get_vector(1)/2;						
    local CQgSl4qi = sq_GetDistanceObject(CQdjWcYoBcE7, CQy67y7hl, false);		
	
    local CQoiLlgbssZW = CQAnV6iJoB.getVar().get_vector(2);
    local CQ2mQWBf2 = CQAnV6iJoB.getVar().get_vector(3);
    local CQmT3VOSvT1 = CQAnV6iJoB.getVar().get_vector(4);
    local CQJ7qRQt = CQAnV6iJoB.sq_getChangeStatus("ProtectionOfUriel");
    if(!CQJ7qRQt)
    {
		if(CQgSl4qi <= CQNCIGK1GCS)
		{
			CQJ7qRQt = CQAnV6iJoB.sq_AddChangeStatus("ProtectionOfUriel", CQdjWcYoBcE7, CQy67y7hl, 0, 10, false, CQoiLlgbssZW );
			CQJ7qRQt = CQAnV6iJoB.sq_AddChangeStatus("ProtectionOfUriel", CQdjWcYoBcE7, CQy67y7hl, 0, 11, false, CQ2mQWBf2 );
			CQJ7qRQt = CQAnV6iJoB.sq_AddChangeStatus("ProtectionOfUriel", CQdjWcYoBcE7, CQy67y7hl, 0, 12, false, CQmT3VOSvT1 );
		}
    }
    else
    {
        CQJ7qRQt.clearParameter();
		if(CQgSl4qi <= CQNCIGK1GCS)
		{
			CQJ7qRQt.addParameter(10, false, CQoiLlgbssZW.tofloat());
			CQJ7qRQt.addParameter(11, false, CQ2mQWBf2.tofloat());
			CQJ7qRQt.addParameter(12, false, CQmT3VOSvT1.tofloat());
		}
    }
	
	if(CQgSl4qi <= CQNCIGK1GCS)	
	{
		if(!CQdjWcYoBcE7.getVar("SendMessage").getBool(0))					
		{
			sq_SendMessage(CQdjWcYoBcE7, CQAnV6iJoB.getVar("sendMe").getBool(0) ? OBJECT_MESSAGE_INVINCIBLE:OBJECT_MESSAGE_SUPERARMOR, 1, 0);		
			CQdjWcYoBcE7.getVar("SendMessage").setBool(0, true);
		}
	}
	else		
	{
		if(CQdjWcYoBcE7.getVar("SendMessage").getBool(0))					
		{
			sq_SendMessage(CQdjWcYoBcE7, CQAnV6iJoB.getVar("sendMe").getBool(0) ? OBJECT_MESSAGE_INVINCIBLE:OBJECT_MESSAGE_SUPERARMOR, 0, 0);		
			CQdjWcYoBcE7.getVar("SendMessage").setBool(0, false);
		}
	}
	
    return;
}


function appendage_onStart_ProtectionOfUriel(CQkV3mhcj2)
{
	
}

function onStart_appendage_ProtectionOfUriel(CQaDpaFVunIH)
{
	if(!CQaDpaFVunIH)	return;
	local CQ5ogXtO7 = CQaDpaFVunIH.getParent();
	appendage_onStart_ProtectionOfUriel(CQaDpaFVunIH);
	return;
}
