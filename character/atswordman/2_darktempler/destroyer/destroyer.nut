
function checkExecutableSkill_Destroyer(CQKw8BSr1dVN)
{
	if (!CQKw8BSr1dVN) return false;
	local CQ6nJtrsL4u = CQKw8BSr1dVN.sq_IsUseSkill(SKILL_DESTROYER);
	
	if (CQ6nJtrsL4u)
	{
		CQKw8BSr1dVN.sq_IntVectClear();
		CQKw8BSr1dVN.sq_IntVectPush(0);
		CQKw8BSr1dVN.sq_AddSetStatePacket(STATE_DESTROYER, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Destroyer(CQYchV34z7bbdo)
{
	if (!CQYchV34z7bbdo) return false;
	return true;
}

function onSetState_Destroyer(CQpjkam4fO, CQRoGYOJpi, CQipnuQpdFPZ, CQ1QMHhUeflAB9)
{
	if(!CQpjkam4fO) return;
	local CQUxy4N1JyJ = CQpjkam4fO.sq_GetVectorData(CQipnuQpdFPZ, 0);
	CQpjkam4fO.setSkillSubState(CQUxy4N1JyJ);
	local CQGddzPFvVnQM = sq_GetSkillLevel(CQpjkam4fO, SKILL_DESTROYER);

	CQpjkam4fO.sq_StopMove();
	CQpjkam4fO.sq_ZStop();
	switch(CQUxy4N1JyJ)
	{
	case 0:
		CQpjkam4fO.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DESTROYERJUMP);
		CQpjkam4fO.getVar("Destroyer").clear_vector();
		CQpjkam4fO.getVar("Destroyer").push_vector(CQpjkam4fO.getZPos());
		CQpjkam4fO.getVar("Destroyer").push_vector(CQpjkam4fO.sq_GetIntData(SKILL_DESTROYER, 1));	
		break;
	case 1:
		CQpjkam4fO.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DESTROYERSTART);
		break;
	case 2:
		CQpjkam4fO.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DESTROYERLOOP);
		break;
	}
	CQpjkam4fO.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_Destroyer(CQhMAtwuI9NxXL)
{
	if(!CQhMAtwuI9NxXL) return;
	if(!CQhMAtwuI9NxXL.isMyControlObject()) return;
	CQhMAtwuI9NxXL.sq_IntVectClear();
	CQhMAtwuI9NxXL.sq_IntVectPush(CQhMAtwuI9NxXL.getSkillSubState() + 1);
	CQhMAtwuI9NxXL.sq_AddSetStatePacket(STATE_DESTROYER, STATE_PRIORITY_IGNORE_FORCE, true);
}

function onProc_Destroyer(CQpHcD4f3rW)
{
	if(!CQpHcD4f3rW) return;
	local CQ3aP2GByX6hC = CQpHcD4f3rW.getSkillSubState();
	switch(CQ3aP2GByX6hC)
	{
	case 0:
		sq_setCurrentAxisPos(CQpHcD4f3rW, 2, sq_GetUniformVelocity(CQpHcD4f3rW.getVar("Destroyer").get_vector(0), 150, CQpHcD4f3rW.sq_GetStateTimer(), sq_GetCurrentAnimation(CQpHcD4f3rW).getDelaySum(0, 1)));
		if(sq_GetCurrentFrameIndex(CQpHcD4f3rW) >= 2 && CQpHcD4f3rW.isMyControlObject())
		{
			CQpHcD4f3rW.sq_IntVectClear();
			CQpHcD4f3rW.sq_IntVectPush(1);
			CQpHcD4f3rW.sq_AddSetStatePacket(STATE_DESTROYER, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	}
}

function onKeyFrameFlag_Destroyer(CQqexTyAX7, CQKcXexckwgC)
{
	if (!CQqexTyAX7) return false;
	local CQTfeA68DLDFKK = sq_GetSkillLevel(CQqexTyAX7, SKILL_DESTROYER);
	local CQe16NJX8kc = CQqexTyAX7.getSkillSubState();
	local CQXJahUrEq = CQqexTyAX7.getVar("Destroyer").get_vector(1);
	if(CQe16NJX8kc == 0) return true;
	if(CQXJahUrEq <= 0)
	{
		if(CQqexTyAX7.isMyControlObject())
		{
			CQqexTyAX7.sq_IntVectClear();
			CQqexTyAX7.sq_IntVectPush(1);
			CQqexTyAX7.sq_IntVectPush(0);
			CQqexTyAX7.sq_IntVectPush(0);
			CQqexTyAX7.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
			
			if(CQqexTyAX7.sq_GetIntData(SKILL_DESTROYER, 38) != 0)		
			{
				CQqexTyAX7.sq_StartWrite();
				CQqexTyAX7.sq_WriteDword(SKILL_DESTROYER);
				CQqexTyAX7.sq_WriteDword(1);
				CQqexTyAX7.sq_WriteDword(CQqexTyAX7.sq_GetBonusRateWithPassive(SKILL_DESTROYER, STATE_DESTROYER, 1, 9.84));	
				CQqexTyAX7.sq_WriteDword(CQqexTyAX7.sq_GetIntData(SKILL_DESTROYER, 4));									
				CQqexTyAX7.sq_WriteDword(CQqexTyAX7.sq_GetIntData(SKILL_DESTROYER, 14));									
				CQqexTyAX7.sq_SendCreatePassiveObjectPacket(24381, 0, 50, 0, 70);
			}
		}
		return true;
	}
	CQqexTyAX7.getVar("Destroyer").set_vector(1, CQXJahUrEq - 1);
	
	if(CQqexTyAX7.isMyControlObject())
	{
		local CQxskEflMHqv = [
			[400, -30], [250, -30], [100, -30], [350, 30], [200, 30], [100, 30]
		];
		if(CQKcXexckwgC < 6)
		{
			CQqexTyAX7.sq_StartWrite();
			CQqexTyAX7.sq_WriteDword(SKILL_DESTROYER);
			CQqexTyAX7.sq_WriteDword(0);
			CQqexTyAX7.sq_WriteDword(CQqexTyAX7.sq_GetBonusRateWithPassive(SKILL_DESTROYER, STATE_DESTROYER, 1,1.0));	
			CQqexTyAX7.sq_WriteDword(CQqexTyAX7.sq_GetIntData(SKILL_DESTROYER, 4));									
			CQqexTyAX7.sq_WriteDword(CQqexTyAX7.sq_GetIntData(SKILL_DESTROYER, 14));									
			CQqexTyAX7.sq_SendCreatePassiveObjectPacket(24381, 0, CQxskEflMHqv[CQKcXexckwgC][0], CQxskEflMHqv[CQKcXexckwgC][1], -CQqexTyAX7.getZPos());
		}
	}
	return true;
}

function getScrollBasisPos_Destroyer(CQPrJLCZch2hO8)
{
	if (!CQPrJLCZch2hO8) return;
	local CQ9Yk8ssKiu = CQPrJLCZch2hO8.getSkillSubState();

	if (CQPrJLCZch2hO8.isMyControlObject())
	{
		local CQtRJvmqgF9VP = sq_GetDistancePos(CQPrJLCZch2hO8.getXPos(), CQPrJLCZch2hO8.getDirection(), 300);
		local CQB3UiR4Wf = CQPrJLCZch2hO8.getXPos();

		if (CQ9Yk8ssKiu == 0)	
		{
			local CQvL1JSJ4ykE = CQPrJLCZch2hO8.sq_GetStateTimer();
			CQB3UiR4Wf = sq_GetUniformVelocity(CQB3UiR4Wf, CQtRJvmqgF9VP, CQvL1JSJ4ykE, sq_GetCurrentAnimation(CQPrJLCZch2hO8).getDelaySum(0, 2));
		}
		else
			CQB3UiR4Wf = CQtRJvmqgF9VP;

		CQPrJLCZch2hO8.sq_SetCameraScrollPosition(CQB3UiR4Wf, CQPrJLCZch2hO8.getYPos(), 0); 
		return true;
	}

	return false;
}

function onProcCon_Destroyer(CQDZi6WonVHra7)
{
	if(!CQDZi6WonVHra7) return;
	local CQRPRxlhC9b = CQDZi6WonVHra7.getSkillSubState();
	sq_SetKeyxEnable(CQDZi6WonVHra7, E_JUMP_COMMAND, true);
	if(sq_IsEnterCommand(CQDZi6WonVHra7, E_JUMP_COMMAND) && CQRPRxlhC9b > 0)
	{
		CQDZi6WonVHra7.sq_IntVectClear();
		CQDZi6WonVHra7.sq_IntVectPush(1);
		CQDZi6WonVHra7.sq_IntVectPush(0);
		CQDZi6WonVHra7.sq_IntVectPush(0);
		CQDZi6WonVHra7.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	
}



function ChangQingATSwordmanFun2Destroyer(CQiyDy31TrVhe, CQ1nYFFDoX, CQUjS3tb9l58)
{
	local CQH5Yl8fwwpNmZ = CQiyDy31TrVhe.getVar().get_vector(1)*0.01;
	switch(CQ1nYFFDoX)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQiyDy31TrVhe, 225);
		CQiyDy31TrVhe.sq_SetMoveParticle("particle/destroyerexray.ptl", 0.0, 0.0);
		break;
	case 11:
		setCurrentAnimationFromCutomIndex(CQiyDy31TrVhe, 226);
		break;
	case 12:
		setCurrentAnimationFromCutomIndex(CQiyDy31TrVhe, 224);
		break;
	case 13:
		setCurrentAnimationFromCutomIndex(CQiyDy31TrVhe, 223);
		sq_SetMyShake(CQiyDy31TrVhe, 5, 300);
		break;
	}
	changQingATSwordmanMyAnimationS(CQiyDy31TrVhe, CQH5Yl8fwwpNmZ);
}


function ChangQingATSwordmanFun7Destroyer(CQjXVrLBHKR)
{
	local CQEArSptYkAIq = CQjXVrLBHKR.getState();
	switch(CQEArSptYkAIq)
	{
	case 10:
	case 11:
	case 12:
		if(CQjXVrLBHKR.isMyControlObject() && CQjXVrLBHKR.getZPos() == 0)
			CQjXVrLBHKR.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}


function ChangQingATSwordmanFun3Destroyer(CQ4u71bcIp)
{
	local CQQUIj983HLU = CQ4u71bcIp.getState();
	if(!CQ4u71bcIp.isMyControlObject()) return;
	switch(CQQUIj983HLU)
	{
	case 10:
	case 11:
	case 12:
		CQ4u71bcIp.addSetStatePacket(CQQUIj983HLU + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		sq_SendDestroyPacketPassiveObject(CQ4u71bcIp);
		break;
	}
}


function ChangQingATSwordmanFun6Destroyer(CQLklwXOtgmTbL, CQl6IPweZiM, CQrVTBj7UF, CQCDKgMLSf8J)
{
	if(!CQLklwXOtgmTbL || !CQl6IPweZiM || CQCDKgMLSf8J) return 0;
	if(!CQLklwXOtgmTbL.isMyControlObject()) return 0;
	
	local CQcoqmAa7tsIk9 = CQLklwXOtgmTbL.getParent();
	CQcoqmAa7tsIk9 = sq_GetCNRDObjectToSQRCharacter(CQcoqmAa7tsIk9);
	
	local  CQAq3seTpVj = CQcoqmAa7tsIk9.sq_GetSkillLoad(SKILL_EVOLVE);
	if(!CQAq3seTpVj) return;
	
	local CQdlpCk4N9FUT = sq_GetSkillLevel(CQcoqmAa7tsIk9, SKILL_EVOLVE);
	local CQy8gdHHxr = sq_GetLevelData(CQcoqmAa7tsIk9, SKILL_EVOLVE, 0, CQdlpCk4N9FUT);
	local CQN9FnumJZC8 = sq_GetLevelData(CQcoqmAa7tsIk9, SKILL_EVOLVE, 2, CQdlpCk4N9FUT);
	local CQbNgEchRlwfg8 = sq_getRandom(0, 99);
	if(CQbNgEchRlwfg8 > CQN9FnumJZC8) return;
	
	local CQFGFL7MOw3 = CQLklwXOtgmTbL.getVar().get_vector(0);
	local CQgEb8Ki3KiL3 = CQAq3seTpVj.getRemainLoadNumber();
	if(CQgEb8Ki3KiL3 + CQFGFL7MOw3 <= CQy8gdHHxr)
	{
		CQAq3seTpVj.increaseLoadCount(CQFGFL7MOw3);
		sq_BinaryStartWrite();
		sq_SendChangeSkillEffectPacket(CQcoqmAa7tsIk9, SKILL_EVOLVE);
	}
	
    return 0;
}

