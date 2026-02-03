
function sq_AddFunctionName(CQCzEgrC)
{
	CQCzEgrC.sq_AddFunctionName("drawAppend", "drawAppend_appendage_EssenceOfPhlegeBurn")
	CQCzEgrC.sq_AddFunctionName("proc", "proc_appendage_EssenceOfPhlegeBurn")
	CQCzEgrC.sq_AddFunctionName("onStart", "onStart_appendage_EssenceOfPhlegeBurn")
	CQCzEgrC.sq_AddFunctionName("onEnd", "onEnd_appendage_EssenceOfPhlegeBurn")
	CQCzEgrC.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_EssenceOfPhlegeBurn")
	CQCzEgrC.sq_AddFunctionName("getImmuneTypeDamageRate", "getImmuneTypeDamageRate_appendage_EssenceOfPhlegeBurn")
}

function getImmuneTypeDamageRate_appendage_EssenceOfPhlegeBurn(CQd9hmTOOk, CQyNGs2z4, CQNGnCD6u1Q)
{
	if (!CQd9hmTOOk)
		return CQyNGs2z4;
	if(!CQd9hmTOOk.getParent())
	{
		CQd9hmTOOk.setValid(false);
		return;
	}
	
	local CQbEGdWL = CQd9hmTOOk.getVar("info").get_vector(3);	
	
	return CQyNGs2z4 + CQbEGdWL;
}

function onVaildTimeEnd_appendage_EssenceOfPhlegeBurn(CQFwbnlwqi)
{
	if(!CQFwbnlwqi) return;

	local CQgcNELkFN9l = CQFwbnlwqi.getParent();
	local CQifyLp39 = CQFwbnlwqi.getSource();

	if(!CQifyLp39 || !CQgcNELkFN9l) {
		CQFwbnlwqi.setValid(false);
		return;
	}
	
}

function appendage_onStart_EssenceOfPhlegeBurn(CQ11d8bEay)
{
	local CQUJAY9U1VHK = CQ11d8bEay.getParent();
	local CQHsxiZgc = CQ11d8bEay.getSource();
	CQHsxiZgc = sq_GetCNRDObjectToSQRCharacter(CQHsxiZgc);
	if(!CQUJAY9U1VHK || !CQHsxiZgc)
	{
		CQ11d8bEay.setValid(false);
		return;
	}
	local CQjIXJEGKOB = CQ11d8bEay.getVar("info").get_vector(0);
	local CQEWx5hu = CQ11d8bEay.getVar("info").get_vector(1);
	local CQ4vXxNvtl = CQ11d8bEay.getVar("info").get_vector(2);
	
	if(CQHsxiZgc && CQUJAY9U1VHK && !CQHsxiZgc.getVar("HolyFlameobject").is_obj_vector(CQUJAY9U1VHK))
		CQHsxiZgc.getVar("HolyFlameobject").push_obj_vector(CQUJAY9U1VHK);				
	
	local CQQgeyPN5apc = CQHsxiZgc.getMyPassiveObject(26464, 0);
	if(CQQgeyPN5apc && CQUJAY9U1VHK.isInDamagableState(CQQgeyPN5apc))
	{
		local CQL35FwAU = sq_GetCurrentAttackInfo(CQQgeyPN5apc);
		sq_SetCurrentAttackBonusRate(CQL35FwAU, CQ4vXxNvtl);
		sq_SendHitObjectPacket(CQQgeyPN5apc, CQUJAY9U1VHK, 0, 0, CQEWx5hu);
	}
}

function onEnd_appendage_EssenceOfPhlegeBurn(CQlLa3kYVkS)
{
	if(!CQlLa3kYVkS)	return;
	destroyObjectByVar(CQlLa3kYVkS, "ani");
	local CQIOkT19 = CQlLa3kYVkS.getParent();
	CQIOkT19 = sq_GetCNRDObjectToActiveObject(CQIOkT19);
	
	local CQ7tJruCp1 = CQlLa3kYVkS.getSource();
	CQ7tJruCp1 = sq_GetCNRDObjectToSQRCharacter(CQ7tJruCp1);
	if(CQ7tJruCp1)
		CQ7tJruCp1.getVar("playBurnobj").remove_obj_vector(CQIOkT19);
	
	if(CQ7tJruCp1 && CQIOkT19 && CQ7tJruCp1.getVar("HolyFlameobject").is_obj_vector(CQIOkT19))
		CQ7tJruCp1.getVar("HolyFlameobject").remove_obj_vector(CQIOkT19);						
	
	return;
}

function proc_appendage_EssenceOfPhlegeBurn(CQrbkScrdhmp)
{
	if(!CQrbkScrdhmp)	return;
	local CQCjHM6ze = CQrbkScrdhmp.getParent();
	local CQd5UjJ6 = CQrbkScrdhmp.getSource();
	CQd5UjJ6 = sq_GetCNRDObjectToSQRCharacter(CQd5UjJ6);
	if(!CQCjHM6ze || !CQd5UjJ6)
	{
		CQrbkScrdhmp.setValid(false);
		return;
	}
	
	local CQyX1wisYY = CQrbkScrdhmp.getVar("info").get_vector(0);
	local CQNAiOYQIys4 = CQrbkScrdhmp.getVar("info").get_vector(1);
	
	local CQbufBCkh = 1.0 + (CQyX1wisYY - 50)/50.0;
	local CQFUSgsJyxG = 1.0 + (CQNAiOYQIys4 - 60)/60.0;
	local CQgkYmqp = CQrbkScrdhmp.getAppendageInfo().getValidTime();	
	
	
	if(CQrbkScrdhmp.getVar("ani").get_obj_vector_size() == 0)
	{
		local CQo6SsgUmX = "character/priest/effect/animation/atessenceofphlege/incinerationloop_03.ani";
		local CQ27YXB2Dlwr = sq_AddDrawOnlyAniFromParent(CQCjHM6ze, CQo6SsgUmX, 0, 1, 0);
		local CQmVCdOF8 = CQ27YXB2Dlwr.getCurrentAnimation();
		CQmVCdOF8.setImageRate(CQbufBCkh, CQFUSgsJyxG);
		CQmVCdOF8.setAutoLayerWorkAnimationAddSizeRate(CQbufBCkh);
		sq_moveWithParent(CQCjHM6ze, CQ27YXB2Dlwr);
		CQrbkScrdhmp.getVar("ani").push_obj_vector(CQ27YXB2Dlwr);
		
		if(CQd5UjJ6.getVar("playBurnobj").get_obj_vector_size() == 0)
			CQd5UjJ6.playSound("ERADICATE_CROSS_BURN_LOOP", 202110, 0, 0, 0);
		CQd5UjJ6.getVar("playBurnobj").push_obj_vector(CQCjHM6ze);
		
		sq_SetBodyEffect(CQCjHM6ze, CQd5UjJ6, true, sq_RGB(0,0,0), 100, CQgkYmqp, 100, 200);
	}
	
	return;
}

function onStart_appendage_EssenceOfPhlegeBurn(CQJDrnluE3o)
{
	if(!CQJDrnluE3o)	return;
	local CQko7p3R = CQJDrnluE3o.getParent();
	appendage_onStart_EssenceOfPhlegeBurn(CQJDrnluE3o);
	return;
}

function drawAppend_appendage_EssenceOfPhlegeBurn(CQaqILFBcp, CQ5ll8tyJ1zG, CQw9KYzYR, CQZNTi58OiU, CQzGKJEP)
{
	if(!CQaqILFBcp) return;
	local CQOEq5nrnY = CQaqILFBcp.getParent();
	if(!CQOEq5nrnY)
	{
		CQaqILFBcp.setValid(false);
		return;
	}
	
	return;
}
