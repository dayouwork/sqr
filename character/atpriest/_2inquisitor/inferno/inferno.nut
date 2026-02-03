
function checkExecutableSkill_Inferno(CQKRur2EYcsW)
{
	if (!CQKRur2EYcsW) return false;
	local CQT2fSDmL = CQKRur2EYcsW.sq_IsUseSkill(SKILL_INFERNO);
	
	if (CQT2fSDmL)
	{
		CQKRur2EYcsW.sq_IntVectClear();
		CQKRur2EYcsW.sq_IntVectPush(0);
		CQKRur2EYcsW.sq_AddSetStatePacket(STATE_INFERNO, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Inferno(CQsKS1t2h7F)
{
	if (!CQsKS1t2h7F) return false;
	return true;
}

function onEndState_Inferno(CQ6IcjzG, CQeWAw4U6s)
{
	if(!CQ6IcjzG) return;
	if(CQeWAw4U6s != STATE_INFERNO)
	{
		HolyFlameEnergyUse(CQ6IcjzG);
		destroyObjectByVar(CQ6IcjzG, "InfernoBack");
	}
}

function onAttack_Inferno(CQPvcOpRU4wG, CQ9gCBbNVq3, CQt3rg9u, CQBL6mZYp2)
{
	if(!CQPvcOpRU4wG || CQBL6mZYp2)	return false;
	local CQvOssE9dnPm = CQPvcOpRU4wG.getSkillSubState();
	if(CQvOssE9dnPm < 2)
	{
		local CQDtTCnAe = "character/atpriest/_2inquisitor/inferno/ap_inferno.nut";
		if(CQ9gCBbNVq3.isObjectType(17) && sq_IsHoldable(CQPvcOpRU4wG,CQ9gCBbNVq3) && !CNSquirrelAppendage.sq_IsAppendAppendage(CQ9gCBbNVq3, CQDtTCnAe))
		{
			local CQRbKdNWJMK = CQ9gCBbNVq3.getCurrentAnimation() ? sq_GetWidthObject(CQ9gCBbNVq3)/2:10;
			local CQihTnAz = CQ9gCBbNVq3.getCurrentAnimation() ? sq_GetObjectHeight(CQ9gCBbNVq3)/2:20;
			local CQ15JpeXOA = CNSquirrelAppendage.sq_AppendAppendage(CQ9gCBbNVq3, CQPvcOpRU4wG, SKILL_INFERNO, false, CQDtTCnAe, true);
			if(CQ15JpeXOA)
			{
				CQ15JpeXOA.getVar("info").clear_vector();
				CQ15JpeXOA.getVar("info").push_vector(CQRbKdNWJMK);
				CQ15JpeXOA.getVar("info").push_vector(CQihTnAz);
				sq_HoldAndDelayDie(CQ9gCBbNVq3, CQPvcOpRU4wG, true, true, false, 0, 0, ENUM_DIRECTION_NEUTRAL, CQ15JpeXOA);
				CQPvcOpRU4wG.getVar("InfernoHoldDamager").push_obj_vector(CQ9gCBbNVq3);
			}
		}
	}
	local CQUXmLkIj9WO = CQPvcOpRU4wG.sq_GetIntData(SKILL_INFERNO, 8)*0.01;		
	local CQHA281Qu = CQPvcOpRU4wG.sq_GetBonusRateWithPassive(SKILL_INFERNO, STATE_INFERNO, CQvOssE9dnPm == 2 ? 1:0,1.0);
	if(IsOnHolyFlame(CQPvcOpRU4wG))
		CQHA281Qu += (CQHA281Qu*CQUXmLkIj9WO).tointeger();
	Attack_HolyFlameAdd(CQPvcOpRU4wG, CQ9gCBbNVq3, null, CQBL6mZYp2, CQHA281Qu);		
	return true;
}

function onEndCurrentAni_Inferno(CQjuoYS5COa)
{
	if(!CQjuoYS5COa) return;
	if(!CQjuoYS5COa.isMyControlObject()) return;
	local CQEURicK = CQjuoYS5COa.getSkillSubState();
	switch(CQEURicK)
	{
	case 3:
		CQjuoYS5COa.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQjuoYS5COa.sq_IntVectClear();
		CQjuoYS5COa.sq_IntVectPush(CQEURicK + 1);
		CQjuoYS5COa.sq_AddSetStatePacket(STATE_INFERNO, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_Inferno(CQ4mDJ6pDw, CQQTR5Jj8sc1, CQL7Dxi2E)
{
	if(!CQ4mDJ6pDw) return;
	if(CQQTR5Jj8sc1 != SKILL_INFERNO) return;
	local CQlVvyYoMmQ = CQL7Dxi2E.readDword();
	
}

function onKeyFrameFlag_Inferno(CQIDVF8n, CQ7oW3IRK2)
{
	if (!CQIDVF8n) return false;
	local CQrq8TqFgn9Q = sq_GetSkillLevel(CQIDVF8n, SKILL_INFERNO);
	local CQAlOrgyP = CQIDVF8n.getSkillSubState();
	switch(CQ7oW3IRK2)
	{
	case 400:	
		sq_SetMyShake(CQIDVF8n, 3, 240);
		sq_flashScreen(CQIDVF8n,0, 10, 0, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		if(!CQIDVF8n.isMyControlObject()) return true;
		return true;
	case 404:	
		if(CQAlOrgyP == 2)
			sq_flashScreen(CQIDVF8n,0, 10, 0, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		else
		{
			
			CQIDVF8n.resetHitObjectList();
		}
		return true;
	case 406:	
		sq_SetMyShake(CQIDVF8n, 3, 240);
		return true;
	case 410:	
		CQIDVF8n.resetHitObjectList();
		return true;
	case 412:	
		sq_SetMyShake(CQIDVF8n, 3, 240);
		CQIDVF8n.resetHitObjectList();
		return true;
	case 416:	
		sq_SetMyShake(CQIDVF8n, 2, 960);
		return true;
	case 420:	
		for(local CQd8zSBY = 0; CQd8zSBY < CQIDVF8n.getVar("InfernoHoldDamager").get_obj_vector_size(); CQd8zSBY++)
		{
			local CQyNIMOBUv = CQIDVF8n.getVar("InfernoHoldDamager").get_obj_vector(CQd8zSBY);
			CQyNIMOBUv = sq_GetCNRDObjectToActiveObject(CQyNIMOBUv);
			if(!CQyNIMOBUv) continue;
			CNSquirrelAppendage.sq_RemoveAppendage(CQyNIMOBUv, "character/atpriest/_2inquisitor/inferno/ap_inferno.nut");
		}
		return true;
	case 401:	
		sq_AddDrawOnlyAniFromParent(CQIDVF8n, "character/priest/effect/animation/atinferno/3finish/inferno_finish1_fire1.ani", 10, 0, 104);
		sq_SetMyShake(CQIDVF8n, 10, 500);
		return true;
	}
	return true;
}


function po_setCustomData_Inferno(CQNGljQPCAbX, CQbELw3rT)
{
	sq_ChangeDrawLayer(CQNGljQPCAbX, 2);
    if(CQNGljQPCAbX.isMyControlObject())
        CQNGljQPCAbX.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	CQNGljQPCAbX.getVar().setFloat(0, CQbELw3rT.readFloat(0));
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_INFERNO, po_setCustomData_Inferno);


function po_onEndCurrentAni_Inferno(CQFwQOF8orr)
{
    local CQgx4BtZ = CQFwQOF8orr.getState();
    switch(CQgx4BtZ)
    {
    case 12:
        if(CQFwQOF8orr.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQFwQOF8orr);
        break;
    default:
        if(CQFwQOF8orr.isMyControlObject())
            CQFwQOF8orr.addSetStatePacket(CQgx4BtZ + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_INFERNO, po_onEndCurrentAni_Inferno);


function po_procAppend_Inferno(CQodpgxsw6)
{
	local CQ2Mhm5l1wgR = CQodpgxsw6.getObjectManager();
	local CQmHGsH5Y = CQ2Mhm5l1wgR.getFieldXPos(CQodpgxsw6.getDirection() == 0 ? 400:400, ENUM_DRAWLAYER_NORMAL);
	local CQJahXnaI4x = CQ2Mhm5l1wgR.getFieldYPos(300, 0, ENUM_DRAWLAYER_NORMAL);
	sq_SetCurrentPos(CQodpgxsw6, CQmHGsH5Y, CQJahXnaI4x, 0);
	local CQksFddq = CQodpgxsw6.getTopCharacter();
	if(!CQksFddq && CQodpgxsw6.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQodpgxsw6);
    local CQarbnXjyH = CQksFddq.getState();
	if(CQarbnXjyH != STATE_INFERNO && CQodpgxsw6.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQodpgxsw6);
		
    local CQ5YNpaHX21w = CQodpgxsw6.getState();
    switch(CQ5YNpaHX21w)
    {
    case 11:
		local CQwRyLUom = CQksFddq.getSkillSubState();
		if(CQwRyLUom == 2 && CQodpgxsw6.isMyControlObject())
			CQodpgxsw6.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_INFERNO, po_procAppend_Inferno);

