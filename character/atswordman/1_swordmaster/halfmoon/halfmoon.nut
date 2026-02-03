
function checkExecutableSkill_HalfMoon(CQI96NimVmSMv)
{
	if (!CQI96NimVmSMv) return false;
	local CQ4XUOOMVb8qI = CQI96NimVmSMv.sq_IsUseSkill(SKILL_HALFMOON);
	local CQolBnNFiTV = CQI96NimVmSMv.getState();
	if (CQ4XUOOMVb8qI)
	{
		if(sq_GetSkillLevel(CQI96NimVmSMv, SKILL_BLADEMASTERY) > 0 && CQI96NimVmSMv.getWeaponSubType() == 1 && CQolBnNFiTV > 14 && CQolBnNFiTV != STATE_WEAPONCOMBO)
		{
			CQI96NimVmSMv.sq_IntVectClear();
			CQI96NimVmSMv.sq_IntVectPush(1);
			CQI96NimVmSMv.sq_IntVectPush(sq_GetLevelData(CQI96NimVmSMv, SKILL_HALFMOON, 1, sq_GetSkillLevel(CQI96NimVmSMv, SKILL_HALFMOON)));
			CQI96NimVmSMv.sq_AddSetStatePacket(STATE_HALFMOON, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
		{
			CQI96NimVmSMv.sq_IsEnterSkillLastKeyUnits(SKILL_HALFMOON);
			CQI96NimVmSMv.sq_IntVectClear();
			CQI96NimVmSMv.sq_IntVectPush(0);
			CQI96NimVmSMv.sq_AddSetStatePacket(STATE_HALFMOON, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		return true;
	}
	return false;
}

function checkCommandEnable_HalfMoon(CQ28tEAbCQrIZ)
{
	if (!CQ28tEAbCQrIZ) return false;
	return true;
}

function onSetState_HalfMoon(CQmB9LxfqJ, CQJFP85BFjpU, CQkpxYHt9oRTHe, CQawZiucaGA)
{
	if(!CQmB9LxfqJ) return;
	local CQ5xwJcV1RxMJ = CQmB9LxfqJ.sq_GetVectorData(CQkpxYHt9oRTHe, 0);
	CQmB9LxfqJ.setSkillSubState(CQ5xwJcV1RxMJ);
	local CQwdZ56PYu = sq_GetSkillLevel(CQmB9LxfqJ, SKILL_HALFMOON);
	
	CQmB9LxfqJ.sq_StopMove();
	switch(CQ5xwJcV1RxMJ)
	{
	case 0:
		CQmB9LxfqJ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HALFMOON1);
		ChangQingMagicSword(CQmB9LxfqJ, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_HALFMOON1]);
		local CQZMwxaeLBmI = sq_GetLevelData(CQmB9LxfqJ, SKILL_HALFMOON, 1, CQwdZ56PYu);
		local CQz15yU7hdMyDw = CQmB9LxfqJ.sq_GetDelaySum();
		local CQOJEFfZAty = CQz15yU7hdMyDw.tofloat() / CQZMwxaeLBmI.tofloat();
		CQmB9LxfqJ.sq_SetStaticSpeedInfo(0, 0, 1000, 1000, CQOJEFfZAty, CQOJEFfZAty);
		CQmB9LxfqJ.getVar("HalfMoon0").setFloat(0, 0.0);
		if(sq_GetSkillLevel(CQmB9LxfqJ, SKILL_HEAVYSWORDMASTERY) > 0 && CQmB9LxfqJ.getWeaponSubType() == 3)	
			sq_SendMessage(CQmB9LxfqJ, OBJECT_MESSAGE_SUPERARMOR, 1, 0);
		break;
	case 1:
		CQmB9LxfqJ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HALFMOON3);
		ChangQingMagicSword(CQmB9LxfqJ, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_HALFMOON3]);
		CQmB9LxfqJ.getVar("HalfMoonTime").setInt(0, CQmB9LxfqJ.sq_GetVectorData(CQkpxYHt9oRTHe, 1));
		break;
	case 2:
		local CQZMwxaeLBmI = sq_GetLevelData(CQmB9LxfqJ, SKILL_HALFMOON, 1, CQwdZ56PYu);	
		local CQWrHTITmz = CQmB9LxfqJ.getVar("HalfMoonTime").getInt(0);						
		
		local CQVYUrq4Vejf = sq_GetIntData(CQmB9LxfqJ, SKILL_HALFMOON, 5);
		local CQYR1S2HlZG2yT = sq_GetShuttleValue(1, CQVYUrq4Vejf, CQWrHTITmz, CQZMwxaeLBmI)*0.01;
		local CQS2nMDmpTv = CQmB9LxfqJ.sq_GetBonusRateWithPassive(SKILL_HALFMOON, STATE_HALFMOON, 0, 1.0 + CQYR1S2HlZG2yT);
		
		if(sq_GetSkillLevel(CQmB9LxfqJ, SKILL_BLADEMASTERY) > 0 && CQmB9LxfqJ.getWeaponSubType() == 3)	
		{
			CQYR1S2HlZG2yT += sq_GetShuttleValue(1, sq_GetLevelData(CQmB9LxfqJ, SKILL_HEAVYSWORDMASTERY, 1, sq_GetSkillLevel(CQmB9LxfqJ, SKILL_HEAVYSWORDMASTERY)), CQWrHTITmz, CQZMwxaeLBmI)*0.01;
			if(CQWrHTITmz >= CQZMwxaeLBmI) addHeavyswordmasteryBuff(CQmB9LxfqJ);	
			CQS2nMDmpTv = CQmB9LxfqJ.sq_GetBonusRateWithPassive(SKILL_HALFMOON, STATE_HALFMOON, 0, 1.0 + CQYR1S2HlZG2yT)*2;
		}
		
		CQmB9LxfqJ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HALFMOON2);
		ChangQingMagicSword(CQmB9LxfqJ, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_HALFMOON2]);
		
		changQingSetAnimationATSwordman(CQmB9LxfqJ, "HalfMoon0");	
		local CQfKMjWhdECAu = CQmB9LxfqJ.getVar("aniSpeedRate").getFloat(0);
		local CQOJEFfZAty = CQmB9LxfqJ.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQmB9LxfqJ.getDirection()) ? 0:sq_GetShuttleValue(600, 900, CQWrHTITmz, CQZMwxaeLBmI);
		CQmB9LxfqJ.sq_SetStaticMoveInfo(0, CQOJEFfZAty, CQOJEFfZAty, false, CQmB9LxfqJ.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQmB9LxfqJ.getDirection()) ? 0:-100, true);
		CQmB9LxfqJ.sq_SetStaticMoveInfo(1, 100, 100, true);
		CQmB9LxfqJ.sq_SetMoveDirection(CQmB9LxfqJ.getDirection(), ENUM_DIRECTION_NEUTRAL);
		
		CQmB9LxfqJ.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_HALFMOON);
		CQmB9LxfqJ.sq_SetCurrentAttackBonusRate(CQS2nMDmpTv);
		
		local CQGWfO3iJjhq = sq_GetIntData(CQmB9LxfqJ, SKILL_HALFMOON, 10);	
		if(sq_GetSkillLevel(CQmB9LxfqJ, SKILL_BLADEMASTERY) > 0 && CQmB9LxfqJ.getWeaponSubType() == 3)	
			CQGWfO3iJjhq += sq_GetShuttleValue(0, sq_GetLevelData(CQmB9LxfqJ, SKILL_HEAVYSWORDMASTERY, 13, sq_GetSkillLevel(CQmB9LxfqJ, SKILL_HEAVYSWORDMASTERY)), CQWrHTITmz, CQZMwxaeLBmI);
		local CQhvABFbvoF = CQGWfO3iJjhq/100.0;
		CQmB9LxfqJ.getVar("HalfMoonSizeInt").setInt(0, CQGWfO3iJjhq);
		local CQphcgvfOMYfm = [
			"effect/animation/athalfmoon/attack_back-dodge.ani",
			"effect/animation/athalfmoon/attack_front-dodge.ani",
			"effect/animation/athalfmoon/attack_back-normal.ani",
			"effect/animation/athalfmoon/attack_front-normal.ani"
		];
		foreach(head in CQphcgvfOMYfm)
		{
			local CQ34Cm9SjR = "character/swordman/" + head;
			local CQqZrsZtuuQZ = CQmB9LxfqJ.sq_CreateCNRDAnimation(head);
			CQqZrsZtuuQZ.setImageRateFromOriginal(CQhvABFbvoF, CQhvABFbvoF);
			CQmB9LxfqJ.sq_AddStateLayerAnimation(1, CQqZrsZtuuQZ, 0, 0);
		}
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQmB9LxfqJ), CQhvABFbvoF, CQhvABFbvoF, CQhvABFbvoF);	
		
		if(CQmB9LxfqJ.isMyControlObject() && sq_GetIntData(CQmB9LxfqJ, SKILL_HALFMOON, 4) != 0)	
		{
			local CQKPCXEdCB3Avr = 4;
			if(CNSquirrelAppendage.sq_IsAppendAppendage(CQmB9LxfqJ, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut"))
				CQKPCXEdCB3Avr = CNSquirrelAppendage.sq_GetAppendage(CQmB9LxfqJ, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut").getVar("info").get_vector(0);	
			local CQS2nMDmpTv = CQmB9LxfqJ.sq_GetBonusRateWithPassive(SKILL_HALFMOON, STATE_HALFMOON, 0, 0.33) 
			CQmB9LxfqJ.sq_StartWrite();
			CQmB9LxfqJ.sq_WriteDword(SKILL_ATFLASH);
			CQmB9LxfqJ.sq_WriteDword(0);					
			CQmB9LxfqJ.sq_WriteDword(CQKPCXEdCB3Avr);				
			CQmB9LxfqJ.sq_WriteDword(CQS2nMDmpTv);				
			CQmB9LxfqJ.sq_WriteDword(400);									
			CQmB9LxfqJ.sq_WriteDword(130);									
			CQmB9LxfqJ.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		}
		break;
	}
}

function onEndCurrentAni_HalfMoon(CQsn6ndODWdQb)
{
	if(!CQsn6ndODWdQb) return;
	if(!CQsn6ndODWdQb.isMyControlObject()) return;
	local CQ6jspPx8C = CQsn6ndODWdQb.getSkillSubState();
	switch(CQ6jspPx8C)
	{
	case 2:
		CQsn6ndODWdQb.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQsn6ndODWdQb.sq_IntVectClear();
		CQsn6ndODWdQb.sq_IntVectPush(CQ6jspPx8C + 1);
		CQsn6ndODWdQb.sq_AddSetStatePacket(STATE_HALFMOON, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_HalfMoon(CQekTLw6EzTY, CQX6K8jLMeJh9w)
{
	if (!CQekTLw6EzTY) return false;
	local CQxCmYMwrLn = sq_GetSkillLevel(CQekTLw6EzTY, SKILL_HALFMOON);
	local CQPS2iATKTBCd = CQekTLw6EzTY.getSkillSubState();
	switch(CQX6K8jLMeJh9w)
	{
	case 402:
		if(sq_GetSkillLevel(CQekTLw6EzTY, SKILL_BLADEMASTERY) <= 0 || CQekTLw6EzTY.getWeaponSubType() != 3)	
			CQekTLw6EzTY.resetHitObjectList();
		break;
	}
	return true;
}

function onProcCon_HalfMoon(CQ9imJr3gE)
{
	if(!CQ9imJr3gE) return;
	local CQtm25TEPJ6E = CQ9imJr3gE.getSkillSubState();
	local CQBToxJm5hEe6l = sq_GetSkillLevel(CQ9imJr3gE, SKILL_HALFMOON);
	useDrawSwordSkillCount(CQ9imJr3gE, CQ9imJr3gE.getCurrentSkillIndex());	
	
	if(CQtm25TEPJ6E == 0)
	{
		local CQv8RtigUog = CQ9imJr3gE.isDownSkillLastKey();
		local CQSBDFYGVMSh8 = CQ9imJr3gE.sq_GetStateTimer();
		local CQfFv37iTRc532 = sq_GetLevelData(CQ9imJr3gE, SKILL_HALFMOON, 1, CQBToxJm5hEe6l);
		local CQupBTKRoyZ = sq_GetIntData(CQ9imJr3gE, SKILL_HALFMOON, 4);
		
		if(CQSBDFYGVMSh8 > CQupBTKRoyZ && (CQSBDFYGVMSh8 > CQfFv37iTRc532 || !CQv8RtigUog))
		{
			CQ9imJr3gE.sq_IntVectClear();
			CQ9imJr3gE.sq_IntVectPush(1);
			CQ9imJr3gE.sq_IntVectPush((sq_GetSkillLevel(CQ9imJr3gE, SKILL_BLADEMASTERY) > 0 && CQ9imJr3gE.getWeaponSubType() == 1) ? CQfFv37iTRc532:(CQSBDFYGVMSh8 >= CQfFv37iTRc532 ? CQfFv37iTRc532:CQSBDFYGVMSh8));	
			CQ9imJr3gE.sq_AddSetStatePacket(STATE_HALFMOON, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	else if(CQtm25TEPJ6E == 1)
	{
		if(CQ9imJr3gE.sq_GetStateTimer() > 150)
		{
			CQ9imJr3gE.sq_IntVectClear();
			CQ9imJr3gE.sq_IntVectPush(2);
			CQ9imJr3gE.sq_AddSetStatePacket(STATE_HALFMOON, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	
}

