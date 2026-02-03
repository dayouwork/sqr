
function checkExecutableSkill_HookAndThrow(CQcW5RY)
{
	if (!CQcW5RY) return false;
	local CQAtwmCSK = CQcW5RY.sq_IsUseSkill(SKILL_HOOKANDTHROW);

	if (CQAtwmCSK)
	{
		CQcW5RY.sq_IntVectClear();
		CQcW5RY.sq_IntVectPush(0);
		CQcW5RY.sq_AddSetStatePacket(STATE_HOOKANDTHROW, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_HookAndThrow(CQdb5asvbYo)
{
	if (!CQdb5asvbYo) return false;
	return true;
}

function onSetState_HookAndThrow(CQyhaXmd, CQN4kdRVkV, CQbZHbV, CQFPUpIxV)
{
	if(!CQyhaXmd) return;
	local CQgy1LTCQXU = CQyhaXmd.sq_GetVectorData(CQbZHbV, 0);
	CQyhaXmd.setSkillSubState(CQgy1LTCQXU);
	switch(CQgy1LTCQXU)
	{
	case 0:
		CQyhaXmd.getVar("HookAndThrowDamager").clear_obj_vector();
		
		CQyhaXmd.sq_StopMove();
		CQyhaXmd.sq_PlaySound("DL_HOOKTHROW_01");
		CQyhaXmd.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_HOOKANDTHROW][0]);
		CQyhaXmd.sq_SetCurrentAttackInfo(ATK_9_HOOKTHROW1);
		local CQoni73I = CQyhaXmd.sq_GetBonusRateWithPassive(SKILL_HOOKANDTHROW, STATE_HOOKANDTHROW, 1, 1.0);
		CQyhaXmd.sq_SetCurrentAttackBonusRate(CQoni73I);
		break;
	case 1:
		CQyhaXmd.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_HOOKANDTHROW][1]);
		CQyhaXmd.sq_PlaySound("DL_HOOKTHROW_02");
		break;
	}
	CQyhaXmd.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onEndCurrentAni_HookAndThrow(CQJj1YFw9a)
{
	if(!CQJj1YFw9a || !CQJj1YFw9a.isMyControlObject()) return;
	local CQk5uut6a = CQJj1YFw9a.getSkillSubState();
	switch(CQk5uut6a)
	{
	case 0:
		if(CQJj1YFw9a.getVar("HookAndThrowDamager").get_obj_vector_size() > 0)
		{
			CQJj1YFw9a.sq_IntVectClear();
			CQJj1YFw9a.sq_IntVectPush(1);
			CQJj1YFw9a.sq_AddSetStatePacket(STATE_HOOKANDTHROW, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
			CQJj1YFw9a.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 1:
		CQJj1YFw9a.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	}
}

function onKeyFrameFlag_HookAndThrow(CQaXfHzK1ka, CQ5ASk4E)
{
	if (!CQaXfHzK1ka) return false;
	
	local CQwuYwpkL1 = CQaXfHzK1ka.getVar("HookAndThrowDamager").get_obj_vector_size();
	local CQZUCPb = "character/demoniclancer/hookandthrow/ap_hold.nut";
	local CQzTrN9GA = {
		[403] = [163, 0, 0],
		[404] = [-98, 0, 5],
		[405] = [-130, 0, -6],
		[501] = [125, 0, 1],
		[502] = [120, -1, 1]
	};
	switch(CQ5ASk4E)
	{
	case 402:
		
		break;
	case 403:
	case 404:
	case 405:
	case 501:
	case 502:
		for(local CQI7CgZU6N = 0; CQI7CgZU6N < CQwuYwpkL1; CQI7CgZU6N++)
		{
			local CQ7VrqE = CQaXfHzK1ka.getVar("HookAndThrowDamager").get_obj_vector(CQI7CgZU6N);
			CQ7VrqE = sq_GetCNRDObjectToMonster(CQ7VrqE);
			if(!CQ7VrqE) continue;
			
			if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQ7VrqE, "character/demoniclancer/hookandthrow/ap_hold.nut")) continue;
			local CQrD7IUNB = CNSquirrelAppendage.sq_GetAppendage(CQ7VrqE, CQZUCPb);
			if(CQ5ASk4E != 502)
				sq_MoveToAppendageForce(CQ7VrqE, CQaXfHzK1ka, CQaXfHzK1ka, CQzTrN9GA[CQ5ASk4E][0], CQzTrN9GA[CQ5ASk4E][1], CQzTrN9GA[CQ5ASk4E][2], 0, true, CQrD7IUNB);
			else
			{
				CNSquirrelAppendage.sq_RemoveAppendage(CQ7VrqE, CQZUCPb);
				local CQrD7IUNB = CNSquirrelAppendage.sq_AppendAppendage(CQ7VrqE, CQaXfHzK1ka, SKILL_HOOKANDTHROW, false, "character/demoniclancer/hookandthrow/ap_move.nut", true);
				CQrD7IUNB.getVar("info").setInt(0, CQaXfHzK1ka.sq_GetBonusRateWithPassive(SKILL_HOOKANDTHROW, STATE_HOOKANDTHROW, 2, 1.0));
			}
		}
		break;
	}
	return true;
}

function onEndState_HookAndThrow(CQcpTfAv, CQAQKneBdI)
{
	if(!CQcpTfAv) return;
	if(CQAQKneBdI != STATE_HOOKANDTHROW)
	{
		local CQdzqEk = CQcpTfAv.getVar("HookAndThrowDamager").get_obj_vector_size();
		for(local CQy93Z1W2 = 0; CQy93Z1W2 < CQdzqEk; CQy93Z1W2++)
		{
			local CQNNm8S8vaB = CQcpTfAv.getVar("HookAndThrowDamager").get_obj_vector(CQy93Z1W2);
			CQNNm8S8vaB = sq_GetCNRDObjectToMonster(CQNNm8S8vaB);
			if(!CQNNm8S8vaB) continue;
			if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQNNm8S8vaB, "character/demoniclancer/hookandthrow/ap_hold.nut")) continue;
			CNSquirrelAppendage.sq_RemoveAppendage(CQNNm8S8vaB, "character/demoniclancer/hookandthrow/ap_hold.nut");
			
			local CQbG2vcX = CNSquirrelAppendage.sq_AppendAppendage(CQNNm8S8vaB, CQcpTfAv, SKILL_HOOKANDTHROW, false, "character/demoniclancer/hookandthrow/ap_move.nut", true);
			CQbG2vcX.getVar("info").setInt(0, CQcpTfAv.sq_GetBonusRateWithPassive(SKILL_HOOKANDTHROW, STATE_HOOKANDTHROW, 2, 1.0));
		}
	}
}

function onAttack_HookAndThrow(CQFEoo6Ijk, CQgwgJJ, CQoxF6o5C, CQJfvxvK)
{
	if(!CQFEoo6Ijk) return false;
	if(!CQgwgJJ.isObjectType(17) || !sq_IsGrabable(CQFEoo6Ijk,CQgwgJJ)) return false;
	
	local CQk1By8QFi = sq_getGrowType(CQFEoo6Ijk) == 4 ? sq_GetIntData(CQFEoo6Ijk, SKILL_HOOKANDTHROW, 7):1;
	local CQaJtGI = CQFEoo6Ijk.getVar("HookAndThrowDamager").get_obj_vector_size();
	if(CQaJtGI < CQk1By8QFi)
	{
		local CQ5sB3q2a = "character/demoniclancer/hookandthrow/ap_hold.nut";
		CQFEoo6Ijk.getVar("HookAndThrowDamager").push_obj_vector(CQgwgJJ);
		local CQwrWlgpMt1 = CNSquirrelAppendage.sq_AppendAppendage(CQgwgJJ, CQFEoo6Ijk, SKILL_HOOKANDTHROW, false, CQ5sB3q2a, true);
		sq_HoldAndDelayDie(CQgwgJJ, CQFEoo6Ijk, true, false, true, 480, 180, sq_GetOppositeDirection(CQFEoo6Ijk.getDirection()), CQwrWlgpMt1);
	}
}


