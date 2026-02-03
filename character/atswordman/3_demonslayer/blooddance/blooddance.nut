
function checkExecutableSkill_BloodDance(CQ9XQTeMvj)
{
	if (!CQ9XQTeMvj) return false;
	local CQtA4rTDOp9g = CQ9XQTeMvj.sq_IsUseSkill(SKILL_BLOODDANCE);
	
	if (CQtA4rTDOp9g)
	{
		CQ9XQTeMvj.sq_IntVectClear();
		CQ9XQTeMvj.sq_IntVectPush(0);
		CQ9XQTeMvj.sq_AddSetStatePacket(STATE_BLOODDANCE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BloodDance(CQBupA2b41O4tK)
{
	if (!CQBupA2b41O4tK) return false;
	return true;
}

function onSetState_BloodDance(CQvU3MDfubT, CQDmphYVCuHDb, CQRThQ7tqN, CQi7GOKcFYVw)
{
	if(!CQvU3MDfubT) return;
	local CQ1BbVo79PrYxJ = CQvU3MDfubT.sq_GetVectorData(CQRThQ7tqN, 0);
	CQvU3MDfubT.setSkillSubState(CQ1BbVo79PrYxJ);
	local CQnFNRvOEC5 = sq_GetSkillLevel(CQvU3MDfubT, SKILL_BLOODDANCE);

	CQvU3MDfubT.sq_StopMove();
	switch(CQ1BbVo79PrYxJ)
	{
	case 0:
		CQvU3MDfubT.getVar("extraRate").setFloat(0, CQvU3MDfubT.sq_GetIntData(SKILL_BLOODDANCE, 4)*0.01- 1.0);
		CQvU3MDfubT.sq_PlaySound("SW_BLOODDANCE_01");
		CQvU3MDfubT.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLOODDANCESTART);
		CQvU3MDfubT.getVar("BloodDance").clear_vector();
		CQvU3MDfubT.getVar("BloodDance").push_vector(0);										
		CQvU3MDfubT.getVar("BloodDance").push_vector(CQvU3MDfubT.sq_GetIntData(SKILL_BLOODDANCE, 1));	
		break;
	case 1:
		CQvU3MDfubT.playSound("BLOODDANCE_LOOP", 2022, 0,0,0);
		CQvU3MDfubT.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLOODDANCELOOP);
		break;
	case 2:
		CQvU3MDfubT.stopSound(2022);
		CQvU3MDfubT.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLOODDANCEFINISH);
		break;
	}
	CQvU3MDfubT.sq_SetCurrentAttackInfo(CQ1BbVo79PrYxJ == 1 ? ATSWORDMAN_ATK_BLOODDANCE1:ATSWORDMAN_ATK_BLOODDANCE2);
	CQvU3MDfubT.sq_SetCurrentAttackBonusRate(CQvU3MDfubT.sq_GetBonusRateWithPassive(SKILL_BLOODDANCE, STATE_BLOODDANCE, CQ1BbVo79PrYxJ == 1 ? 0:5,1.0));
		
	changQingSetAnimationATSwordman(CQvU3MDfubT, "extraRate");
}

function onEndState_BloodDance(CQGpym8eMxp4, CQhQdaITcIRCkn)
{
	if(!CQGpym8eMxp4) return;
	if(CQhQdaITcIRCkn != STATE_BLOODDANCE)
		CQGpym8eMxp4.stopSound(2022);
}

function onEndCurrentAni_BloodDance(CQpzyXQLK5S)
{
	if(!CQpzyXQLK5S) return;
	if(!CQpzyXQLK5S.isMyControlObject()) return;
	local CQ3999hagTxGT = CQpzyXQLK5S.getSkillSubState();
	switch(CQ3999hagTxGT)
	{
	case 2:
		CQpzyXQLK5S.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQpzyXQLK5S.sq_IntVectClear();
		CQpzyXQLK5S.sq_IntVectPush(CQ3999hagTxGT + 1);
		CQpzyXQLK5S.sq_AddSetStatePacket(STATE_BLOODDANCE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_BloodDance(CQqNPbNqta, CQKGxpP353mW, CQTEXKwHUU1bgb)
{
	if(!CQqNPbNqta) return;
	if(CQKGxpP353mW != CQqNPbNqta.getCurrentSkillIndex()) return;
	CQqNPbNqta.getVar("extraRate").setFloat(0, CQqNPbNqta.getVar("extraRate").getFloat(0) + 0.2);
	changQingSetAnimationATSwordman(CQqNPbNqta, "extraRate");
	CQqNPbNqta.getVar("BloodDance").set_vector(1, CQqNPbNqta.sq_GetIntData(SKILL_BLOODDANCE, 2));
}

function getScrollBasisPos_BloodDance(CQeww74mVoy)
{
	if (!CQeww74mVoy) return;
	local CQXx5YGgl1 = CQeww74mVoy.getSkillSubState();

	if (CQeww74mVoy.isMyControlObject())
	{
		local CQxdauyMpbsB = sq_GetDistancePos(CQeww74mVoy.getXPos(), CQeww74mVoy.getDirection(), 350);
		local CQPM5Hxi9SjG5E = CQeww74mVoy.getXPos();

		if (CQXx5YGgl1 == 0)	
		{
			local CQ9Ha56vwNG = CQeww74mVoy.sq_GetStateTimer();
			CQPM5Hxi9SjG5E = sq_GetUniformVelocity(CQPM5Hxi9SjG5E, CQxdauyMpbsB, CQ9Ha56vwNG, sq_GetCurrentAnimation(CQeww74mVoy).getDelaySum(0, 2));
		}
		else if (CQXx5YGgl1 == 2)	
		{
			local CQ9Ha56vwNG = CQeww74mVoy.sq_GetStateTimer() - sq_GetCurrentAnimation(CQeww74mVoy).getDelaySum(0, 9);
			CQPM5Hxi9SjG5E = sq_GetUniformVelocity(CQxdauyMpbsB, CQPM5Hxi9SjG5E, CQ9Ha56vwNG, sq_GetCurrentAnimation(CQeww74mVoy).getDelaySum(10, 11));
		}
		else
		{
			CQPM5Hxi9SjG5E = CQxdauyMpbsB;
		}

		CQeww74mVoy.sq_SetCameraScrollPosition(CQPM5Hxi9SjG5E, CQeww74mVoy.getYPos(), 0); 
		return true;
	}

	return false;
}

function onKeyFrameFlag_BloodDance(CQBIHtUSYP, CQvWUDfWICwk)
{
	if (!CQBIHtUSYP) return false;
	local CQDv12Cxhx47Jp = sq_GetSkillLevel(CQBIHtUSYP, SKILL_BLOODDANCE);
	local CQRgiTsCyIo = CQBIHtUSYP.getSkillSubState();
	switch(CQRgiTsCyIo)
	{
	case 1:
		if(sq_GetSkillLevel(CQBIHtUSYP, SKILL_DEVILSWORDTECH) > 0 && CQBIHtUSYP.isMyControlObject() && CQvWUDfWICwk == 1)
		{
			CQBIHtUSYP.sq_StartWrite();
			CQBIHtUSYP.sq_WriteDword(SKILL_BLOODDANCE);
			CQBIHtUSYP.sq_WriteDword(CQRgiTsCyIo);
			CQBIHtUSYP.sq_WriteDword(CQBIHtUSYP.sq_GetBonusRateWithPassive(SKILL_BLOODDANCE, STATE_BLOODDANCE, 0, CQBIHtUSYP.sq_GetLevelData(SKILL_DEVILSWORDTECH, 4, sq_GetSkillLevel(CQBIHtUSYP, SKILL_DEVILSWORDTECH))*0.01));	
			CQBIHtUSYP.sq_WriteFloat(CQBIHtUSYP.getVar("aniSpeedRate").getFloat(0));
			CQBIHtUSYP.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		}
		
		if(sq_GetCurrentFrameIndex(CQBIHtUSYP)%2 != 1) break;
		CQBIHtUSYP.resetHitObjectList();
		local CQi3MemOX5fHK = CQBIHtUSYP.getVar("BloodDance").get_vector(0);
		local CQ1LuARwmT = CQBIHtUSYP.getVar("BloodDance").get_vector(1);
		CQBIHtUSYP.getVar("BloodDance").set_vector(0, CQi3MemOX5fHK + 1);
		
		if(CQi3MemOX5fHK > CQ1LuARwmT)
		{
			CQBIHtUSYP.sq_IntVectClear();
			CQBIHtUSYP.sq_IntVectPush(2);
			CQBIHtUSYP.sq_AddSetStatePacket(STATE_BLOODDANCE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 2:
		if(sq_GetSkillLevel(CQBIHtUSYP, SKILL_DEVILSWORDTECH) > 0 && CQBIHtUSYP.isMyControlObject() && CQvWUDfWICwk == 400)
		{
			CQBIHtUSYP.sq_StartWrite();
			CQBIHtUSYP.sq_WriteDword(SKILL_BLOODDANCE);
			CQBIHtUSYP.sq_WriteDword(CQRgiTsCyIo);
			CQBIHtUSYP.sq_WriteDword(CQBIHtUSYP.sq_GetBonusRateWithPassive(SKILL_BLOODDANCE, STATE_BLOODDANCE, 0, CQBIHtUSYP.sq_GetLevelData(SKILL_DEVILSWORDTECH, 4, sq_GetSkillLevel(CQBIHtUSYP, SKILL_DEVILSWORDTECH))*0.01));	
			CQBIHtUSYP.sq_WriteFloat(CQBIHtUSYP.getVar("aniSpeedRate").getFloat(0));
			CQBIHtUSYP.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		}
		
		if(CQvWUDfWICwk != 1) break;
		{
			sq_SetMyShake(CQBIHtUSYP, 3, 200);
			if(CQBIHtUSYP.isMyControlObject())
				CQBIHtUSYP.sq_PlaySound("BLOODDANCE_02");
		}
		break;
	}
	return true;
}

function onProcCon_BloodDance(CQUOfMV6DalO)
{
	if(!CQUOfMV6DalO) return;
	local CQHtShrL83KuFU = CQUOfMV6DalO.getSkillSubState();
	if(CQHtShrL83KuFU != 1) return;
	
	sq_SetKeyxEnable(CQUOfMV6DalO, E_JUMP_COMMAND, true);
	if(sq_IsEnterCommand(CQUOfMV6DalO, E_JUMP_COMMAND))
	{
		CQUOfMV6DalO.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		return;
	}
	
	CQUOfMV6DalO.setSkillCommandEnable(SKILL_BLOODDANCE, true);		
	local CQjbYQlEEUU = CQUOfMV6DalO.sq_IsEnterSkill(SKILL_BLOODDANCE);
	sq_SetKeyxEnable(CQUOfMV6DalO, E_ATTACK_COMMAND, true);
	if((CQjbYQlEEUU != -1 || sq_IsEnterCommand(CQUOfMV6DalO, E_ATTACK_COMMAND)) && IsIntervalATSwordman(CQUOfMV6DalO, 20, "BloodDanceInte"))
	{
		sq_BinaryStartWrite();
		sq_SendChangeSkillEffectPacket(CQUOfMV6DalO, SKILL_BLOODDANCE);
	}
}


function ChangQingATSwordmanFun1BloodDance(CQEhCI3kNoNlG, CQ44rVF3x1)
{
	local CQQZ7RtpJb71 = CQ44rVF3x1.readDword();
	local CQLPrUzURSaKAb = sq_GetCustomAttackInfo(CQEhCI3kNoNlG, CQQZ7RtpJb71 == 1 ? 136:137);
	sq_SetCurrentAttackBonusRate(CQLPrUzURSaKAb, CQ44rVF3x1.readDword());
	sq_SetCurrentAttackInfo(CQEhCI3kNoNlG, CQLPrUzURSaKAb);
	setCurrentAnimationFromCutomIndex(CQEhCI3kNoNlG, CQQZ7RtpJb71 == 1 ? 265:266);
}


function ChangQingATSwordmanFun3BloodDance(CQlu6JLgOBh)
{
	if(CQlu6JLgOBh.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQlu6JLgOBh);
}
