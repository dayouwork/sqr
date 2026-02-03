
function checkExecutableSkill_WildWhip(CQZ5KULmo6zU)
{
	if (!CQZ5KULmo6zU) return false;
	local CQlXqaq3BQKTeZ = CQZ5KULmo6zU.sq_IsUseSkill(SKILL_WILDWHIP);
	
	if (CQlXqaq3BQKTeZ)
	{
		CQZ5KULmo6zU.sq_IntVectClear();
		CQZ5KULmo6zU.sq_IntVectPush(0);
		CQZ5KULmo6zU.sq_AddSetStatePacket(STATE_WILDWHIP, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_WildWhip(CQIC3XgHlJ)
{
	if (!CQIC3XgHlJ) return false;
	return true;
}

function onSetState_WildWhip(CQ7Sq9BUG3Mf, CQri2bOgdmt2mQ, CQCmopQMsG7, CQcTgKhu21aPq)
{
	if(!CQ7Sq9BUG3Mf) return;
	local CQA7F7Gvvn = CQ7Sq9BUG3Mf.sq_GetVectorData(CQCmopQMsG7, 0);
	CQ7Sq9BUG3Mf.setSkillSubState(CQA7F7Gvvn);
	local CQdVbcydZDFq = sq_GetSkillLevel(CQ7Sq9BUG3Mf, SKILL_WILDWHIP);

	CQ7Sq9BUG3Mf.sq_StopMove();
	switch(CQA7F7Gvvn)
	{
	case 0:
		CQ7Sq9BUG3Mf.getVar("extraRate").setFloat(0, CQ7Sq9BUG3Mf.sq_GetIntData(SKILL_WILDWHIP, 0)*0.01);
		CQ7Sq9BUG3Mf.sq_SetCurrentAnimation(ATSWORDMAN_ANI_WILDWHIP1);
		CQ7Sq9BUG3Mf.getVar("WildWhip").clear_vector();
		CQ7Sq9BUG3Mf.getVar("WildWhip").push_vector(CQ7Sq9BUG3Mf.sq_GetIntData(SKILL_WILDWHIP, 4) + 1);	
		CQ7Sq9BUG3Mf.playSound("WILDWHIP_SPIRAL_LOOP", 2021, 0,0,0);
		break;
	case 1:
		CQ7Sq9BUG3Mf.sq_SetCurrentAnimation(ATSWORDMAN_ANI_WILDWHIP2);
		sq_Rewind(sq_GetCurrentAnimation(CQ7Sq9BUG3Mf));
		CQ7Sq9BUG3Mf.getVar("WildWhip").set_vector(0, CQ7Sq9BUG3Mf.getVar("WildWhip").get_vector(0) - 1);
		if(sq_GetSkillLevel(CQ7Sq9BUG3Mf, SKILL_DEVILSWORDTECH) > 0 && CQ7Sq9BUG3Mf.isMyControlObject())
		{
			CQ7Sq9BUG3Mf.sq_StartWrite();
			CQ7Sq9BUG3Mf.sq_WriteDword(SKILL_WILDWHIP);
			CQ7Sq9BUG3Mf.sq_WriteDword(CQ7Sq9BUG3Mf.sq_GetBonusRateWithPassive(SKILL_WILDWHIP, STATE_WILDWHIP, 1, CQ7Sq9BUG3Mf.sq_GetLevelData(SKILL_DEVILSWORDTECH, 3, sq_GetSkillLevel(CQ7Sq9BUG3Mf, SKILL_DEVILSWORDTECH))*0.01));	
			CQ7Sq9BUG3Mf.sq_WriteFloat(CQ7Sq9BUG3Mf.getVar("aniSpeedRate").getFloat(0));
			CQ7Sq9BUG3Mf.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		}
		break;
	case 2:
		CQ7Sq9BUG3Mf.stopSound(2021);
		CQ7Sq9BUG3Mf.sq_SetCurrentAnimation(ATSWORDMAN_ANI_WILDWHIP3);
		break;
	}
	CQ7Sq9BUG3Mf.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_WILDWHIP1);
	CQ7Sq9BUG3Mf.sq_SetCurrentAttackBonusRate(CQ7Sq9BUG3Mf.sq_GetBonusRateWithPassive(SKILL_WILDWHIP, STATE_WILDWHIP, 1,1.0));
	changQingSetAnimationATSwordman(CQ7Sq9BUG3Mf, "extraRate");
}

function onEndState_WildWhip(CQ7z6GmBq5lfFt, CQE5nbtWQ3Ep)
{
	if(!CQ7z6GmBq5lfFt) return;
	if(CQE5nbtWQ3Ep != STATE_WILDWHIP)
		CQ7z6GmBq5lfFt.stopSound(2021);
}

function onEndCurrentAni_WildWhip(CQgqB4Hx7A)
{
	if(!CQgqB4Hx7A) return;
	if(!CQgqB4Hx7A.isMyControlObject()) return;
	local CQoltzuCq83L = CQgqB4Hx7A.getSkillSubState();
	switch(CQoltzuCq83L)
	{
	case 1:
		CQgqB4Hx7A.sq_IntVectClear();
		CQgqB4Hx7A.sq_IntVectPush(CQgqB4Hx7A.getVar("WildWhip").get_vector(0) > 0 ? 1:2);
		CQgqB4Hx7A.sq_AddSetStatePacket(STATE_WILDWHIP, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 2:
		CQgqB4Hx7A.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQgqB4Hx7A.sq_IntVectClear();
		CQgqB4Hx7A.sq_IntVectPush(CQoltzuCq83L + 1);
		CQgqB4Hx7A.sq_AddSetStatePacket(STATE_WILDWHIP, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_WildWhip(CQ289tdINeiAjO, CQmNODXwzId, CQJGz2a6E6Oq5)
{
	if(!CQ289tdINeiAjO) return;
	if(CQmNODXwzId != CQ289tdINeiAjO.getCurrentSkillIndex()) return;
	CQ289tdINeiAjO.getVar("extraRate").setFloat(0, CQ289tdINeiAjO.getVar("extraRate").getFloat(0) + 0.2);
	changQingSetAnimationATSwordman(CQ289tdINeiAjO, "extraRate");
	local CQkEZTmKfQ = getObjectATSwordmanChangQing(CQ289tdINeiAjO, 24381, "skill", SKILL_WILDWHIP, false);
	if(CQkEZTmKfQ)
		changQingSetFloatSizeATSwordman(CQkEZTmKfQ, CQ289tdINeiAjO.getVar("aniSpeedRate").getFloat(0));
}

function onKeyFrameFlag_WildWhip(CQawweRQrJJf, CQ5xZAVkK3n21I)
{
	if (!CQawweRQrJJf) return false;
	if(CQ5xZAVkK3n21I < 3)
	{
		CQawweRQrJJf.resetHitObjectList();
		sq_setCurrentAxisPos(sq_CreateDrawOnlyObject(CQawweRQrJJf, "character/swordman/effect/animation/atwildwhip/wildwhip_dust.ani", ENUM_DRAWLAYER_NORMAL, true), 0, sq_GetDistancePos(CQawweRQrJJf.getXPos(), CQawweRQrJJf.getDirection(), CQ5xZAVkK3n21I == 1 ? -100:100));
		sq_setCurrentAxisPos(sq_CreateDrawOnlyObject(CQawweRQrJJf, "character/swordman/effect/animation/atwildwhip/wildwhip_floor" + CQ5xZAVkK3n21I.tostring() + ".ani", 2, true), 0, sq_GetDistancePos(CQawweRQrJJf.getXPos(), CQawweRQrJJf.getDirection(), CQ5xZAVkK3n21I == 1 ? -100:100));
		if(CQawweRQrJJf.isMyControlObject())
			CQawweRQrJJf.sq_SetShake(CQawweRQrJJf, 2, 85);
	}
	return true;
}

function onProcCon_WildWhip(CQwdQNr2bmB)
{
	if(!CQwdQNr2bmB) return;
	local CQZf4hTpPGWC2 = CQwdQNr2bmB.getSkillSubState();
	if(CQZf4hTpPGWC2 != 1) return;
	
	sq_SetKeyxEnable(CQwdQNr2bmB, E_JUMP_COMMAND, true);
	if(sq_IsEnterCommand(CQwdQNr2bmB, E_JUMP_COMMAND))
	{
		CQwdQNr2bmB.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		return;
	}
	
	CQwdQNr2bmB.setSkillCommandEnable(SKILL_WILDWHIP, true);		
	local CQz1EQ2U5R = CQwdQNr2bmB.sq_IsEnterSkill(SKILL_WILDWHIP);
	sq_SetKeyxEnable(CQwdQNr2bmB, E_ATTACK_COMMAND, true);
	if((CQz1EQ2U5R != -1 || sq_IsEnterCommand(CQwdQNr2bmB, E_ATTACK_COMMAND)) && IsIntervalATSwordman(CQwdQNr2bmB, 20, "WildWhipInte"))
	{
		sq_BinaryStartWrite();
		sq_SendChangeSkillEffectPacket(CQwdQNr2bmB, SKILL_WILDWHIP);
	}
}



function ChangQingATSwordmanFun1WildWhip(CQOJjIDgibEE, CQ8sGVWFVDgeBw)
{
	local CQWrnRluQdD = sq_GetCustomAttackInfo(CQOJjIDgibEE, 134);
	sq_SetCurrentAttackBonusRate(CQWrnRluQdD, CQ8sGVWFVDgeBw.readDword());
	sq_SetCurrentAttackInfo(CQOJjIDgibEE, CQWrnRluQdD);
	setCurrentAnimationFromCutomIndex(CQOJjIDgibEE, 263);
	changQingSetFloatSizeATSwordman(CQOJjIDgibEE, CQ8sGVWFVDgeBw.readFloat());
}


function ChangQingATSwordmanFun3WildWhip(CQVYMUKvGWchN)
{
	if(CQVYMUKvGWchN.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQVYMUKvGWchN);
}
