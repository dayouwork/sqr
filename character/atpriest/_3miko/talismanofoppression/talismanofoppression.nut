
function checkExecutableSkill_TalismanOfOppression(CQUIC6Ox)
{
	if (!CQUIC6Ox) return false;
	local CQFQ4JJOJOIR = CQUIC6Ox.sq_IsUseSkill(SKILL_TALISMANOFOPPRESSION);
	
	if (CQFQ4JJOJOIR)
	{
		CQUIC6Ox.sq_IntVectClear();
		CQUIC6Ox.sq_IntVectPush(CQUIC6Ox.getZPos() > 2 ? 1:0);
		CQUIC6Ox.sq_AddSetStatePacket(STATE_TALISMANOFOPPRESSION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_TalismanOfOppression(CQYJFr7ewUru)
{
	if (!CQYJFr7ewUru) return false;
	return true;
}

function onSetState_TalismanOfOppression(CQSsbSKlH, CQfrBMmZYMH, CQuYtjRs, CQMRBwBq3S)
{
	if(!CQSsbSKlH) return;
	local CQn2tOO4y9rL = CQSsbSKlH.sq_GetVectorData(CQuYtjRs, 0);
	CQSsbSKlH.setSkillSubState(CQn2tOO4y9rL);
	local CQGK9BQJX = sq_GetSkillLevel(CQSsbSKlH, SKILL_TALISMANOFOPPRESSION);
	
	CQSsbSKlH.sq_StopMove();
	CQSsbSKlH.sq_ZStop();
	switch(CQn2tOO4y9rL)
	{
	case 0:
		CQSsbSKlH.sq_SetCurrentAnimation(ANI_6_ATTALISMANOFOPPRESSION);
		break;
	case 1:
		CQSsbSKlH.sq_SetCurrentAnimation(ANI_6_ATTALISMANOFOPPRESSION_JUMP);
		
		break;
	case 2:
		CQSsbSKlH.sq_SetCurrentAnimation(13);
		break;
	}
	CQSsbSKlH.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_TalismanOfOppression(CQhOORhomPp)
{
	if(!CQhOORhomPp) return;
	if(!CQhOORhomPp.isMyControlObject()) return;
	local CQoPzmFh = CQhOORhomPp.getSkillSubState();
	switch(CQoPzmFh)
	{
	case 0:
		CQhOORhomPp.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 1:
		CQhOORhomPp.sq_IntVectClear();
		CQhOORhomPp.sq_IntVectPush(1);
		CQhOORhomPp.sq_IntVectPush(0);
		CQhOORhomPp.sq_IntVectPush(0);
		CQhOORhomPp.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_TalismanOfOppression(CQ2yZst17, CQmnwXzipsx, CQJj4d4b)
{
	if(!CQ2yZst17) return;
	if(CQmnwXzipsx != SKILL_TALISMANOFOPPRESSION) return;
	local CQk5QnGfxq = CQJj4d4b.readDword();
	
}

function onKeyFrameFlag_TalismanOfOppression(CQaX4pySJEMP, CQ5AELdtR)
{
	if (!CQaX4pySJEMP) return false;
	local CQwuj7XcWU8 = sq_GetSkillLevel(CQaX4pySJEMP, SKILL_TALISMANOFOPPRESSION);
	switch(CQ5AELdtR)
	{
	case 402:
		if(CQaX4pySJEMP.isMyControlObject())
		{
			local CQZUGYaV = CQaX4pySJEMP.sq_GetBonusRateWithPassive(SKILL_TALISMANOFOPPRESSION, STATE_TALISMANOFOPPRESSION, 0,1.0);
			local CQzkniUOnM = CQaX4pySJEMP.sq_GetLevelData(SKILL_TALISMANOFOPPRESSION, 1, CQwuj7XcWU8);	
			local CQO6MHfeCbGg = CQaX4pySJEMP.sq_GetIntData(SKILL_TALISMANOFOPPRESSION, 3);					
			
			CQaX4pySJEMP.sq_StartWrite();
			CQaX4pySJEMP.sq_WriteDword(SKILL_TALISMANOFOPPRESSION);
			CQaX4pySJEMP.sq_WriteDword(1);
			CQaX4pySJEMP.sq_WriteDword(CQZUGYaV);
			CQaX4pySJEMP.sq_WriteDword(CQO6MHfeCbGg);
			CQaX4pySJEMP.sq_WriteDword(CQzkniUOnM);
			CQaX4pySJEMP.sq_SendCreatePassiveObjectPacket(24382, 0, 22, 0, 54);
		}
		return true;
	case 408:
		if(CQaX4pySJEMP.isMyControlObject())
		{
			local CQZUGYaV = CQaX4pySJEMP.sq_GetBonusRateWithPassive(SKILL_TALISMANOFOPPRESSION, STATE_TALISMANOFOPPRESSION, 0,1.0);
			local CQzkniUOnM = CQaX4pySJEMP.sq_GetLevelData(SKILL_TALISMANOFOPPRESSION, 1, CQwuj7XcWU8);	
			local CQO6MHfeCbGg = CQaX4pySJEMP.sq_GetIntData(SKILL_TALISMANOFOPPRESSION, 3);					
			
			CQaX4pySJEMP.sq_StartWrite();
			CQaX4pySJEMP.sq_WriteDword(SKILL_TALISMANOFOPPRESSION);
			CQaX4pySJEMP.sq_WriteDword(0);
			CQaX4pySJEMP.sq_WriteDword(CQZUGYaV);
			CQaX4pySJEMP.sq_WriteDword(CQO6MHfeCbGg);
			CQaX4pySJEMP.sq_WriteDword(CQzkniUOnM);
			CQaX4pySJEMP.sq_SendCreatePassiveObjectPacket(24382, 0, 40, 1, 80);
		}
		return true;
	}
	return true;
}


function po_setCustomData_TalismanOfOppression(CQfqdF1TQP3p, CQulA3D3G)
{
    CQfqdF1TQP3p.getVar().push_vector(CQulA3D3G.readDword());	
    sq_SetCurrentAttackInfoFromCustomIndex(CQfqdF1TQP3p, 59);	

    CQfqdF1TQP3p.getVar().push_vector(CQulA3D3G.readDword());	
    CQfqdF1TQP3p.getVar().push_vector(CQulA3D3G.readDword());	
    CQfqdF1TQP3p.getVar().push_vector(CQulA3D3G.readDword());	

    if(CQfqdF1TQP3p.isMyControlObject())
        CQfqdF1TQP3p.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFOPPRESSION, po_setCustomData_TalismanOfOppression);


function po_setState_TalismanOfOppression(CQM8cTWHcwf, CQnBCrlm, CQGNeAKg25)
{
    switch(CQnBCrlm)
    {
    case 10:
		local CQhG6MoGtqKC = CQM8cTWHcwf.getVar().get_vector(0);
        setCurrentAnimationFromCutomIndex(CQM8cTWHcwf, 90);
        CQM8cTWHcwf.sq_SetMoveParticle("particle/atspearofvictory.ptl", 0.0, CQhG6MoGtqKC == 0 ? 0.0:-30.0);
		if(CQhG6MoGtqKC == 1)
			sq_SetCustomRotate(CQM8cTWHcwf, sq_ToRadian(-30.0));
        CQM8cTWHcwf.setTimeEvent(0, 200, 1, false);
        break;
    case 11:
		sq_SetCustomRotate(CQM8cTWHcwf, sq_ToRadian(0.0));
		CQM8cTWHcwf.removeAllTimeEvent();
		CQM8cTWHcwf.sq_RemoveMoveParticle();
        local CQpEejviZ = CQM8cTWHcwf.getCustomAnimation(91);
        local CQ3w6Q8bU2N = CQM8cTWHcwf.getVar().get_vector(2) / 100.0;
        CQpEejviZ.setImageRateFromOriginal(CQ3w6Q8bU2N, CQ3w6Q8bU2N);
        CQpEejviZ.setAutoLayerWorkAnimationAddSizeRate(CQ3w6Q8bU2N);
        sq_SetAttackBoundingBoxSizeRate(CQpEejviZ, CQ3w6Q8bU2N, CQ3w6Q8bU2N, CQ3w6Q8bU2N);
        CQM8cTWHcwf.setCurrentAnimation(CQpEejviZ);	
		local CQqxaOLN = sq_GetCustomAttackInfo(CQM8cTWHcwf, 60);
		sq_SetCurrentAttackBonusRate(CQqxaOLN, CQM8cTWHcwf.getVar().get_vector(1));
		sq_SetCurrentAttackInfo(CQM8cTWHcwf, CQqxaOLN);
		
		local CQKdkBpS7F = CQM8cTWHcwf.getTopCharacter();
		if(!CQKdkBpS7F) return 0;
		CQKdkBpS7F.getVar("TalismanOfOppressiondamager").clear_obj_vector();
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFOPPRESSION, po_setState_TalismanOfOppression);


function po_procAppend_TalismanOfOppression(CQTMJRgtpMan)
{
	local CQsHmmN9B = CQTMJRgtpMan.getState();
	switch(CQsHmmN9B)
	{
	case 10:
		if(CQTMJRgtpMan.isMyControlObject() && CQTMJRgtpMan.getZPos() == 0)
			CQTMJRgtpMan.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFOPPRESSION,po_procAppend_TalismanOfOppression);


function po_onTimeEvent_TalismanOfOppression(CQ6a2sPCzSD, CQeriXwO, CQXY1djzfc)
{
    switch(CQeriXwO)
    {
    case 0:
        if(CQ6a2sPCzSD.isMyControlObject())
            CQ6a2sPCzSD.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFOPPRESSION, po_onTimeEvent_TalismanOfOppression);


function po_onEndCurrentAni_TalismanOfOppression(CQxRibM6IOQs)
{
    if(CQxRibM6IOQs.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQxRibM6IOQs);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFOPPRESSION, po_onEndCurrentAni_TalismanOfOppression);


function po_onAttack_TalismanOfOppression(CQP2RpyL3, CQBKDLxw, CQvIY75kXs, CQDWVYHKk4O7)
{
	onAttack_TalismanChange(CQP2RpyL3, CQBKDLxw, CQvIY75kXs, CQDWVYHKk4O7)
	local CQRvWiuEi = CQP2RpyL3.getState();
    switch(CQRvWiuEi)
    {
    case 10:
		if(CQP2RpyL3.isMyControlObject() && CQBKDLxw.isObjectType(17))
			CQP2RpyL3.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 11:
		if(sq_IsHoldable(CQP2RpyL3,CQBKDLxw) && CQBKDLxw.isObjectType(17))
		{
			local CQigVHYU8HH = CQBKDLxw.getCurrentAnimation() ? sq_GetWidthObject(CQBKDLxw)/2:10;
			local CQ1hW5C2 = CQBKDLxw.getCurrentAnimation() ? sq_GetObjectHeight(CQBKDLxw)/2:20;
			local CQU47zsGFU = CQP2RpyL3.getTopCharacter();
			if(!CQU47zsGFU) return 0;
			local CQHZItmuxFru = CNSquirrelAppendage.sq_AppendAppendage(CQBKDLxw, CQU47zsGFU, SKILL_TALISMANOFOPPRESSION, false, "character/atpriest/_3miko/talismanofoppression/ap_talismanofoppression.nut", true);				 
			if(CQHZItmuxFru) 
			{
				CQHZItmuxFru.getVar("info").clear_vector();
				CQHZItmuxFru.getVar("info").push_vector(CQigVHYU8HH);
				CQHZItmuxFru.getVar("info").push_vector(CQ1hW5C2);
				sq_HoldAndDelayDie(CQBKDLxw, CQU47zsGFU, true, true, true, 100, 100, ENUM_DIRECTION_NEUTRAL , CQHZItmuxFru);
				CQHZItmuxFru.getAppendageInfo().setValidTime(CQP2RpyL3.getVar().get_vector(3));
				CQU47zsGFU.getVar("TalismanOfOppressiondamager").push_obj_vector(CQBKDLxw);
			}
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFOPPRESSION, po_onAttack_TalismanOfOppression);
