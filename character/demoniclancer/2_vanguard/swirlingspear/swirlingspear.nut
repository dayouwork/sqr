
function checkExecutableSkill_SwirlingSpear(CQJPhTJnO)
{
	if (!CQJPhTJnO) return false;
	local CQkyGri142A = CQJPhTJnO.sq_IsUseSkill(SKILL_SWIRLINGSPEAR);
	
	if (CQkyGri142A)
	{
		CQJPhTJnO.sq_IntVectClear();
		CQJPhTJnO.sq_IntVectPush(0);
		CQJPhTJnO.sq_AddSetStatePacket(STATE_SWIRLINGSPEAR, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SwirlingSpear(CQannSRD)
{
	if (!CQannSRD) return false;
	return true;
}

function onSetState_SwirlingSpear(CQFS7h4S, CQcWUFfd9sd, CQZXNQqVi, CQzAyOgP8St)
{
	if(!CQFS7h4S) return;
	local CQOudBBc = CQFS7h4S.sq_GetVectorData(CQZXNQqVi, 0);
	CQFS7h4S.setSkillSubState(CQOudBBc);
	local CQ8UPRW7Gc = sq_GetSkillLevel(CQFS7h4S, SKILL_SWIRLINGSPEAR);
	local CQWkxml = sq_GetLevelData(CQFS7h4S, SKILL_MIRAGESTREAM, 1, sq_GetSkillLevel(CQFS7h4S, SKILL_MIRAGESTREAM))*0.001;
	CQFS7h4S.getVar("MirageSub").setBool(0, true);
	
	CQFS7h4S.sq_StopMove();
	switch(CQOudBBc)
	{
	case 0:
		CQFS7h4S.sq_PlaySound("DL_SWIRLINGSPEAR");
		
		CQFS7h4S.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_SWIRLINGSPEAR][0]);
		CQFS7h4S.sq_SetCurrentAttackInfo(ATK_9_SWIRLINGSPEAR_STAB);
		CQFS7h4S.sq_SetCurrentAttackBonusRate(CQFS7h4S.sq_GetBonusRateWithPassive(SKILL_SWIRLINGSPEAR, STATE_SWIRLINGSPEAR, 0,1.0 + CQWkxml));
		
		
		local CQV6Xs3es = CQFS7h4S.sq_GetIntData(SKILL_SWIRLINGSPEAR, 0)*(sq_GetLevelData(CQFS7h4S, SKILL_SWIRLINGSPEAR, 2, CQ8UPRW7Gc)*0.01 + 1.0);
		local CQYCeXFlgzv = CQFS7h4S.sq_GetIntData(SKILL_SWIRLINGSPEAR, 3)*(sq_GetLevelData(CQFS7h4S, SKILL_SWIRLINGSPEAR, 2, CQ8UPRW7Gc)*0.01 + 1.0);
		local CQSS6dyL = sq_AttractToMe(CQFS7h4S, CQV6Xs3es.tointeger(), 190, CQYCeXFlgzv.tointeger());
		CQFS7h4S.getVar("SwirlingSpearA").setAppendage(0, CQSS6dyL);
		
		
		local CQ8UPRW7Gc = sq_GetSkillLevel(CQFS7h4S, SKILL_SWIRLINGSPEAR);
		local CQV6Xs3es = CQFS7h4S.sq_GetIntData(SKILL_SWIRLINGSPEAR, 0)*(sq_GetLevelData(CQFS7h4S, SKILL_SWIRLINGSPEAR, 2, CQ8UPRW7Gc)*0.01 + 1.0);
		local CQYCeXFlgzv = CQFS7h4S.sq_GetIntData(SKILL_SWIRLINGSPEAR, 3)*(sq_GetLevelData(CQFS7h4S, SKILL_SWIRLINGSPEAR, 2, CQ8UPRW7Gc)*0.01 + 1.0);
		
		CQFS7h4S.getVar("MirageInfo").clear_vector();
		CQFS7h4S.getVar("MirageInfo").push_vector(CQFS7h4S.sq_GetBonusRateWithPassive(SKILL_SWIRLINGSPEAR, STATE_SWIRLINGSPEAR, 0,1.0 + CQWkxml));
		CQFS7h4S.getVar("MirageInfo").push_vector(CQFS7h4S.sq_GetBonusRateWithPassive(SKILL_SWIRLINGSPEAR, STATE_SWIRLINGSPEAR, 1,1.0 + CQWkxml));
		CQFS7h4S.getVar("MirageInfo").push_vector(CQFS7h4S.sq_GetIntData(SKILL_SWIRLINGSPEAR, 6));
		CQFS7h4S.getVar("MirageInfo").push_vector(CQV6Xs3es.tointeger());
		CQFS7h4S.getVar("MirageInfo").push_vector(CQYCeXFlgzv.tointeger());
		CQFS7h4S.getVar("MirageInfo").push_vector(0);
		break;
	case 1:
		CQFS7h4S.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_SWIRLINGSPEAR][1]);
		CQFS7h4S.sq_SetCurrentAttackInfo(ATK_9_SWIRLINGSPEAR_TORNADO);
		CQFS7h4S.sq_SetCurrentAttackBonusRate(CQFS7h4S.sq_GetBonusRateWithPassive(SKILL_SWIRLINGSPEAR, STATE_SWIRLINGSPEAR, 1,1.0 + CQWkxml));
		
		CQFS7h4S.setTimeEvent(0, 40, CQFS7h4S.sq_GetIntData(SKILL_SWIRLINGSPEAR, 6), false);
		break;
	case 2:
		CQFS7h4S.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_SWIRLINGSPEAR][2]);
		
		sq_CreateDrawOnlyObject(CQFS7h4S, "character/demoniclancer/effect/animation/swirlingspear/swirlingspearc_eff_a.ani", ENUM_DRAWLAYER_NORMAL, true);
		
		if(sq_GetSkillLevel(CQFS7h4S, SKILL_FORMLESSSPEARMAN) > 0)
		{
			local CQnzk7nH72Y = (CQFS7h4S.getVar("MirageInfo").get_vector(0)*CQFS7h4S.sq_GetLevelData(SKILL_FORMLESSSPEARMAN, 0, sq_GetSkillLevel(CQFS7h4S, SKILL_FORMLESSSPEARMAN))*0.01).tointeger();
			local CQG9HYdo = (CQFS7h4S.getVar("MirageInfo").get_vector(1)*CQFS7h4S.sq_GetLevelData(SKILL_FORMLESSSPEARMAN, 1, sq_GetSkillLevel(CQFS7h4S, SKILL_FORMLESSSPEARMAN))*0.01).tointeger();
				
			CQFS7h4S.sq_StartWrite();
			CQFS7h4S.sq_WriteDword(SKILL_SWIRLINGSPEAR);
			CQFS7h4S.sq_WriteDword(0);
			CQFS7h4S.sq_WriteDword(0);
			CQFS7h4S.sq_WriteDword(0);
			CQFS7h4S.sq_WriteDword(CQnzk7nH72Y);		
			CQFS7h4S.sq_WriteDword(CQG9HYdo);		
			CQFS7h4S.sq_WriteDword(CQFS7h4S.getVar("MirageInfo").get_vector(2));		
			CQFS7h4S.sq_WriteDword(CQFS7h4S.getVar("MirageInfo").get_vector(3));		
			CQFS7h4S.sq_WriteDword(CQFS7h4S.getVar("MirageInfo").get_vector(4));		
			CQFS7h4S.sq_WriteDword(1);			
			CQFS7h4S.sq_WriteFloat(CQFS7h4S.getVar("DemonicLancerSpeedRate").getFloat(0)); 	
			CQFS7h4S.sq_SendCreatePassiveObjectPacket(24384, 0, 10, -1, 0); 
		}
		break;
	}
	
	if(CQOudBBc != 1)	
		DemonicLancerSetStaticSpeed(CQFS7h4S);
}

function onTimeEvent_SwirlingSpear(CQ3NUiXgBo, CQqG1HaMw, CQKEi5jDHvi)
{
	if(!CQ3NUiXgBo) return false;
	CQ3NUiXgBo.resetHitObjectList();
	if(CQKEi5jDHvi >= CQ3NUiXgBo.sq_GetIntData(SKILL_SWIRLINGSPEAR, 6) - 1)
	{
		CQ3NUiXgBo.sq_IntVectClear();
		CQ3NUiXgBo.sq_IntVectPush(2);
		CQ3NUiXgBo.sq_AddSetStatePacket(STATE_SWIRLINGSPEAR, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function onEndState_SwirlingSpear(CQTw1xMv, CQsxutSdIB)
{
	if(!CQTw1xMv) return;
	if(CQsxutSdIB == STATE_SWIRLINGSPEAR && CQTw1xMv.getSkillSubState() != 2) return;
	
	local CQ6dfFr = CQTw1xMv.getVar("SwirlingSpearA").getAppendage(0);
	if(CQ6dfFr)	CQ6dfFr.setValid(false);
}

function onEndCurrentAni_SwirlingSpear(CQeMS2Ttb)
{
	if(!CQeMS2Ttb) return;
	if(!CQeMS2Ttb.isMyControlObject()) return;
	local CQXHYq2xX6n = CQeMS2Ttb.getSkillSubState();
	switch(CQXHYq2xX6n)
	{
	case 2:
		CQeMS2Ttb.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQeMS2Ttb.sq_IntVectClear();
		CQeMS2Ttb.sq_IntVectPush(CQXHYq2xX6n + 1);
		CQeMS2Ttb.sq_AddSetStatePacket(STATE_SWIRLINGSPEAR, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_SwirlingSpear(CQxaVIi7, CQPrrCYOis)
{
	if (!CQxaVIi7) return false;
	local CQ9YCf7 = sq_GetSkillLevel(CQxaVIi7, SKILL_SWIRLINGSPEAR);
	local CQtRrUK6q = CQxaVIi7.getSkillSubState();
	switch(CQtRrUK6q)
	{
	case 0:
		if(!CQxaVIi7.isMyControlObject()) break;
		if(CQPrrCYOis >= 402 && CQPrrCYOis <= 406) sq_SetMyShake(CQxaVIi7, 3, 60);
		break;
	case 1:
		if(CQxaVIi7.isMyControlObject()) sq_SetMyShake(CQxaVIi7, 3, 60);
		break;
	}
	return true;
}

function onProcCon_SwirlingSpear(CQB27EoLNEg)
{
	if(!CQB27EoLNEg) return;
	
	ForceUse_DemonicLancerMirage(CQB27EoLNEg);	
}



function po_setCustomData_SwirlingSpear(CQvKIZvE, CQDIT9Bkan)
{
	local CQROKvO = CQDIT9Bkan.readDword();			
	local CQitqoQHW = CQDIT9Bkan.readDword();		
	local CQ1b3JhULv1 = CQDIT9Bkan.readDword();			
	
	CQvKIZvE.getVar().push_vector(CQDIT9Bkan.readDword());	
	CQvKIZvE.getVar().push_vector(CQDIT9Bkan.readDword());	
	CQvKIZvE.getVar().push_vector(CQDIT9Bkan.readDword());	
	CQvKIZvE.getVar().push_vector(CQDIT9Bkan.readDword());	
	CQvKIZvE.getVar().push_vector(CQDIT9Bkan.readDword());	
	CQvKIZvE.getVar().push_vector(CQDIT9Bkan.readDword());	
    
	local CQUhm6Ng = CQDIT9Bkan.readFloat();			
	CQvKIZvE.getVar().setFloat(0, CQUhm6Ng);				
	if(CQvKIZvE.isMyControlObject())
	{
		local CQH42cPMAB = sq_GetGlobalIntVector();
		sq_IntVectorClear(CQH42cPMAB);
		sq_IntVectorPush(CQH42cPMAB, CQ1b3JhULv1);
		CQvKIZvE.addSetStatePacket(10 + CQitqoQHW, CQH42cPMAB, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SWIRLINGSPEAR, po_setCustomData_SwirlingSpear);


function po_setState_SwirlingSpear(CQ4ZoyzuT, CQQPgG4voOk, CQLyF4Gd)
{
	local CQlUvluAQz = CQ4ZoyzuT.getTopCharacter();
	if(!CQlUvluAQz) 
	{
		if(CQ4ZoyzuT.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQ4ZoyzuT);
		return;
	}
	
    switch(CQQPgG4voOk)
    {
    case 10:
		DemonicLancerPassiveObjectSetAlpha(CQ4ZoyzuT, CQLyF4Gd, CQlUvluAQz, ANI_9_SWIRLINGSPEARA_BODY + 75);
		
		local CQIkBWc = sq_GetCustomAttackInfo(CQ4ZoyzuT, 27);
		sq_SetCurrentAttackBonusRate(CQIkBWc, CQ4ZoyzuT.getVar().get_vector(0));
		 sq_SetCurrentAttackInfo(CQ4ZoyzuT, CQIkBWc);
		
        break;
    case 11:
		DemonicLancerPassiveObjectSetAlpha(CQ4ZoyzuT, CQLyF4Gd, CQlUvluAQz, ANI_9_SWIRLINGSPEARB_BODY + 75);
		
		local CQIkBWc = sq_GetCustomAttackInfo(CQ4ZoyzuT, 28);
		sq_SetCurrentAttackBonusRate(CQIkBWc, CQ4ZoyzuT.getVar().get_vector(1));
		sq_SetCurrentAttackInfo(CQ4ZoyzuT, CQIkBWc);
		
		CQ4ZoyzuT.setTimeEvent(0, 40, CQ4ZoyzuT.getVar().get_vector(2), false);	
        break;
    case 12:
		DemonicLancerPassiveObjectSetAlpha(CQ4ZoyzuT, CQLyF4Gd, CQlUvluAQz, ANI_9_SWIRLINGSPEARC_BODY + 75);
		sq_CreateDrawOnlyObject(CQ4ZoyzuT, "character/demoniclancer/effect/animation/swirlingspear/swirlingspearc_eff_a.ani", ENUM_DRAWLAYER_NORMAL, true);
        break;
    case 13:
		if(CQ4ZoyzuT.getVar().get_vector(5) == 0)
			sq_AddDrawOnlyAniFromParent(CQ4ZoyzuT, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 40);
		if(CQ4ZoyzuT.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQ4ZoyzuT);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SWIRLINGSPEAR, po_setState_SwirlingSpear);


function po_onTimeEvent_SwirlingSpear(CQeCB1aXsm, CQXStkU, CQxi8wfzv)
{
    switch(CQXStkU)
    {
    case 0:
		CQeCB1aXsm.resetHitObjectList();
		if(CQxi8wfzv >= CQeCB1aXsm.getVar().get_vector(2) - 1)
		{
			if(CQeCB1aXsm.isMyControlObject())
				CQeCB1aXsm.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
			return true;
		}
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SWIRLINGSPEAR, po_onTimeEvent_SwirlingSpear);


function po_onKeyFrameFlag_SwirlingSpear(CQPmOPC6ZnA, CQ9TzNsK)
{
	local CQt7ZgmQSM = CQPmOPC6ZnA.getState();
	switch(CQt7ZgmQSM)
	{
	case 10:
		if(!CQPmOPC6ZnA.isMyControlObject()) break;
		if(CQ9TzNsK >= 402 && CQ9TzNsK <= 406) sq_SetMyShake(CQPmOPC6ZnA, 3, 60);
		break;
	case 11:
		if(CQPmOPC6ZnA.isMyControlObject()) sq_SetMyShake(CQPmOPC6ZnA, 3, 60);
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SWIRLINGSPEAR,po_onKeyFrameFlag_SwirlingSpear);


function po_onEndCurrentAni_SwirlingSpear(CQBVQq1)
{
    local CQvB4ID2m = CQBVQq1.getState();
    switch(CQvB4ID2m)
    {
    case 13:
        if(CQBVQq1.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQBVQq1);
        break;
    default:
        if(CQBVQq1.isMyControlObject())
            CQBVQq1.addSetStatePacket(CQvB4ID2m + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SWIRLINGSPEAR, po_onEndCurrentAni_SwirlingSpear);
