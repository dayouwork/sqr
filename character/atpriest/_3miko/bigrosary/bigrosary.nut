
function checkExecutableSkill_BigRosary(CQevSZKUou)
{
	if (!CQevSZKUou) return false;
	local CQXgd8o19NQ4 = CQevSZKUou.sq_IsUseSkill(SKILL_BIGROSARY);
	
	if (CQXgd8o19NQ4)
	{
		CQevSZKUou.sq_IntVectClear();
		CQevSZKUou.sq_IntVectPush(0);
		CQevSZKUou.sq_AddSetStatePacket(STATE_BIGROSARY, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BigRosary(CQx3AvRFw)
{
	if (!CQx3AvRFw) return false;
	return true;
}

function onSetState_BigRosary(CQqupJ4D, CQMfDnRfjmZ6, CQtte6qBIx, CQBb6cgAhrlc)
{
	if(!CQqupJ4D) return;
	local CQvhsyBYy = CQqupJ4D.sq_GetVectorData(CQtte6qBIx, 0);
	CQqupJ4D.setSkillSubState(CQvhsyBYy);
	local CQD4TGt8ZTn = sq_GetSkillLevel(CQqupJ4D, SKILL_BIGROSARY);

	CQqupJ4D.sq_StopMove();
	CQqupJ4D.sq_ZStop();
	switch(CQvhsyBYy)
	{
	case 0:
		CQqupJ4D.sq_SetCurrentAnimation(CQqupJ4D.getZPos() > 1 ? ANI_6_BIGROSARY_JUMPCAST_BODY:ANI_6_BIGROSARY_CAST_BODY);
		
		local CQRZs4zX = CQqupJ4D.getVar("RosaryPassive").get_obj_vector(0);
		CQRZs4zX = sq_GetCNRDObjectToCollisionObject(CQRZs4zX);
		if(CQRZs4zX)
			CQRZs4zX.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 1:
		CQqupJ4D.sq_SetCurrentAnimation(CQqupJ4D.getZPos() > 1 ? ANI_6_BIGROSARY_JUMPFALLING_BODY:ANI_6_BIGROSARY_FALLING_BODY);
		
		if(CQqupJ4D.isMyControlObject())
		{
			local CQiCkl4rSK = CQqupJ4D.sq_GetBonusRateWithPassive(SKILL_BIGROSARY, STATE_BIGROSARY, 0,1.0);
			local CQ1SJWGl7j6G = CQqupJ4D.sq_GetBonusRateWithPassive(SKILL_BIGROSARY, STATE_BIGROSARY, 1,1.0);
			local CQUimSy5p = CQqupJ4D.sq_GetIntData(SKILL_BIGROSARY, 1);		
			local CQHm21xsN1g = CQqupJ4D.sq_GetIntData(SKILL_BIGROSARY, 6);		
			
			CQqupJ4D.sq_StartWrite();
			CQqupJ4D.sq_WriteDword(SKILL_BIGROSARY);
			CQqupJ4D.sq_WriteDword(CQiCkl4rSK);
			CQqupJ4D.sq_WriteDword(CQ1SJWGl7j6G);
			CQqupJ4D.sq_WriteDword(CQUimSy5p);
			CQqupJ4D.sq_WriteDword(CQHm21xsN1g);
			CQqupJ4D.sq_WriteDword(CQqupJ4D.sq_GetIntData(SKILL_BIGROSARY, 2));	
			CQqupJ4D.sq_WriteDword(CQqupJ4D.sq_GetIntData(SKILL_BIGROSARY, 7));	
			CQqupJ4D.sq_SendCreatePassiveObjectPacket(24382, 0, CQqupJ4D.sq_GetInputDirection(0) == CQqupJ4D.getDirection() ? 200:0 , -1, -CQqupJ4D.getZPos());
		}
		break;
	}
	CQqupJ4D.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndState_BigRosary(CQjTok5Q, CQE7RwEjJu)
{
	if(!CQjTok5Q) return;
	if(CQE7RwEjJu == STATE_BIGROSARY) return;
	
	local CQ4ViPnJRBZ6 = CQjTok5Q.getVar("RosaryPassive").get_obj_vector(0);
	CQ4ViPnJRBZ6 = sq_GetCNRDObjectToCollisionObject(CQ4ViPnJRBZ6);
	if(CQ4ViPnJRBZ6)
		CQ4ViPnJRBZ6.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}

function onEndCurrentAni_BigRosary(CQQDRNdpO)
{
	if(!CQQDRNdpO) return;
	if(!CQQDRNdpO.isMyControlObject()) return;
	local CQLoDgCh4t1 = CQQDRNdpO.getSkillSubState();
	switch(CQLoDgCh4t1)
	{
	case 1:
		if(CQQDRNdpO.getZPos() > 1)
		{
			CQQDRNdpO.sq_IntVectClear();
			CQQDRNdpO.sq_IntVectPush(1);
			CQQDRNdpO.sq_IntVectPush(0);
			CQQDRNdpO.sq_IntVectPush(0);
			CQQDRNdpO.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
			return;
		}
		CQQDRNdpO.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQQDRNdpO.sq_IntVectClear();
		CQQDRNdpO.sq_IntVectPush(CQLoDgCh4t1 + 1);
		CQQDRNdpO.sq_AddSetStatePacket(STATE_BIGROSARY, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}


function po_onTimeEvent_BigRosary(CQ7qvqs1bC, CQrlVsmFXx9W, CQC8WC1bk)
{
    switch(CQrlVsmFXx9W)
    {
    case 0:
		CQ7qvqs1bC.resetHitObjectList();
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BIGROSARY, po_onTimeEvent_BigRosary);


function po_onKeyFrameFlag_BigRosary(CQcB8fSfiZk, CQAFOnrB)
{
	if(!CQcB8fSfiZk.isMyControlObject()) return true;
	switch(CQAFOnrB)
	{
	case 413:
		sq_SetMyShake(CQcB8fSfiZk, 1, 480);
		return true;
	case 406:
		sq_flashScreen(CQcB8fSfiZk,300, 0, 0, 51, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_COVER);	
		return true;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BIGROSARY,po_onKeyFrameFlag_BigRosary);


function po_onEndCurrentAni_BigRosary(CQdp7ETtQa)
{
    local CQywIZ2cMKVM = CQdp7ETtQa.getState();	
    switch(CQywIZ2cMKVM)
    {
    case 12:
        if(CQdp7ETtQa.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQdp7ETtQa);
        break;
    case 10:
        if(!CQdp7ETtQa.isMyControlObject()) break;
		CQdp7ETtQa.addSetStatePacket(CQdp7ETtQa.getVar().get_vector(4) == 0 ? 11:12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    default:
        if(CQdp7ETtQa.isMyControlObject())
            CQdp7ETtQa.addSetStatePacket(CQywIZ2cMKVM + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BIGROSARY, po_onEndCurrentAni_BigRosary);


function po_onAttack_BigRosary(CQBxl8D8, CQvdLvYPso, CQDfQo8eg1oy, CQR13JLlt)
{
	onAttack_TalismanChange(CQBxl8D8, CQvdLvYPso, CQDfQo8eg1oy, CQR13JLlt);
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BIGROSARY, po_onAttack_BigRosary);
