
ATSWORDMANDEADLYCAPECASTSTUTIC <- 0
function checkExecutableSkill_DeadlyCape(CQ4hY4XGsRi)
{
	if (!CQ4hY4XGsRi) return false;
	local CQl4AlaU2nfrc = CQ4hY4XGsRi.sq_IsUseSkill(SKILL_DEADLYCAPE);
	
	if (CQl4AlaU2nfrc)
	{
		CQ4hY4XGsRi.sq_IntVectClear();
		CQ4hY4XGsRi.sq_IntVectPush(0);
		CQ4hY4XGsRi.sq_AddSetStatePacket(STATE_DEADLYCAPE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DeadlyCape(CQIZcWURtDPv)
{
	if (!CQIZcWURtDPv) return false;
	return true;
}

function onSetState_DeadlyCape(CQ7PCDMNZdlhfF, CQryr1AujWJ, CQCn6keYSAUVR, CQcksek978)
{
	if(!CQ7PCDMNZdlhfF) return;
	local CQP6TP1AqeW = CQ7PCDMNZdlhfF.sq_GetVectorData(CQCn6keYSAUVR, 0);
	CQ7PCDMNZdlhfF.setSkillSubState(CQP6TP1AqeW);
	local CQ9CKdSWNI6r8 = sq_GetSkillLevel(CQ7PCDMNZdlhfF, SKILL_DEADLYCAPE);

	CQ7PCDMNZdlhfF.sq_StopMove();
	if(CQP6TP1AqeW == 0)
	{
		CQ7PCDMNZdlhfF.sq_PlaySound("SW_DEDLY_CAPE");
		CQ7PCDMNZdlhfF.getVar("DeadlyCape").clear_vector();
		CQ7PCDMNZdlhfF.getVar("DeadlyCape").push_vector(CQ7PCDMNZdlhfF.sq_GetIntData(SKILL_DEADLYCAPE, 0));
		CQ7PCDMNZdlhfF.getVar("DeadlyCape").push_vector(CQ7PCDMNZdlhfF.sq_GetIntData(SKILL_DEADLYCAPE, 6));	
		CQ7PCDMNZdlhfF.getVar("DeadlyCapeDamager").clear_obj_vector();
	}
	
	CQ7PCDMNZdlhfF.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DEADLYCAPECAST + CQP6TP1AqeW);
	CQ7PCDMNZdlhfF.sq_SetCurrentAttackInfo(CQP6TP1AqeW == 0 ? ATSWORDMAN_ATK_DEADLYCAPEGRAB:ATSWORDMAN_ATK_DEADLYCAPECROSSATTACK);
	CQ7PCDMNZdlhfF.sq_SetCurrentAttackBonusRate(CQ7PCDMNZdlhfF.sq_GetBonusRateWithPassive(SKILL_DEADLYCAPE, STATE_DEADLYCAPE, 0,1.0));
	
	if(CQ7PCDMNZdlhfF.isMyControlObject() && CQP6TP1AqeW == 7)
	{
		local CQtSTnYzx6 = getObjectATSwordmanChangQing(CQ7PCDMNZdlhfF, 24381, "skill", SKILL_DEADLYCAPE, 11);
		if(CQtSTnYzx6)
			CQtSTnYzx6.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, "");
	}
	local CQBiJp7XaQhj = CQP6TP1AqeW < 6 ? CQ7PCDMNZdlhfF.getVar("DeadlyCape").get_vector(1)*0.01:0.0;
	CQ7PCDMNZdlhfF.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0 + CQBiJp7XaQhj, 1.0 + CQBiJp7XaQhj);
}

function onEndCurrentAni_DeadlyCape(CQvmmLKIRJD64r)
{
	if(!CQvmmLKIRJD64r) return;
	if(!CQvmmLKIRJD64r.isMyControlObject()) return;
	local CQDT27olr3c = CQvmmLKIRJD64r.getSkillSubState();
	local CQR7oYv53mZGZ = CQvmmLKIRJD64r.getVar("DeadlyCape").get_vector(0);
	switch(CQDT27olr3c)
	{
	case 0:
		if(CQvmmLKIRJD64r.getVar("DeadlyCapeDamager").get_obj_vector_size() == 0)
			CQvmmLKIRJD64r.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		else
		{
			CQvmmLKIRJD64r.sq_IntVectClear();
			CQvmmLKIRJD64r.sq_IntVectPush(1);
			CQvmmLKIRJD64r.sq_AddSetStatePacket(STATE_DEADLYCAPE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 7:
		CQvmmLKIRJD64r.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 5:
		CQvmmLKIRJD64r.sq_IntVectClear();
		CQvmmLKIRJD64r.sq_IntVectPush(CQR7oYv53mZGZ == 0 ? 6:2);
		CQvmmLKIRJD64r.sq_AddSetStatePacket(STATE_DEADLYCAPE, STATE_PRIORITY_IGNORE_FORCE, true);
		CQvmmLKIRJD64r.getVar("DeadlyCape").set_vector(0, CQR7oYv53mZGZ - 1);
		break;
	default:
		if(CQDT27olr3c > 0 && CQDT27olr3c < 6)
		{
			CQvmmLKIRJD64r.getVar("DeadlyCape").set_vector(0, CQR7oYv53mZGZ - 1);
			if(CQvmmLKIRJD64r.getVar("DeadlyCape").get_vector(0) <= 0)
			{
				CQvmmLKIRJD64r.sq_IntVectClear();
				CQvmmLKIRJD64r.sq_IntVectPush(6);
				CQvmmLKIRJD64r.sq_AddSetStatePacket(STATE_DEADLYCAPE, STATE_PRIORITY_IGNORE_FORCE, true);
				break;
			}
		}
		CQvmmLKIRJD64r.sq_IntVectClear();
		CQvmmLKIRJD64r.sq_IntVectPush(CQDT27olr3c + 1);
		CQvmmLKIRJD64r.sq_AddSetStatePacket(STATE_DEADLYCAPE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_DeadlyCape(CQiVgi8KbG, CQ1DDHIqPR2r, CQUov5qjkbuyJz)
{
	if(!CQiVgi8KbG) return;
	if(CQ1DDHIqPR2r != CQiVgi8KbG.getCurrentSkillIndex()) return;
	CQiVgi8KbG.getVar("DeadlyCape").set_vector(1, CQiVgi8KbG.getVar("DeadlyCape").get_vector(1) + 20);
}

function onKeyFrameFlag_DeadlyCape(CQHqDxg2iDx, CQjQvtBpVdZTK)
{
	if (!CQHqDxg2iDx) return false;
	local CQEzBFPnQW = sq_GetSkillLevel(CQHqDxg2iDx, SKILL_DEADLYCAPE);
	local CQ4dW2wRGP1M = CQHqDxg2iDx.getSkillSubState();
	switch(CQjQvtBpVdZTK)
	{
	case 405:	
		if(CQHqDxg2iDx.isMyControlObject())
		{
			CQHqDxg2iDx.sq_StartWrite();
			CQHqDxg2iDx.sq_WriteDword(SKILL_DEADLYCAPE);
			CQHqDxg2iDx.sq_WriteDword(CQHqDxg2iDx.sq_GetBonusRateWithPassive(SKILL_DEADLYCAPE, STATE_DEADLYCAPE, 1,1.0));
			CQHqDxg2iDx.sq_WriteDword(CQHqDxg2iDx.sq_GetIntData(SKILL_DEADLYCAPE, 1));							
			CQHqDxg2iDx.sq_WriteDword(CQHqDxg2iDx.getVar("DeadlyCapeDamager").get_obj_vector_size());
			CQHqDxg2iDx.sq_WriteDword(CQHqDxg2iDx.sq_GetIntData(SKILL_DEADLYCAPE, 2));							
			CQHqDxg2iDx.sq_WriteDword(CQHqDxg2iDx.sq_GetBonusRateWithPassive(SKILL_DEADLYCAPE, STATE_DEADLYCAPE, 0, 2.31));	
			CQHqDxg2iDx.sq_SendCreatePassiveObjectPacket(24381, 0, 137, 0, 68);
		}
		break;
	case 1:
		if(CQ4dW2wRGP1M > 0 && CQ4dW2wRGP1M < 5)	
		{
			sq_AddDrawOnlyAniFromParent(CQHqDxg2iDx, "character/swordman/effect/animation/atdeadlycape/att/loop/att_back_black1.ani", 137, 0, 68);
			sq_AddDrawOnlyAniFromParent(CQHqDxg2iDx, "character/swordman/effect/animation/atdeadlycape/att/loop/att" + CQ4dW2wRGP1M.tostring() + "_glow.ani", 137, 0, 68);
			
			 if(CQHqDxg2iDx.isMyControlObject())
				sq_SetMyShake(CQHqDxg2iDx, 3, 50);
		}
		break;
	case 402:	
		sq_AddDrawOnlyAniFromParent(CQHqDxg2iDx, "character/swordman/effect/animation/atdeadlycape/att/loop/att_back_black1.ani", 137, 0, 68);
		sq_AddDrawOnlyAniFromParent(CQHqDxg2iDx, "character/swordman/effect/animation/atdeadlycape/att/loop/att5_glow.ani", 137, 0, 68);
		if(CQHqDxg2iDx.isMyControlObject())
			sq_SetMyShake(CQHqDxg2iDx, 3, 50);
		break;
	case 0:
		if(CQHqDxg2iDx.sq_GetIntData(SKILL_DEADLYCAPE, 2) != ATSWORDMANDEADLYCAPECASTSTUTIC) break;
		for(local CQlM8T4Fc8y = 0; CQlM8T4Fc8y < CQHqDxg2iDx.getVar("DeadlyCapeDamager").get_obj_vector_size(); CQlM8T4Fc8y++)
		{
			local CQIHOrGyse8IO = CQHqDxg2iDx.getVar("DeadlyCapeDamager").get_obj_vector(CQlM8T4Fc8y);
			CQIHOrGyse8IO = sq_GetCNRDObjectToCollisionObject(CQIHOrGyse8IO);
			if(!CQIHOrGyse8IO) continue;
			CNSquirrelAppendage.sq_RemoveAppendage(CQIHOrGyse8IO, "character/atswordman/2_darktempler/deadlycape/ap_deadlycape.nut");
		}
		break;
	}
	return true;
}

function getScrollBasisPos_DeadlyCape(CQ7azAyY2L)
{
	if (!CQ7azAyY2L) return;
	local CQreIMxBW5kU = CQ7azAyY2L.getSkillSubState();

	if (CQ7azAyY2L.isMyControlObject())
	{
		local CQCclj5PLQGTEt = sq_GetDistancePos(CQ7azAyY2L.getXPos(), CQ7azAyY2L.getDirection(), 200);
		local CQcfLQHchJv = CQ7azAyY2L.getXPos();

		if (CQreIMxBW5kU == 0)
		{
			local CQA1QOn8AhVMa = CQ7azAyY2L.sq_GetStateTimer();
			CQcfLQHchJv = sq_GetUniformVelocity(CQcfLQHchJv, CQCclj5PLQGTEt, CQA1QOn8AhVMa, sq_GetCurrentAnimation(CQ7azAyY2L).getDelaySum(0, 2));
		}
		else if (CQreIMxBW5kU == 7)
		{
			local CQA1QOn8AhVMa = CQ7azAyY2L.sq_GetStateTimer() - sq_GetCurrentAnimation(CQ7azAyY2L).getDelaySum(0, 2);
			CQcfLQHchJv = sq_GetUniformVelocity(CQCclj5PLQGTEt, CQcfLQHchJv, CQA1QOn8AhVMa, sq_GetCurrentAnimation(CQ7azAyY2L).getDelaySum(3, 4));
		}
		else
		{
			CQcfLQHchJv = CQCclj5PLQGTEt;
		}

		CQ7azAyY2L.sq_SetCameraScrollPosition(CQcfLQHchJv, CQ7azAyY2L.getYPos(), 0); 
		return true;
	}

	return false;
}

function onAttack_DeadlyCape(CQyspRCemG4O, CQNrhmslBRoyiW, CQbYGam5zbf, CQFRhXRaHSAQm)
{
	if(!CQyspRCemG4O || CQFRhXRaHSAQm)	return false;
	if(!CQNrhmslBRoyiW.isObjectType(17)) 	return false;
	local CQg2GdSqfd = CQyspRCemG4O.getSkillSubState();
	
	if(CQg2GdSqfd < 6)
	{
		if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQNrhmslBRoyiW, "character/atswordman/2_darktempler/deadlycape/ap_deadlycape.nut"))
		{
			local CQoLbbrjrWKf = CNSquirrelAppendage.sq_AppendAppendage(CQNrhmslBRoyiW, CQyspRCemG4O, SKILL_DEADLYCAPE, false, "character/atswordman/2_darktempler/deadlycape/ap_deadlycape.nut", true);
			if(CQoLbbrjrWKf)
			{
				sq_HoldAndDelayDie(CQNrhmslBRoyiW, CQyspRCemG4O, true, true, true, 150, 150, ENUM_DIRECTION_NEUTRAL, CQoLbbrjrWKf);
				sq_MoveToAppendageForce(CQNrhmslBRoyiW, CQyspRCemG4O, CQyspRCemG4O, 137, -1, 40, 50, true, CQoLbbrjrWKf);
				CQyspRCemG4O.getVar("DeadlyCapeDamager").push_obj_vector(CQNrhmslBRoyiW);
			}
		}
	}

	return true;
}

function onProcCon_DeadlyCape(CQ2ONpTH2PU3vx)
{
	if(!CQ2ONpTH2PU3vx) return;
	local CQmPyL2ov8M = CQ2ONpTH2PU3vx.getSkillSubState();
	if(CQmPyL2ov8M > 0 && CQmPyL2ov8M < 6)
	{
		sq_SetKeyxEnable(CQ2ONpTH2PU3vx, E_JUMP_COMMAND, true);
		if(sq_IsEnterCommand(CQ2ONpTH2PU3vx, E_JUMP_COMMAND))
		{
			CQ2ONpTH2PU3vx.sq_IntVectClear();
			CQ2ONpTH2PU3vx.sq_IntVectPush(6);
			CQ2ONpTH2PU3vx.sq_AddSetStatePacket(STATE_DEADLYCAPE, STATE_PRIORITY_IGNORE_FORCE, true);
			return;
		}
		
		CQ2ONpTH2PU3vx.setSkillCommandEnable(SKILL_DEADLYCAPE, true);		
		local CQJyd7DnOetAb = CQ2ONpTH2PU3vx.sq_IsEnterSkill(SKILL_DEADLYCAPE);
		sq_SetKeyxEnable(CQ2ONpTH2PU3vx, E_ATTACK_COMMAND, true);
		if((CQJyd7DnOetAb != -1 || sq_IsEnterCommand(CQ2ONpTH2PU3vx, E_ATTACK_COMMAND)) && IsIntervalATSwordman(CQ2ONpTH2PU3vx, 50, "DeadlyCapeInter"))
		{
			sq_BinaryStartWrite();
			sq_SendChangeSkillEffectPacket(CQ2ONpTH2PU3vx, SKILL_DEADLYCAPE);
		}
	}
}

function startSkillCoolTime_DeadlyCape(CQknAYWMjL, CQajxi8Du5aQ, CQZ5PHLyCQjxxz, CQzXx5pfqJFRk)
{
	if(!CQknAYWMjL || CQknAYWMjL.getState() != STATE_DEADLYCAPE) return CQzXx5pfqJFRk;
	local CQOAXzbVFh = CQzXx5pfqJFRk;
	if(CQajxi8Du5aQ == SKILL_BUCKSHOT)
	{
		local CQ8uwt9txUXZ = CQknAYWMjL.sq_GetLevelData(SKILL_DEADLYCAPE, 2, sq_GetSkillLevel(CQknAYWMjL, SKILL_DEADLYCAPE))*0.01;
		CQOAXzbVFh -= (CQOAXzbVFh*CQ8uwt9txUXZ).tointeger();
	}
	return CQOAXzbVFh;
}



function ChangQingATSwordmanFun2DeadlyCape(CQWU5FZcaGQARy, CQVka2Q71R3, CQY6kThOWyiQg)
{
	switch(CQVka2Q71R3)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQWU5FZcaGQARy, 217);
		break;
	case 11:
		setCurrentAnimationFromCutomIndex(CQWU5FZcaGQARy, 216);
		break;
	case 12:
		setCurrentAnimationFromCutomIndex(CQWU5FZcaGQARy, 218);
		break;
	case 13:	
		setCurrentAnimationFromCutomIndex(CQWU5FZcaGQARy, 219);
		if(!CQWU5FZcaGQARy.isMyControlObject()) break;
		sq_SetMyShake(CQWU5FZcaGQARy, 3, 400);
		sq_flashScreen(CQWU5FZcaGQARy, 160, 0, 0, 150, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_flashScreen(CQWU5FZcaGQARy,0, 80, 500, 200, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 14:
		CQWU5FZcaGQARy.setTimeEvent(0, 1550, 1, false);	
		if(CQWU5FZcaGQARy.getVar().get_vector(1) == ATSWORDMANDEADLYCAPECASTSTUTIC) break;	
		CQWU5FZcaGQARy.setTimeEvent(1, 1500, 1, false);	
		sq_SetCurrentAttackBonusRate(sq_GetCurrentAttackInfo(CQWU5FZcaGQARy), CQWU5FZcaGQARy.getVar().get_vector(2)*4);
		break;
	case 20:
		setCurrentAnimationFromCutomIndex(CQWU5FZcaGQARy, 220);
		break;
	}
	local CQSCJrNeKS = CQWU5FZcaGQARy.getVar().get_vector(0) / 100.0;
	changQingATSwordmanMyAnimationS(CQWU5FZcaGQARy, CQSCJrNeKS);
}


function ChangQingATSwordmanFun4DeadlyCape(CQfDjAATgdOv, CQuoHMeLPWlh9t, CQNqUhka5X)
{
	if(!CQfDjAATgdOv) return false;
	if(CQuoHMeLPWlh9t == 0)
	{
		if(CQfDjAATgdOv.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQfDjAATgdOv);
	}
	else if(CQuoHMeLPWlh9t == 1)
	{
		for(local CQbl1QHmi7nV = 0; CQbl1QHmi7nV < CQfDjAATgdOv.getVar("damager").get_obj_vector_size(); CQbl1QHmi7nV++)
		{
			local CQF8iOu3VeBF57 = CQfDjAATgdOv.getVar("damager").get_obj_vector(CQbl1QHmi7nV);
			CQF8iOu3VeBF57 = sq_GetCNRDObjectToCollisionObject(CQF8iOu3VeBF57);
			if(!CQF8iOu3VeBF57) continue;
			CNSquirrelAppendage.sq_RemoveAppendage(CQF8iOu3VeBF57, "character/atswordman/2_darktempler/deadlycape/ap_deadlycape.nut");
			if(CQF8iOu3VeBF57.isInDamagableState(CQfDjAATgdOv))
			{
				local CQgBfVcHlLr = CQF8iOu3VeBF57.getCurrentAnimation() ? sq_GetObjectHeight(CQF8iOu3VeBF57)/2:20;
				sq_SendHitObjectPacket(CQfDjAATgdOv, CQF8iOu3VeBF57, 0, 0, CQgBfVcHlLr);
				sq_AddDrawOnlyAniFromParent(CQfDjAATgdOv, "character/swordman/effect/animation/atdeadlycape/att/loop/att5_ta_dodge.ani", 0, 0, CQgBfVcHlLr);
			}
		}
	}
	
	return false;	
}


function ChangQingATSwordmanFun3DeadlyCape(CQoNSR6oG56rX)
{
	local CQ2GYmJgdq = CQoNSR6oG56rX.getState();
	switch(CQ2GYmJgdq)
	{
	case 20:
		if(CQoNSR6oG56rX.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQoNSR6oG56rX);
		break;
	default:
		if(CQoNSR6oG56rX.isMyControlObject())
			CQoNSR6oG56rX.addSetStatePacket(CQ2GYmJgdq + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}


function ChangQingATSwordmanFun6DeadlyCape(CQdf4ZPROS, CQIVRQauZPxta, CQkxCdVvYUc, CQadrbIdIFZFK)
{
	if(!CQdf4ZPROS)	return false;
	if(!CQIVRQauZPxta.isObjectType(17)) 	return false;
	local CQZM7pqShR = CQdf4ZPROS.getState();
	if(CQZM7pqShR == 13)
	{
		local CQzHIKgWyy1rIY = CNSquirrelAppendage.sq_AppendAppendage(CQIVRQauZPxta, CQdf4ZPROS, SKILL_DEADLYCAPE, false, "character/atswordman/2_darktempler/deadlycape/ap_deadlycape.nut", true);
		if(CQzHIKgWyy1rIY)
		{
			sq_HoldAndDelayDie(CQIVRQauZPxta, CQdf4ZPROS, true, true, true, 150, 150, ENUM_DIRECTION_NEUTRAL, CQzHIKgWyy1rIY);
			CQdf4ZPROS.getVar("damager").push_obj_vector(CQIVRQauZPxta);
		}
	}
	return 0;
}


function ChangQingATSwordmanFun7DeadlyCape(CQOsT7Bx6Sy)
{
	local CQ8rKYWCm99UO = CQOsT7Bx6Sy.getState();
	switch(CQ8rKYWCm99UO)
	{
	case 10:
	case 11:
	case 12:
		local CQWYTulODW = CQOsT7Bx6Sy.getTopCharacter();
		if(CQWYTulODW.getState() != STATE_DEADLYCAPE && CQOsT7Bx6Sy.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQOsT7Bx6Sy);
		break;
	}
}
