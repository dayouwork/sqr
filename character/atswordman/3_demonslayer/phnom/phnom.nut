
function checkExecutableSkill_Phnom(CQ6YyghYCuC)
{
	if (!CQ6YyghYCuC) return false;
	if(CQ6YyghYCuC.getHp() < CQ6YyghYCuC.sq_GetLevelData(SKILL_PHNOM, 0, sq_GetSkillLevel(CQ6YyghYCuC, SKILL_PHNOM)))
	{
		CQ6YyghYCuC.startCantUseSkillWarning();
		if(CQ6YyghYCuC.isMessage())
			sq_AddMessage(3599);
		return false;
	}
	
	local CQeRNmN9qBwtN = CQ6YyghYCuC.sq_IsUseSkill(SKILL_PHNOM);
	if (CQeRNmN9qBwtN)
	{
		CQ6YyghYCuC.sq_IntVectClear();
		CQ6YyghYCuC.sq_IntVectPush(CQ6YyghYCuC.sq_GetIntData(SKILL_PHNOM, 7) != 0 ?10:0);	
		CQ6YyghYCuC.sq_AddSetStatePacket(STATE_PHNOM, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Phnom(CQX3tsPAFc)
{
	if (!CQX3tsPAFc) return false;
	return true;
}

function onSetState_Phnom(CQxL9CwW9PiT, CQPOPdjzaCdzXw, CQ9txnGX1zP, CQtbXEyIYsl2C)
{
	if(!CQxL9CwW9PiT) return;
	local CQBhwLcQL5 = CQxL9CwW9PiT.sq_GetVectorData(CQ9txnGX1zP, 0);
	CQxL9CwW9PiT.setSkillSubState(CQBhwLcQL5);
	local CQv45865hTnA = sq_GetSkillLevel(CQxL9CwW9PiT, SKILL_PHNOM);
	local CQDZwYJKyENisl = CQxL9CwW9PiT.sq_GetLevelData(SKILL_PHNOM, 0, CQv45865hTnA);	
	
	CQxL9CwW9PiT.sq_StopMove();
	switch(CQBhwLcQL5)
	{
	case 0:
		CQxL9CwW9PiT.sq_SetCurrentAnimation(ATSWORDMAN_ANI_PHNOMCAST);	
		CQxL9CwW9PiT.sq_SendSetHpPacket(CQxL9CwW9PiT.getHp() - CQDZwYJKyENisl, true, CQxL9CwW9PiT);
		CQxL9CwW9PiT.getVar("PhnomRate").setFloat(0, 0.0);
		break;
	case 1:
		CQxL9CwW9PiT.sq_SetCurrentAnimation(ATSWORDMAN_ANI_PHNOMKELKUS);
		CQxL9CwW9PiT.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_PHNOM1KELKUS);
		CQxL9CwW9PiT.sq_SetCurrentAttackBonusRate(CQxL9CwW9PiT.sq_GetBonusRateWithPassive(SKILL_PHNOM, STATE_PHNOM, 1,1.0));
		break;
	case 2:
		CQxL9CwW9PiT.sq_SetCurrentAnimation(ATSWORDMAN_ANI_PHNOMDAIMUS);
		CQxL9CwW9PiT.setTimeEvent(0, CQxL9CwW9PiT.sq_GetIntData(SKILL_PHNOM, 11), CQxL9CwW9PiT.sq_GetIntData(SKILL_PHNOM, 0), true);
		break;
	case 3:
		CQxL9CwW9PiT.sq_SetCurrentAnimation(ATSWORDMAN_ANI_PHNOMEXPLOSION);
		break;
	case 10:
		CQxL9CwW9PiT.sq_SetCurrentAnimation(ATSWORDMAN_ANI_PHNOMFIXINGCAST);
		CQxL9CwW9PiT.sq_SendSetHpPacket(CQxL9CwW9PiT.getHp() - CQDZwYJKyENisl, true, CQxL9CwW9PiT);
		break;
	}
	if(CQBhwLcQL5 != 1)
		changQingSetAnimationATSwordman(CQxL9CwW9PiT, "PhnomRate");
}

function onTimeEvent_Phnom(CQRP5iip52W, CQUyaJfjUU, CQHnj5C2VoEf)
{
	if(!CQRP5iip52W) return false;
	local CQjjHxsolMh2Pt = CQRP5iip52W.getSkillSubState();
	switch(CQUyaJfjUU)
	{
	case 0:
		if(!CQRP5iip52W.isMyControlObject()) return false;
		CQRP5iip52W.sq_StartWrite();
		CQRP5iip52W.sq_WriteDword(SKILL_PHNOM);
		CQRP5iip52W.sq_WriteDword(0);
		CQRP5iip52W.sq_WriteDword(CQHnj5C2VoEf - 1);
		CQRP5iip52W.sq_WriteDword(CQRP5iip52W.sq_GetBonusRateWithPassive(SKILL_PHNOM, STATE_PHNOM, 2,1.0));	
		CQRP5iip52W.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 40);
		local CQE5UymnpvD = CQHnj5C2VoEf%2 == 0 ? "character/swordman/effect/animation/atphnom/daimus1_phnom_daimus.ani":"character/swordman/effect/animation/atphnom/daimus2_phnom_daimus.ani";
		local CQ461FRRdScAy = sq_AddDrawOnlyAniFromParent(CQRP5iip52W, CQE5UymnpvD, 0, 0, 40);
		
		if(CQHnj5C2VoEf >= CQRP5iip52W.sq_GetIntData(SKILL_PHNOM, 0))
		{
			CQRP5iip52W.sq_IntVectClear();
			CQRP5iip52W.sq_IntVectPush(CQjjHxsolMh2Pt + 1);
			CQRP5iip52W.sq_AddSetStatePacket(STATE_PHNOM, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 1:
		CQRP5iip52W.resetHitObjectList();
		break;
	}
	return false;
}

function onEndCurrentAni_Phnom(CQQCu3VFeB)
{
	if(!CQQCu3VFeB) return;
	if(!CQQCu3VFeB.isMyControlObject()) return;
	local CQLDMlWyJcqq = CQQCu3VFeB.getSkillSubState();
	switch(CQLDMlWyJcqq)
	{
	case 3:
	case 10:
		CQQCu3VFeB.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQQCu3VFeB.sq_IntVectClear();
		CQQCu3VFeB.sq_IntVectPush(CQLDMlWyJcqq + 1);
		CQQCu3VFeB.sq_AddSetStatePacket(STATE_PHNOM, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_Phnom(CQTourlYvP2xer, CQsqfS3BO7)
{
	if (!CQTourlYvP2xer) return false;
	local CQ6lSMFPjz9g = sq_GetSkillLevel(CQTourlYvP2xer, SKILL_PHNOM);
	local CQe8cjtrysI5mT = CQTourlYvP2xer.getSkillSubState();
	switch(CQe8cjtrysI5mT)
	{
	case 1:
		CQTourlYvP2xer.setTimeEvent(1, CQTourlYvP2xer.sq_GetIntData(SKILL_PHNOM, 2), CQTourlYvP2xer.sq_GetIntData(SKILL_PHNOM, 1), true);
		break;
	case 3:
		if(CQsqfS3BO7 == 1 && CQTourlYvP2xer.isMyControlObject())
		{
			CQTourlYvP2xer.sq_StartWrite();
			CQTourlYvP2xer.sq_WriteDword(SKILL_PHNOM);
			CQTourlYvP2xer.sq_WriteDword(1);
			CQTourlYvP2xer.sq_WriteDword(CQTourlYvP2xer.sq_GetBonusRateWithPassive(SKILL_PHNOM, STATE_PHNOM, 4,1.0));	
			CQTourlYvP2xer.sq_WriteDword(CQTourlYvP2xer.sq_GetIntData(SKILL_PHNOM, 3));								
			CQTourlYvP2xer.sq_SendCreatePassiveObjectPacket(24381, 0, 0, -1, 40);
		}
		break;
	case 10:	
		if(CQTourlYvP2xer.isMyControlObject())
		{
			CQTourlYvP2xer.sq_StartWrite();
			CQTourlYvP2xer.sq_WriteDword(SKILL_PHNOM);
			CQTourlYvP2xer.sq_WriteDword(10);
			CQTourlYvP2xer.sq_WriteDword(CQTourlYvP2xer.sq_GetBonusRateWithPassive(SKILL_PHNOM, STATE_PHNOM, 1,1.0));	
			CQTourlYvP2xer.sq_WriteDword(CQTourlYvP2xer.sq_GetBonusRateWithPassive(SKILL_PHNOM, STATE_PHNOM, 2,1.0));	
			CQTourlYvP2xer.sq_WriteDword(CQTourlYvP2xer.sq_GetBonusRateWithPassive(SKILL_PHNOM, STATE_PHNOM, 4,1.0));	
			CQTourlYvP2xer.sq_WriteDword(CQTourlYvP2xer.sq_GetIntData(SKILL_PHNOM, 1));							
			CQTourlYvP2xer.sq_WriteDword(CQTourlYvP2xer.sq_GetIntData(SKILL_PHNOM, 2));							
			CQTourlYvP2xer.sq_WriteDword(CQTourlYvP2xer.sq_GetIntData(SKILL_PHNOM, 11));							
			CQTourlYvP2xer.sq_WriteDword(CQTourlYvP2xer.sq_GetIntData(SKILL_PHNOM, 0));							
			CQTourlYvP2xer.sq_WriteDword(CQTourlYvP2xer.sq_GetIntData(SKILL_PHNOM, 3));							
			CQTourlYvP2xer.sq_SendCreatePassiveObjectPacket(24381, 0, 200, 0, 10);
		}
		break;
	}
	return true;
}

function onProcCon_Phnom(CQXBCwz8X5T)
{
	if(!CQXBCwz8X5T) return;
	local CQxFrOLZmTHDq = CQXBCwz8X5T.getSkillSubState();
	
	sq_SetKeyxEnable(CQXBCwz8X5T, E_JUMP_COMMAND, true);
	if(sq_IsEnterCommand(CQXBCwz8X5T, E_JUMP_COMMAND))
		CQXBCwz8X5T.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
	
}



function ChangQingATSwordmanFun1Phnom(CQPp7BpsDE, CQ9Qrgbl82Ve)
{
	local CQtz6m94EUeYb5 = CQ9Qrgbl82Ve.readDword();
	if(CQtz6m94EUeYb5 == 0)
	{
		local CQB9ssXaMo5 = CQ9Qrgbl82Ve.readDword();
		local CQvNTXaqcMp5h = sq_GetCustomAttackInfo(CQPp7BpsDE, 142);
		sq_SetCurrentAttackBonusRate(CQvNTXaqcMp5h, CQ9Qrgbl82Ve.readDword());
		sq_SetCurrentAttackInfo(CQPp7BpsDE, CQvNTXaqcMp5h);
		
		setCurrentAnimationFromCutomIndex(CQPp7BpsDE, 276 + CQB9ssXaMo5%4);
		if(CQPp7BpsDE.isMyControlObject())
			sq_SetMyShake(CQPp7BpsDE, 4, 40);
	}
	else if(CQtz6m94EUeYb5 == 1)
	{
		local CQvNTXaqcMp5h = sq_GetCustomAttackInfo(CQPp7BpsDE, 143);
		sq_SetCurrentAttackBonusRate(CQvNTXaqcMp5h, CQ9Qrgbl82Ve.readDword());
		sq_SetCurrentAttackInfo(CQPp7BpsDE, CQvNTXaqcMp5h);
		
		setCurrentAnimationFromCutomIndex(CQPp7BpsDE, 280);
		changQingATSwordmanMyAnimationS(CQPp7BpsDE, CQ9Qrgbl82Ve.readDword()*0.01);
		if(CQPp7BpsDE.isMyControlObject())
		{
			sq_SetMyShake(CQPp7BpsDE, 4, 40);
			sq_flashScreen(CQPp7BpsDE, 35, 50, 35, 180, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, 0);
		}
	}
	else if(CQtz6m94EUeYb5 == 10)
	{
		local CQvNTXaqcMp5h = sq_GetCustomAttackInfo(CQPp7BpsDE, 144);
		sq_SetCurrentAttackBonusRate(CQvNTXaqcMp5h, CQ9Qrgbl82Ve.readDword());
		sq_SetCurrentAttackInfo(CQPp7BpsDE, CQvNTXaqcMp5h);
		
		CQPp7BpsDE.getVar().push_vector(CQ9Qrgbl82Ve.readDword());	
		CQPp7BpsDE.getVar().push_vector(CQ9Qrgbl82Ve.readDword());	
		CQPp7BpsDE.getVar().push_vector(CQ9Qrgbl82Ve.readDword());	
		CQPp7BpsDE.getVar().push_vector(CQ9Qrgbl82Ve.readDword());	
		CQPp7BpsDE.getVar().push_vector(CQ9Qrgbl82Ve.readDword());	
		CQPp7BpsDE.getVar().push_vector(CQ9Qrgbl82Ve.readDword());	
		CQPp7BpsDE.getVar().push_vector(CQ9Qrgbl82Ve.readDword());	
		if(CQPp7BpsDE.isMyControlObject())	
			CQPp7BpsDE.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	
}


function ChangQingATSwordmanFun4Phnom(CQUe2pAoPBx, CQHrmLen5cLek, CQjY28kMnO)
{
	switch(CQHrmLen5cLek)
	{
	case 0:
		local CQERoY1DC7Mh = CQjY28kMnO%2 == 0 ? "character/swordman/effect/animation/atphnom/daimus1_phnom_daimus.ani":"character/swordman/effect/animation/atphnom/daimus2_phnom_daimus.ani";
		local CQ42RiuyTzy5gz = sq_AddDrawOnlyAniFromParent(CQUe2pAoPBx, CQERoY1DC7Mh, 0, 0, 40);
		if(!CQUe2pAoPBx.isMyControlObject()) break;
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_PHNOM);
		sq_BinaryWriteDword(0);
		sq_BinaryWriteDword(CQjY28kMnO - 1);
		sq_BinaryWriteDword(CQUe2pAoPBx.getVar().get_vector(0));
		sq_SendCreatePassiveObjectPacket(CQUe2pAoPBx, 24381, 0, 0, 0, 40, CQUe2pAoPBx.getDirection());
		
		if(CQjY28kMnO >= CQUe2pAoPBx.getVar().get_vector(5))
			CQUe2pAoPBx.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 1:
		CQUe2pAoPBx.resetHitObjectList();
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3Phnom(CQQKDJcdos8)
{
	local CQLIv57V94sN3 = CQQKDJcdos8.getState();
	switch(CQLIv57V94sN3)
	{
	case 10:
		if(CQQKDJcdos8.isMyControlObject())
			CQQKDJcdos8.addSetStatePacket(CQLIv57V94sN3 + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQQKDJcdos8.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQQKDJcdos8);
		break;
	}
}


function ChangQingATSwordmanFun6Phnom(CQlWBxKPwq, CQIvttocHENs, CQ7gVFv7Y2ttNl, CQr3W3VOIn7)
{
	if(!CQlWBxKPwq || CQr3W3VOIn7)	return false;
	if(!CQIvttocHENs.isObjectType(17)) 	return false;
	local CQCL8TIehFakM = CQlWBxKPwq.getState();
	switch(CQCL8TIehFakM)
	{
	case 11:
	case 10:
		if(sq_IsHoldable(CQlWBxKPwq,CQIvttocHENs) && !sq_IsFixture(CQIvttocHENs))
		{
			local CQcOOrqTyM = CNSquirrelAppendage.sq_AppendAppendage(CQIvttocHENs, CQlWBxKPwq, SKILL_PHNOM, false, "character/atswordman/3_demonslayer/phnom/ap_phnom.nut", true);
			if(!CQcOOrqTyM) break;
			sq_HoldAndDelayDie(CQIvttocHENs, CQlWBxKPwq, true, true, true, 0, 0, ENUM_DIRECTION_NEUTRAL, CQcOOrqTyM);
			sq_MoveToAppendageForce(CQIvttocHENs, CQlWBxKPwq, CQlWBxKPwq, 0, 0, 20, 60, true, CQcOOrqTyM);
		}
		break;
	}
	return 0;
}


function ChangQingATSwordmanFun5Phnom(CQAtzSgLZvFN, CQdnLMBaUAYHC5)
{
	local CQyjQjPmSBX = CQAtzSgLZvFN.getState();
	switch(CQyjQjPmSBX)
	{
	case 10:
		CQAtzSgLZvFN.setTimeEvent(1, CQAtzSgLZvFN.getVar().get_vector(3), CQAtzSgLZvFN.getVar().get_vector(2), true);
		break;
	case 12:
		if(CQdnLMBaUAYHC5 == 403 && CQAtzSgLZvFN.isMyControlObject())
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_PHNOM);
			sq_BinaryWriteDword(1);
			sq_BinaryWriteDword(CQAtzSgLZvFN.getVar().get_vector(1));
			sq_BinaryWriteDword(CQAtzSgLZvFN.getVar().get_vector(6));
			sq_SendCreatePassiveObjectPacket(CQAtzSgLZvFN, 24381, 0, 0, 0, 40, CQAtzSgLZvFN.getDirection());
		}
		break;
	}
	return true;
}
