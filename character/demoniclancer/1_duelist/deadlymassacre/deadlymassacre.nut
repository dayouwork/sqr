
function checkExecutableSkill_DeadlyMassacre(CQhKmVXGhi)
{
	if (!CQhKmVXGhi) return false;
	local CQpI2fa = CQhKmVXGhi.sq_IsUseSkill(SKILL_DEADLYMASSACRE);
	
	if (CQpI2fa)
	{
		CQhKmVXGhi.sq_IntVectClear();
		CQhKmVXGhi.sq_IntVectPush(0);
		CQhKmVXGhi.sq_AddSetStatePacket(STATE_DEADLYMASSACRE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DeadlyMassacre(CQ3WoUUR6)
{
	if (!CQ3WoUUR6) return false;
	return true;
}

function onSetState_DeadlyMassacre(CQqvRa1Nmts, CQKgDZSu, CQT3v9rvzx, CQsLDvT)
{
	if(!CQqvRa1Nmts) return;
	local CQ6OYo2AM = CQqvRa1Nmts.sq_GetVectorData(CQT3v9rvzx, 0);
	CQqvRa1Nmts.setSkillSubState(CQ6OYo2AM);
	local CQetVKDWrlw = sq_GetSkillLevel(CQqvRa1Nmts, SKILL_DEADLYMASSACRE);

	CQqvRa1Nmts.sq_StopMove();
	switch(CQ6OYo2AM)
	{
	case 0:
		CQqvRa1Nmts.sq_PlaySound("DL_DEADLY_MESSACRE_01");
		
		CQqvRa1Nmts.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEADLYMASSACRE][0]);
		CQqvRa1Nmts.getVar("DeadlyMassacre").setBool(0, false);
		break;
	case 1:
		CQqvRa1Nmts.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEADLYMASSACRE][1]);
		CQqvRa1Nmts.sq_SetCurrentAttackInfo(ATK_9_DEADLYMASSACRESTART);
		CQqvRa1Nmts.sq_SetCurrentAttackBonusRate(CQqvRa1Nmts.sq_GetBonusRateWithPassive(SKILL_DEADLYMASSACRE, STATE_DEADLYMASSACRE, 0,1.0));
		break;
	case 2:
		CQqvRa1Nmts.sq_PlaySound("DL_DEADLY_MESSACRE_02");
		CQqvRa1Nmts.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEADLYMASSACRE][2]);
		CQqvRa1Nmts.sq_SetCurrentAttackInfo(ATK_9_DEADLYMASSACREFINISH);
		CQqvRa1Nmts.sq_SetCurrentAttackBonusRate(CQqvRa1Nmts.sq_GetBonusRateWithPassive(SKILL_DEADLYMASSACRE, STATE_DEADLYMASSACRE, 1,1.0));
		break;
	}
	CQqvRa1Nmts.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DeadlyMassacre(CQXbW6Yz)
{
	if(!CQXbW6Yz) return;
	if(!CQXbW6Yz.isMyControlObject()) return;
	local CQxh8c7XbK = CQXbW6Yz.getSkillSubState();
	switch(CQxh8c7XbK)
	{
	case 2:
		CQXbW6Yz.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQXbW6Yz.sq_IntVectClear();
		CQXbW6Yz.sq_IntVectPush(CQxh8c7XbK + 1);
		CQXbW6Yz.sq_AddSetStatePacket(STATE_DEADLYMASSACRE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onAttack_DeadlyMassacre(CQP4OuK, CQ9XlGpQ4, CQtAI4b5uHz, CQVull9)
{
	if(!CQP4OuK || CQVull9)	return false;
	if(!CQ9XlGpQ4.isObjectType(17)) 	return false;
	local CQYiLWZpT = CQP4OuK.getSkillSubState();
	
	if(CQP4OuK.getVar("DeadlyMassacre").getBool(0)) return true;	
	
	local CQSmQDQjFNN = CQP4OuK.getCurrentAnimation();
	local CQMT3Rh2 = "character/demoniclancer/1_duelist/deadlymassacre/ap_deadlymassacre.nut";
	if(!sq_IsFixture(CQ9XlGpQ4))
	{
		local CQn7pmN = CNSquirrelAppendage.sq_AppendAppendage(CQ9XlGpQ4, CQP4OuK, SKILL_LUNGESTRIKE, false, CQMT3Rh2, true);
		if(!CQn7pmN) return true;
		sq_HoldAndDelayDie(CQ9XlGpQ4, CQP4OuK, true, true, true, 120, 120, ENUM_DIRECTION_NEUTRAL, CQn7pmN);
		CQ9XlGpQ4.setCurrentDirection(sq_GetOppositeDirection(CQP4OuK.getDirection()));
		sq_MoveToAppendageForce(CQ9XlGpQ4, CQP4OuK, CQP4OuK, 220, 0, 0, 200, true, CQn7pmN);
	}

	return true;
}

function onKeyFrameFlag_DeadlyMassacre(CQGVhsPn1, CQhDGXwRYxh)
{
	if (!CQGVhsPn1) return false;
	local CQpogdjF = sq_GetSkillLevel(CQGVhsPn1, SKILL_DEADLYMASSACRE);
	local CQ3qFnHygZ = CQGVhsPn1.getSkillSubState();
	switch(CQhDGXwRYxh)
	{
	case 400:
		if(CQ3qFnHygZ == 1)
		{
			if(CQGVhsPn1.isMyControlObject()) sq_SetMyShake(CQGVhsPn1, 10, 320);
		}
		else
		{
			CQGVhsPn1.getVar("DeadlyMassacre").setBool(0, true);
			if(CQGVhsPn1.isMyControlObject())
			{
				sq_SetMyShake(CQGVhsPn1, 10, 320);
				sq_flashScreen(CQGVhsPn1,0, 0, 320, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			}
		}
		return true;
	case 100:
		CQGVhsPn1.resetHitObjectList();
		return true;
	}
	return true;
}

function onProcCon_DeadlyMassacre(CQqlbpu)
{
	if(!CQqlbpu) return;
	
	ForceUse_ImpactSmash(CQqlbpu, SKILL_DEMONICLANCERSMASH, [10, 12], STATE_DEMONICLANCERSMASH);
	
}


