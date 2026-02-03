
function checkExecutableSkill_GreedTheLurker(CQjrI2TsX4R6)
{
	if (!CQjrI2TsX4R6) return false;
	local CQEWlT2lU = CQjrI2TsX4R6.sq_IsUseSkill(SKILL_GREEDTHELURKER);
	
	if (CQEWlT2lU)
	{
		CQjrI2TsX4R6.sq_AddSetStatePacket(STATE_GREEDTHELURKER, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_GreedTheLurker(CQ4bKeD5SGx)
{
	if (!CQ4bKeD5SGx) return false;
	return true;
}

function onSetState_GreedTheLurker(CQQhqAtJ, CQL4KM8qpn, CQlZqhLjNDMv, CQIP3QpHe)
{
	if(!CQQhqAtJ) return;
	CQQhqAtJ.sq_StopMove();
	if(IsOnDepravitySevenSins(CQQhqAtJ))
		CQQhqAtJ.setCurrentAnimation(CQQhqAtJ.getVar().GetAnimationMap("greedreadydemon_body", "character/priest/atanimation/greedreadydemon_body.ani"));
	else
		CQQhqAtJ.sq_SetCurrentAnimation(ANI_6_GREEDREADY_BODY);
		
	CQQhqAtJ.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_GreedTheLurker(CQ7yoIboJv8)
{
	if(!CQ7yoIboJv8) return;
	if(!CQ7yoIboJv8.isMyControlObject()) return;
	CQ7yoIboJv8.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_GreedTheLurker(CQrngV9n, CQpSXj1bC3Ma)
{
	if (!CQrngV9n) return false;
	local CQRWjNBDC1Y = sq_GetSkillLevel(CQrngV9n, SKILL_GREEDTHELURKER);
	switch(CQpSXj1bC3Ma)
	{
	case 406:
	case 411:
		if(CQrngV9n.isMyControlObject())
		{
			sq_SetMyShake(CQrngV9n, 5, 240);
			local CQAXBahyn = CQrngV9n.sq_GetBonusRateWithPassive(SKILL_GREEDTHELURKER, STATE_GREEDTHELURKER, 0,1.0);
			
			local CQAXBahyn = CQrngV9n.sq_GetBonusRateWithPassive(SKILL_GREEDTHELURKER, STATE_GREEDTHELURKER, 0,1.0);
			local CQyuB9AV = CQrngV9n.sq_GetIntData(SKILL_GREEDTHELURKER, 0);		
			local CQNUtbePDs = CQrngV9n.sq_GetIntData(SKILL_GREEDTHELURKER, 1);		
			local CQbk9okc84o9 = CQrngV9n.sq_GetIntData(SKILL_GREEDTHELURKER, 5);			
			
			CQrngV9n.sq_StartWrite();
			CQrngV9n.sq_WriteDword(SKILL_GREEDTHELURKER);
			CQrngV9n.sq_WriteDword(CQAXBahyn);
			CQrngV9n.sq_WriteDword(CQyuB9AV);
			CQrngV9n.sq_WriteDword(CQNUtbePDs);
			CQrngV9n.sq_WriteDword(CQbk9okc84o9);
			CQrngV9n.sq_WriteDword(CQrngV9n.sq_GetIntData(SKILL_GREEDTHELURKER, 10));	
			CQrngV9n.sq_WriteDword(CQrngV9n.sq_GetIntData(SKILL_GREEDTHELURKER, 11));	
			CQrngV9n.sq_WriteDword(CQrngV9n.sq_GetIntData(SKILL_GREEDTHELURKER, 13));	
			
			CQrngV9n.sq_SendCreatePassiveObjectPacket(24382, 0, 25, 0, 3);
		}
		return true;
	}
	return true;
}


function po_setCustomData_GreedTheLurker(CQo7OKH7Qmf, CQ2Vz7uZ)
{
    CQo7OKH7Qmf.getVar().push_vector(CQ2Vz7uZ.readDword());	
    CQo7OKH7Qmf.getVar().push_vector(CQ2Vz7uZ.readDword());	
	local CQUDZccec = CQ2Vz7uZ.readDword();			
	local CQHFwu6lsnK = CQ2Vz7uZ.readDword();				
    CQo7OKH7Qmf.getVar().push_vector(CQUDZccec);
    CQo7OKH7Qmf.getVar().push_vector(CQHFwu6lsnK);
    CQo7OKH7Qmf.getVar().push_vector(CQ2Vz7uZ.readDword());
    CQo7OKH7Qmf.getVar().push_vector(CQ2Vz7uZ.readDword());
    CQo7OKH7Qmf.getVar().push_vector(CQ2Vz7uZ.readDword());

    local CQjpZHJ4 = sq_GetCustomAttackInfo(CQo7OKH7Qmf, 100);
    sq_SetCurrentAttackBonusRate(CQjpZHJ4, CQo7OKH7Qmf.getVar().get_vector(0));
    sq_SetCurrentAttackInfo(CQo7OKH7Qmf, CQjpZHJ4);
	
	CQo7OKH7Qmf.setTimeEvent(0, 100, CQHFwu6lsnK, false);
	sq_ChangeDrawLayer(CQo7OKH7Qmf, 2);
    if(CQo7OKH7Qmf.isMyControlObject())
        CQo7OKH7Qmf.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_GREEDTHELURKER, po_setCustomData_GreedTheLurker);


function po_onTimeEvent_GreedTheLurker(CQEQQ4iatd, CQ4z4zfq5vW9, CQQ9EtV3U)
{
    switch(CQ4z4zfq5vW9)
    {
    case 0:
		CQEQQ4iatd.resetHitObjectList();
        break;
    case 1:
		if(CQEQQ4iatd.isMyControlObject())
            CQEQQ4iatd.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_GREEDTHELURKER, po_onTimeEvent_GreedTheLurker);


function po_onEndCurrentAni_GreedTheLurker(CQLNjDIHS8a)
{
    local CQlGH2qo = CQLNjDIHS8a.getState();
    switch(CQlGH2qo)
    {
    case 12:
        if(CQLNjDIHS8a.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQLNjDIHS8a);
        break;
    default:
        if(CQLNjDIHS8a.isMyControlObject())
            CQLNjDIHS8a.addSetStatePacket(CQlGH2qo + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_GREEDTHELURKER, po_onEndCurrentAni_GreedTheLurker);


function po_onKeyFrameFlag_GreedTheLurker(CQIEnkggoO, CQ7wMeBMB6cU)
{
	local CQrxnAWDw = CQIEnkggoO.getState();
	switch(CQ7wMeBMB6cU)
	{
	case 411:
		if(CQIEnkggoO.isMyControlObject())
			sq_SetMyShake(CQIEnkggoO, 3, 1340);
		return true;
	case 426:
		CQIEnkggoO.getVar("Down").setBool(0, true);
		return true;
	case 428:
		if(CQIEnkggoO.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQIEnkggoO);
		return true;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_GREEDTHELURKER,po_onKeyFrameFlag_GreedTheLurker);


function po_procAppend_GreedTheLurker(CQCdMNlvHaQ)
{
    local CQcMyh3d = CQCdMNlvHaQ.getState();
    switch(CQcMyh3d)
    {
    case 10:
        local CQAJdQFVIm = CQCdMNlvHaQ.getVar("Pool").get_obj_vector(0);
		if(!CQAJdQFVIm) break;
		local CQdsAItt3GdZ = CQAJdQFVIm.getCurrentAnimation();
		if(sq_IsEnd(CQdsAItt3GdZ) && CQCdMNlvHaQ.isMyControlObject())
			CQCdMNlvHaQ.addSetStatePacket(CQcMyh3d + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_GREEDTHELURKER, po_procAppend_GreedTheLurker);


function po_onAttack_GreedTheLurker(CQyrcVxxy, CQNYCfZ7XnT, CQgReUEO, CQo2XanwSdbx)
{
	if(CQo2XanwSdbx || !CQNYCfZ7XnT) return 0;
	if(!CQNYCfZ7XnT.isObjectType(17)) return 0;
	local CQ23eZd67 = "character/atpriest/_4temptress/greedthelurker/ap_greedthelurker.nut";
	local CQmL69XLqAr = CQyrcVxxy.getState();
	if(CQmL69XLqAr > 11 || CNSquirrelAppendage.sq_IsAppendAppendage(CQNYCfZ7XnT, CQ23eZd67)) return 0;
	local CQJOsbaE = CNSquirrelAppendage.sq_AppendAppendage(CQNYCfZ7XnT, CQyrcVxxy, SKILL_GREEDTHELURKER, false, CQ23eZd67, true);
	sq_HoldAndDelayDie(CQNYCfZ7XnT, CQyrcVxxy, true, true, true, 0, 0, ENUM_DIRECTION_NEUTRAL, CQJOsbaE);
	
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_GREEDTHELURKER, po_onAttack_GreedTheLurker);
