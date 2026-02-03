
function checkExecutableSkill_NearBlow(CQAi8XImH2W1sR)
{
	if (!CQAi8XImH2W1sR) return false;
	local CQdmOdTgfU6 = CQAi8XImH2W1sR.sq_IsUseSkill(SKILL_NEARBLOW);
	
	if (CQdmOdTgfU6)
	{
		CQAi8XImH2W1sR.sq_IntVectClear();
		CQAi8XImH2W1sR.sq_IntVectPush(0);
		CQAi8XImH2W1sR.sq_AddSetStatePacket(STATE_NEARBLOW, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_NearBlow(CQyTzb2GIFEPr)
{
	if (!CQyTzb2GIFEPr) return false;
	return true;
}

function onSetState_NearBlow(CQF7ZpDi3f, CQgVzLWvbvDmWQ, CQoDL7zNXSc, CQ2oQY4Sk9Zdt)
{
	if(!CQF7ZpDi3f) return;
	local CQmq4uptir = CQF7ZpDi3f.sq_GetVectorData(CQoDL7zNXSc, 0);
	CQF7ZpDi3f.setSkillSubState(CQmq4uptir);
	local CQJlEHb98O24 = sq_GetSkillLevel(CQF7ZpDi3f, SKILL_NEARBLOW);

	CQF7ZpDi3f.sq_StopMove();
	switch(CQmq4uptir)
	{
	case 0:
		CQF7ZpDi3f.sq_PlaySound("SW_NEAR_BLOW");
		CQF7ZpDi3f.sq_SetCurrentAnimation(ATSWORDMAN_ANI_NEARBLOWPIERCE);
		CQF7ZpDi3f.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_NEARBLOWPIERCE);
		CQF7ZpDi3f.sq_SetCurrentAttackBonusRate(CQF7ZpDi3f.sq_GetBonusRateWithPassive(SKILL_NEARBLOW, STATE_NEARBLOW, 0,1.0));
		CQF7ZpDi3f.getVar("NearBlowPush").setBool(0, false);
		CQF7ZpDi3f.getVar("NearblowDamager").clear_obj_vector();
		CQF7ZpDi3f.getVar("NearBlow").clear_vector();
		CQF7ZpDi3f.getVar("NearBlow").push_vector(CQF7ZpDi3f.getDirection());
		break;
	case 1:
		CQF7ZpDi3f.sq_SetCurrentAnimation(ATSWORDMAN_ANI_NEARBLOWPIERCEBACKSLASH);
		CQF7ZpDi3f.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_NEARBLOWPIERCE);
		CQF7ZpDi3f.sq_SetCurrentAttackBonusRate(CQF7ZpDi3f.sq_GetBonusRateWithPassive(SKILL_NEARBLOW, STATE_NEARBLOW, 1,1.0));
		break;
	case 2:
		CQF7ZpDi3f.sq_SetCurrentAnimation(ATSWORDMAN_ANI_NEARBLOWPIERCEFRONTSLASH);
		break;
	}
	CQF7ZpDi3f.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_NearBlow(CQk8j59CQ7uXzk)
{
	if(!CQk8j59CQ7uXzk) return;
	if(!CQk8j59CQ7uXzk.isMyControlObject()) return;
	local CQadGzZOGw9 = CQk8j59CQ7uXzk.getSkillSubState();
	switch(CQadGzZOGw9)
	{
	case 0:
		if(CQk8j59CQ7uXzk.getVar("NearblowDamager").get_obj_vector_size() == 0)
			CQk8j59CQ7uXzk.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		else
		{
			CQk8j59CQ7uXzk.sq_IntVectClear();
			CQk8j59CQ7uXzk.sq_IntVectPush(CQk8j59CQ7uXzk.getVar("NearBlowPush").getBool(0) ? 1:2);
			CQk8j59CQ7uXzk.sq_AddSetStatePacket(STATE_NEARBLOW, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	default:
		CQk8j59CQ7uXzk.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	}
}

function onAttack_NearBlow(CQ5MntEzxKIpx, CQwHGFn6a5, CQZan2NIRqHc, CQzeMTPQWHbgkj)
{
	if(!CQ5MntEzxKIpx || CQzeMTPQWHbgkj)	return false;
	if(CQ5MntEzxKIpx.getSkillSubState() == 0)
	{
		CQ5MntEzxKIpx.getVar("NearblowDamager").push_obj_vector(CQwHGFn6a5);
		if(sq_IsHoldable(CQ5MntEzxKIpx,CQwHGFn6a5) && sq_IsGrabable(CQ5MntEzxKIpx,CQwHGFn6a5) && !sq_IsFixture(CQwHGFn6a5))
		{
			CQ5MntEzxKIpx.getVar("NearBlowPush").setBool(0,true);
			local CQOcyrekL2V = CNSquirrelAppendage.sq_AppendAppendage(CQwHGFn6a5, CQ5MntEzxKIpx, SKILL_NEARBLOW, false, "character/atswordman/4_vegabond/nearblow/ap_nearblow.nut", true);
			if(CQOcyrekL2V)
			{
				sq_HoldAndDelayDie(CQwHGFn6a5, CQ5MntEzxKIpx, true, false, true, 150, 150, ENUM_DIRECTION_NEUTRAL, CQOcyrekL2V);
				sq_MoveToAppendageForce(CQwHGFn6a5, CQ5MntEzxKIpx, CQ5MntEzxKIpx, 100, 0, CQwHGFn6a5.getZPos(), 20, true, CQOcyrekL2V,true);
			}
		}
	}
}

function onProc_NearBlow(CQ8fdAkKnUrXT)
{
	if(!CQ8fdAkKnUrXT) return;
	local CQW1AM1EAF = CQ8fdAkKnUrXT.getSkillSubState();
	if(CQW1AM1EAF == 0 && CQ8fdAkKnUrXT.sq_GetInputDirection(0) == CQ8fdAkKnUrXT.getDirection())
		CQ8fdAkKnUrXT.getVar("NearBlowPush").setBool(0, false);
}

function onKeyFrameFlag_NearBlow(CQVJchSU6fpp, CQYsXQc2ovRwhg)
{
	if (!CQVJchSU6fpp) return false;
	local CQSrxO6GBSA = sq_GetSkillLevel(CQVJchSU6fpp, SKILL_NEARBLOW);
	local CQfYXVJuz9xg4 = CQVJchSU6fpp.getSkillSubState();
	switch(CQfYXVJuz9xg4)
	{
	case 0:
		if(CQYsXQc2ovRwhg == 403 && CQVJchSU6fpp.isMyControlObject())
			sq_SetMyShake(CQVJchSU6fpp, 8, 40);
		break;
	case 1:
		if(CQYsXQc2ovRwhg == 1)
		{
			for(local CQuReRiRHr = 0; CQuReRiRHr < CQVJchSU6fpp.getVar("NearblowDamager").get_obj_vector_size(); CQuReRiRHr++)
			{
				local CQG26mYNdOmX5w = CQVJchSU6fpp.getVar("NearblowDamager").get_obj_vector(CQuReRiRHr);
				CQG26mYNdOmX5w = sq_GetCNRDObjectToCollisionObject(CQG26mYNdOmX5w);
				if(!CQG26mYNdOmX5w) continue;
				local CQhLaa8As7M = CNSquirrelAppendage.sq_AppendAppendage(CQG26mYNdOmX5w, CQVJchSU6fpp, SKILL_NEARBLOW, false, "character/atswordman/4_vegabond/nearblow/ap_nearblow.nut", true);
				if(CQhLaa8As7M)
				{
					sq_HoldAndDelayDie(CQG26mYNdOmX5w, CQVJchSU6fpp, true, false, true, 150, 150, ENUM_DIRECTION_NEUTRAL, CQhLaa8As7M);
					sq_MoveToAppendageForce(CQG26mYNdOmX5w, CQVJchSU6fpp, CQVJchSU6fpp, -150, 0, CQG26mYNdOmX5w.getZPos(), 20, true, CQhLaa8As7M, true);
					CQhLaa8As7M.getAppendageInfo().setValidTime(50);
				}
			}
			if(CQVJchSU6fpp.isMyControlObject())
			{
				sq_SetMyShake(CQVJchSU6fpp, 15, 100);
				
				CQVJchSU6fpp.sq_StartWrite();
				CQVJchSU6fpp.sq_WriteDword(SKILL_NEARBLOW);
				CQVJchSU6fpp.sq_WriteDword(CQVJchSU6fpp.sq_GetBonusRateWithPassive(SKILL_NEARBLOW, STATE_NEARBLOW, 2,1.0));	
				CQVJchSU6fpp.sq_WriteDword(CQVJchSU6fpp.sq_GetIntData(SKILL_NEARBLOW, 0));									
				CQVJchSU6fpp.sq_SendCreatePassiveObjectPacket(24381, 0, -150, 0, 0);
			}
		}
		break;
	case 2:
		if(CQVJchSU6fpp.isMyControlObject() && CQYsXQc2ovRwhg == 1)
		{
			sq_SetMyShake(CQVJchSU6fpp, 10, 100);
			
			CQVJchSU6fpp.sq_StartWrite();
			CQVJchSU6fpp.sq_WriteDword(SKILL_NEARBLOW);
			CQVJchSU6fpp.sq_WriteDword(CQVJchSU6fpp.sq_GetBonusRateWithPassive(SKILL_NEARBLOW, STATE_NEARBLOW, 2,1.0));	
			CQVJchSU6fpp.sq_WriteDword(CQVJchSU6fpp.sq_GetIntData(SKILL_NEARBLOW, 0));									
			CQVJchSU6fpp.sq_SendCreatePassiveObjectPacket(24381, 0, 150, 0, 0);
		}
		break;
	}
	return true;
}


function ChangQingATSwordmanFun1NearBlow(CQpOkXLY2wyGX, CQ2tJ9q9vK8a1h)
{
	local CQmbkbgPZ4s = sq_GetCustomAttackInfo(CQpOkXLY2wyGX, 169);
	sq_SetCurrentAttackBonusRate(CQmbkbgPZ4s, CQ2tJ9q9vK8a1h.readDword());
	sq_SetCurrentAttackInfo(CQpOkXLY2wyGX, CQmbkbgPZ4s);
	setCurrentAnimationFromCutomIndex(CQpOkXLY2wyGX, 334);
	changQingATSwordmanMyAnimationS(CQpOkXLY2wyGX, CQ2tJ9q9vK8a1h.readDword()*0.01);
}


function ChangQingATSwordmanFun3NearBlow(CQJnJpBrjqjbJ)
{
	if(CQJnJpBrjqjbJ.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQJnJpBrjqjbJ);
}
