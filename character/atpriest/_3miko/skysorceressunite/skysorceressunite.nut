
function checkExecutableSkill_SkySorceressUnite(CQP1q4qXur)
{
	if (!CQP1q4qXur) return false;
	local CQ9J3lhs6OaK = CQP1q4qXur.sq_IsUseSkill(SKILL_SKYSORCERESSUNITE);
	
	if (CQ9J3lhs6OaK)
	{
		CQP1q4qXur.sq_IntVectClear();
		CQP1q4qXur.sq_IntVectPush(0);
		CQP1q4qXur.sq_AddSetStatePacket(STATE_SKYSORCERESSUNITE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SkySorceressUnite(CQtspWNlm)
{
	if (!CQtspWNlm) return false;
	return true;
}

function onEndCurrentAni_SkySorceressUnite(CQBrhSt5DwF)
{
	if(!CQBrhSt5DwF) return;
	if(!CQBrhSt5DwF.isMyControlObject()) return;
	local CQvvF1zJ = CQBrhSt5DwF.getSkillSubState();
	switch(CQvvF1zJ)
	{
	case 2:
		CQBrhSt5DwF.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQBrhSt5DwF.sq_IntVectClear();
		CQBrhSt5DwF.sq_IntVectPush(CQvvF1zJ + 1);
		CQBrhSt5DwF.sq_AddSetStatePacket(STATE_SKYSORCERESSUNITE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_SkySorceressUnite(CQDgbm4qE4, CQf3NaGjMqQ)
{
	if (!CQDgbm4qE4) return false;
	local CQnLyXy2 = CQDgbm4qE4.getSkillSubState();
	local CQGONdxoKgiK = sq_GetSkillLevel(CQDgbm4qE4, SKILL_SKYSORCERESSUNITE);
	switch(CQnLyXy2)
	{
	case 0:
		switch(CQf3NaGjMqQ)
		{
		case 408:
			CQDgbm4qE4.sq_PlaySound("PW_SKYSORCERESS_UNITE_01_1");
			break;
		case 411:
			if(CQDgbm4qE4.isMyControlObject())	sq_SetMyShake(CQDgbm4qE4, 20, 40);
			break;
		case 412:	
			local CQhPtb5nb = CQDgbm4qE4.getObjectManager().getFieldXPos(0, ENUM_DRAWLAYER_NORMAL);
			local CQpy9pERPFO = CQDgbm4qE4.getObjectManager().getFieldYPos(100, 0, ENUM_DRAWLAYER_NORMAL);
			local CQ3nPLUD = "etc/ultimateskillani/atpriest_sorceress_neo.ani";
			CreatePooledObjectAni_ATPriest(CQDgbm4qE4, CQ3nPLUD, 6, CQhPtb5nb,CQpy9pERPFO,CQDgbm4qE4.getZPos(), 1, true, 1.0, 1.0, false);
			
			if(!CQDgbm4qE4.isMyControlObject()) return;
			local CQ3nPLUD = "character/priest/effect/animation/atskysorceressunite/atskysorceressunitescene01back_01.ani";
			local CQlTpB3Y = "character/priest/effect/animation/atskysorceressunite/atskysorceressunitescene01background_00.ani";
			local CQygRYtA4g2x = "character/priest/effect/animation/atskysorceressunite/atskysorceressunitescene01bottom_09.ani";
			local CQHl3TVACHFu = "character/priest/effect/animation/atskysorceressunite/atskysorceressunitescene01front_00.ani";
			destroyObjectByVar(CQDgbm4qE4, "SkySorceressUnitePool");
			sq_AddDrawOnlyAniFromParent(CQDgbm4qE4, CQ3nPLUD, 0 , -1,0);
			sq_CreateDrawOnlyObject(CQDgbm4qE4, CQlTpB3Y, 3, true);
			sq_CreateDrawOnlyObject(CQDgbm4qE4, CQygRYtA4g2x, 2, true);
			sq_CreateDrawOnlyObject(CQDgbm4qE4, CQHl3TVACHFu, ENUM_DRAWLAYER_NORMAL, true);
			break;
		}
		return true;
	case 1:
		switch(CQf3NaGjMqQ)
		{
		case 407:
			if(CQDgbm4qE4.isMyControlObject()) sq_SetMyShake(CQDgbm4qE4, 1, 1500);
			break;
		case 410:
			CQDgbm4qE4.sq_PlaySound("SKYSORCERESS_UNITE_BALLS_WHOOSH_LEFT");
			break;
		case 412:	
			if(!CQDgbm4qE4.isMyControlObject()) return;
			local CQhPtb5nb = CQDgbm4qE4.getObjectManager().getFieldXPos(0, ENUM_DRAWLAYER_NORMAL);
			local CQpy9pERPFO = CQDgbm4qE4.getObjectManager().getFieldYPos(100, 0, ENUM_DRAWLAYER_NORMAL);
			local CQgcBmPXklC = [
				"character/priest/effect/animation/atskysorceressunite/atskysorceressunitescene02screencover01_00.ani",
				"character/priest/effect/animation/atskysorceressunite/atskysorceressunitescene02screencover02_01.ani",
				"character/priest/effect/animation/atskysorceressunite/atskysorceressunitescene02screencover03_01.ani",
				"character/priest/effect/animation/atskysorceressunite/atskysorceressunitescene02screencover04_01.ani",
				"character/priest/effect/animation/atskysorceressunite/atskysorceressunitescene02screencover05_01.ani"
			];
			foreach(CQ3nPLUD in CQgcBmPXklC)
				sq_AddDrawOnlyAniFromParent(CQDgbm4qE4, CQ3nPLUD, 0 , -1,0);
			break;
		case 414:	
			if(!CQDgbm4qE4.isMyControlObject())	break;
			CQDgbm4qE4.sq_StartWrite();
			CQDgbm4qE4.sq_WriteDword(SKILL_SKYSORCERESSUNITE);
			CQDgbm4qE4.sq_WriteDword(120);
			CQDgbm4qE4.sq_WriteDword(CQDgbm4qE4.sq_GetBonusRateWithPassive(SKILL_SKYSORCERESSUNITE, STATE_SKYSORCERESSUNITE, 0,1.0));
			CQDgbm4qE4.sq_WriteDword(178);
			CQDgbm4qE4.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
			sq_flashScreen(CQDgbm4qE4,0, 40, 0, 51, sq_RGB(192, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQDgbm4qE4, 16, 70);
			break;
		case 417:
			CQDgbm4qE4.sq_PlaySound("PW_SKYSORCERESS_UNITE_02_2");
			break;	
		case 421:	
			
			if(!CQDgbm4qE4.isMyControlObject())	break;
			CQDgbm4qE4.sq_StartWrite();
			CQDgbm4qE4.sq_WriteDword(SKILL_SKYSORCERESSUNITE);
			CQDgbm4qE4.sq_WriteDword(120);
			CQDgbm4qE4.sq_WriteDword(CQDgbm4qE4.sq_GetBonusRateWithPassive(SKILL_SKYSORCERESSUNITE, STATE_SKYSORCERESSUNITE, 0,1.0));
			CQDgbm4qE4.sq_WriteDword(178);
			CQDgbm4qE4.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
			sq_flashScreen(CQDgbm4qE4,0, 40, 0, 51, sq_RGB(192, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQDgbm4qE4, 16, 70);
			break;
		case 425:	
			if(!CQDgbm4qE4.isMyControlObject())	break;
			CQDgbm4qE4.sq_StartWrite();
			CQDgbm4qE4.sq_WriteDword(SKILL_SKYSORCERESSUNITE);
			CQDgbm4qE4.sq_WriteDword(120);
			CQDgbm4qE4.sq_WriteDword(CQDgbm4qE4.sq_GetBonusRateWithPassive(SKILL_SKYSORCERESSUNITE, STATE_SKYSORCERESSUNITE, 0,1.0));
			CQDgbm4qE4.sq_WriteDword(178);
			CQDgbm4qE4.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
			sq_flashScreen(CQDgbm4qE4,0, 40, 0, 51, sq_RGB(192, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQDgbm4qE4, 16, 70);
			break;
		case 433:	
			if(!CQDgbm4qE4.isMyControlObject())	break;
			CQDgbm4qE4.sq_StartWrite();
			CQDgbm4qE4.sq_WriteDword(SKILL_SKYSORCERESSUNITE);
			CQDgbm4qE4.sq_WriteDword(120);
			CQDgbm4qE4.sq_WriteDword(CQDgbm4qE4.sq_GetBonusRateWithPassive(SKILL_SKYSORCERESSUNITE, STATE_SKYSORCERESSUNITE, 0,1.0));
			CQDgbm4qE4.sq_WriteDword(178);
			CQDgbm4qE4.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
			sq_flashScreen(CQDgbm4qE4,0, 40, 0, 51, sq_RGB(192, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQDgbm4qE4, 16, 70);
			break;
		case 438:	
			if(!CQDgbm4qE4.isMyControlObject())	break;
			CQDgbm4qE4.sq_StartWrite();
			CQDgbm4qE4.sq_WriteDword(SKILL_SKYSORCERESSUNITE);
			CQDgbm4qE4.sq_WriteDword(120);
			CQDgbm4qE4.sq_WriteDword(CQDgbm4qE4.sq_GetBonusRateWithPassive(SKILL_SKYSORCERESSUNITE, STATE_SKYSORCERESSUNITE, 0,1.0));
			CQDgbm4qE4.sq_WriteDword(178);
			CQDgbm4qE4.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
			sq_flashScreen(CQDgbm4qE4,0, 40, 0, 51, sq_RGB(192, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQDgbm4qE4, 16, 70);
			break;
		}
		return true;
	case 2:
		switch(CQf3NaGjMqQ)
		{
		case 400:
			CQDgbm4qE4.sq_PlaySound("SKYSORCERESS_UNITE_DRAGON_FLY_LEFT");
			break;
		case 422:
			CQDgbm4qE4.sq_PlaySound("PW_SKYSORCERESS_UNITE_03_2");
			break;
		case 435:	
			CQDgbm4qE4.sq_PlaySound("SKYSORCERESS_UNITE_DRAGON_GRAB_BALL");
			if(!CQDgbm4qE4.isMyControlObject())	break;
			CQDgbm4qE4.sq_StartWrite();
			CQDgbm4qE4.sq_WriteDword(SKILL_SKYSORCERESSUNITE);
			CQDgbm4qE4.sq_WriteDword(121);
			CQDgbm4qE4.sq_WriteDword(CQDgbm4qE4.sq_GetBonusRateWithPassive(SKILL_SKYSORCERESSUNITE, STATE_SKYSORCERESSUNITE, 1,1.0));
			CQDgbm4qE4.sq_WriteDword(179);
			CQDgbm4qE4.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
			break;
		case 445:	
			if(!CQDgbm4qE4.isMyControlObject())	break;
			CQDgbm4qE4.sq_StartWrite();
			CQDgbm4qE4.sq_WriteDword(SKILL_SKYSORCERESSUNITE);
			CQDgbm4qE4.sq_WriteDword(121);
			CQDgbm4qE4.sq_WriteDword(CQDgbm4qE4.sq_GetBonusRateWithPassive(SKILL_SKYSORCERESSUNITE, STATE_SKYSORCERESSUNITE, 1,1.0));
			CQDgbm4qE4.sq_WriteDword(180);
			CQDgbm4qE4.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
			sq_SetMyShake(CQDgbm4qE4, 45, 130);
			break;
		case 450:	
			CQDgbm4qE4.sq_PlaySound("SKYSORCERESS_UNITE_EXP");
			break;
		}
		return true;
	}
	return true;
}


function po_setCustomData_SkySorceressUnite(CQoRWazI, CQ228X4w74)
{
    local CQmKWdH5qkoT = sq_GetCustomAttackInfo(CQoRWazI, CQ228X4w74.readDword());
    sq_SetCurrentAttackBonusRate(CQmKWdH5qkoT, CQ228X4w74.readDword());
    sq_SetCurrentAttackInfo(CQoRWazI, CQmKWdH5qkoT);
	local CQJI8buKN = CQ228X4w74.readDword();
	setCurrentAnimationFromCutomIndex(CQoRWazI, CQJI8buKN);
	if(CQJI8buKN == 180)
		CQoRWazI.setTimeEvent(0, 50, 7, true);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SKYSORCERESSUNITE, po_setCustomData_SkySorceressUnite);


function po_onEndCurrentAni_SkySorceressUnite(CQkWOpcEx1P)
{
    if(CQkWOpcEx1P.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQkWOpcEx1P);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SKYSORCERESSUNITE, po_onEndCurrentAni_SkySorceressUnite);


function po_onTimeEvent_SkySorceressUnite(CQavlK6j, CQ5gL7a2Ri, CQw3QYUGWNUt)
{
	CQavlK6j.resetHitObjectList();
	return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SKYSORCERESSUNITE,po_onTimeEvent_SkySorceressUnite);


function po_onAttack_SkySorceressUnite(CQZ44ufU4, CQ8ZqHCR, CQWP35sFAV, CQVypzmuTxaM)
{
	local CQYnht2Yi = CQZ44ufU4.getTopCharacter();
	if(sq_IsHoldable(CQZ44ufU4,CQ8ZqHCR) && !CNSquirrelAppendage.sq_IsAppendAppendage(CQ8ZqHCR, "character/atpriest/_3miko/skysorceressunite/ap_skysorceressunite.nut") && CQYnht2Yi)
	{
		local CQSjGFDBVXD = CNSquirrelAppendage.sq_AppendAppendage(CQ8ZqHCR, CQYnht2Yi, SKILL_DREADFULFLAME, false, "character/atpriest/_3miko/skysorceressunite/ap_skysorceressunite.nut", true);				 
		if(CQSjGFDBVXD) 
			sq_HoldAndDelayDie(CQ8ZqHCR, CQYnht2Yi, true, true, true, 0, 0, ENUM_DIRECTION_NEUTRAL , CQSjGFDBVXD);
	}
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SKYSORCERESSUNITE, po_onAttack_SkySorceressUnite);



