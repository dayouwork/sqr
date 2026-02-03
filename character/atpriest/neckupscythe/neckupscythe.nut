
function checkExecutableSkill_NeckUpScythe(CQfXSswLw)
{
	if (!CQfXSswLw) return false;
	local CQOe5kiTec3k = CQfXSswLw.sq_IsUseSkill(SKILL_NECKUPSCYTHE);
	
	if (CQOe5kiTec3k)
	{
		CQfXSswLw.sq_IntVectClear();
		CQfXSswLw.sq_IntVectPush(0);
		CQfXSswLw.sq_AddSetStatePacket(STATE_NECKUPSCYTHE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_NeckUpScythe(CQTLpCL4Bg)
{
	if (!CQTLpCL4Bg) return false;
	return true;
}

function onSetState_NeckUpScythe(CQsOgfpJwnor, CQ6tFUgoH, CQebbEBhffP, CQXhNZO1)
{
	if(!CQsOgfpJwnor) return;
	local CQx4y9wD2S = CQsOgfpJwnor.sq_GetVectorData(CQebbEBhffP, 0);
	CQsOgfpJwnor.setSkillSubState(CQx4y9wD2S);
	local CQPX9vjbt9UF = sq_GetSkillLevel(CQsOgfpJwnor, SKILL_NECKUPSCYTHE);
	
	switch(CQx4y9wD2S)
	{
	case 0:
		CQsOgfpJwnor.sq_StopMove();
		if(IsOnDepravitySevenSins(CQsOgfpJwnor))
			CQsOgfpJwnor.setCurrentAnimation(CQsOgfpJwnor.getVar().GetAnimationMap("neckupscythe_attack1_demon", "character/priest/atanimation/neckupscythe_attack1_demon.ani"));
		else
			CQsOgfpJwnor.sq_SetCurrentAnimation(ANI_ATPRIEST_NECKUPSCYTHE_ATTACK1_BODY);
		
		if(IsOnHolyFlame(CQsOgfpJwnor))
			CQsOgfpJwnor.sq_AddStateLayerAnimation(4,CQsOgfpJwnor.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/neckupscythe_attack1_body.ani"), 0, 0);
		CQsOgfpJwnor.sq_SetCurrentAttackInfo(ATK_ATPRIEST_NECKUPSCYTHE_BACKTHROW);
		CQsOgfpJwnor.getVar("NeckUpScytheobj").clear_obj_vector();		
		if(CQsOgfpJwnor.isMyControlObject())
			CQsOgfpJwnor.getVar("NeckUpScythe").setBool(0, false);			
		
		if(sq_getGrowType(CQsOgfpJwnor) == 1)	
		{
			local CQ9CPoMfZ = CQsOgfpJwnor.sq_GetPowerWithPassive(SKILL_NECKUPSCYTHE, STATE_NECKUPSCYTHE, 0,-1, 1.0);
			CQsOgfpJwnor.sq_SetCurrentAttackPower(CQ9CPoMfZ);
		}
		else
		{
			local CQtS9JySjZW = CQsOgfpJwnor.sq_GetBonusRateWithPassive(SKILL_NECKUPSCYTHE, STATE_NECKUPSCYTHE, 0,1.0);
			CQsOgfpJwnor.sq_SetCurrentAttackBonusRate(CQtS9JySjZW);
		}
		if(IsOnDepravitySevenSins(CQsOgfpJwnor))
		{
			sq_CreateDrawOnlyObject(CQsOgfpJwnor, "character/priest/effect/animation/atneckupscythe/demonization/attack1_dust.ani", 1, true);
			if(CQsOgfpJwnor.isMyControlObject())
				sq_SetMyShake(CQsOgfpJwnor, 2, 160);
		}
		break;
	case 1:
		if(IsOnDepravitySevenSins(CQsOgfpJwnor))
			CQsOgfpJwnor.setCurrentAnimation(CQsOgfpJwnor.getVar().GetAnimationMap("neckupscythe_attack2_demon", "character/priest/atanimation/neckupscythe_attack2_demon.ani"));
		else
			CQsOgfpJwnor.sq_SetCurrentAnimation(ANI_ATPRIEST_NECKUPSCYTHE_ATTACK2_BODY);
		
		if(IsOnHolyFlame(CQsOgfpJwnor))
			CQsOgfpJwnor.sq_AddStateLayerAnimation(4,CQsOgfpJwnor.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/neckupscythe_attack2_body.ani"), 0, 0);
		CQsOgfpJwnor.sq_SetCurrentAttackInfo(ATK_ATPRIEST_NECKUPSCYTHE_FRONTTHROW);
		if(sq_getGrowType(CQsOgfpJwnor) == 1)	
		{
			local CQ9CPoMfZ = CQsOgfpJwnor.sq_GetPowerWithPassive(SKILL_NECKUPSCYTHE, STATE_NECKUPSCYTHE, 1,-1, 1.0);
			CQsOgfpJwnor.sq_SetCurrentAttackPower(CQ9CPoMfZ);
		}
		else
		{
			local CQtS9JySjZW = CQsOgfpJwnor.sq_GetBonusRateWithPassive(SKILL_NECKUPSCYTHE, STATE_NECKUPSCYTHE, 1,1.0);
			CQsOgfpJwnor.sq_SetCurrentAttackBonusRate(CQtS9JySjZW);
		}
		break;
	case 2:
		if(IsOnDepravitySevenSins(CQsOgfpJwnor))
			CQsOgfpJwnor.setCurrentAnimation(CQsOgfpJwnor.getVar().GetAnimationMap("neckupscythe_attack2_demonex", "character/priest/atanimation/neckupscythe_attack2_demon.ani"));
		else
			CQsOgfpJwnor.sq_SetCurrentAnimation(ANI_ATPRIEST_NECKUPSCYTHE_ATTACK2_FRONT_BODY);
		
		if(IsOnHolyFlame(CQsOgfpJwnor))
			CQsOgfpJwnor.sq_AddStateLayerAnimation(4,CQsOgfpJwnor.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/neckupscythe_attack2_front_body.ani"), 0, 0);
		CQsOgfpJwnor.sq_SetCurrentAttackInfo(ATK_ATPRIEST_NECKUPSCYTHE_POKE);
		if(sq_getGrowType(CQsOgfpJwnor) == 1)	
		{
			local CQ9CPoMfZ = CQsOgfpJwnor.sq_GetPowerWithPassive(SKILL_NECKUPSCYTHE, STATE_NECKUPSCYTHE, 1,-1, 1.0);
			CQsOgfpJwnor.sq_SetCurrentAttackPower(CQ9CPoMfZ);
		}
		else
		{
			local CQtS9JySjZW = CQsOgfpJwnor.sq_GetBonusRateWithPassive(SKILL_NECKUPSCYTHE, STATE_NECKUPSCYTHE, 1,1.0);
			CQsOgfpJwnor.sq_SetCurrentAttackBonusRate(CQtS9JySjZW);
		}
		break;
	}
	CQsOgfpJwnor.sq_SetApplyConversionSkill();	
	CQsOgfpJwnor.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onAttack_NeckUpScythe(CQUV54ce, CQHDalX7JH, CQjokWsLRgQI, CQEqESmar)
{
	if(!CQUV54ce || CQEqESmar)	return false;
	if(!CQHDalX7JH.isObjectType(17)) 	return false;
	local CQ4lj1RT3Fu = CQUV54ce.getSkillSubState();
	if (!CQUV54ce.isMyControlObject()) return false;
	
	switch(CQ4lj1RT3Fu)
	{
	case 0:
		local CQQ8HkV3 = "character/atpriest/neckupscythe/ap_neckupscythe.nut";
		if(sq_IsHoldable(CQUV54ce,CQHDalX7JH) && sq_IsGrabable(CQUV54ce,CQHDalX7JH) && !sq_IsFixture(CQHDalX7JH))
		{
			CQUV54ce.getVar("NeckUpScytheobj").push_obj_vector(CQHDalX7JH);
			local CQLBUwIHPt = CNSquirrelAppendage.sq_AppendAppendage(CQHDalX7JH, CQUV54ce, SKILL_NECKUPSCYTHE, false, CQQ8HkV3, true);
			if(CQLBUwIHPt)
			{
				CQHDalX7JH.setCurrentDirection(sq_GetOppositeDirection(CQUV54ce.getDirection()));
				sq_HoldAndDelayDie(CQHDalX7JH, CQUV54ce, true, true, true, 100, 150, sq_GetOppositeDirection(CQUV54ce.getDirection()), CQLBUwIHPt);
			}
		}
		break;
	}
}

function onEndCurrentAni_NeckUpScythe(CQlGMPTmkATM)
{
	if(!CQlGMPTmkATM) return;
	if(!CQlGMPTmkATM.isMyControlObject()) return;
	local CQIEuN2hi = CQlGMPTmkATM.getSkillSubState();
	switch(CQIEuN2hi)
	{
	case 0:
		if(CQlGMPTmkATM.getVar("NeckUpScytheobj").get_obj_vector_size() < 1)
		{
			CQlGMPTmkATM.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
			break;
		}
		CQlGMPTmkATM.sq_IntVectClear();
		CQlGMPTmkATM.sq_IntVectPush(CQlGMPTmkATM.getVar("NeckUpScythe").getBool(0) ? 1:2);
		CQlGMPTmkATM.sq_AddSetStatePacket(STATE_NECKUPSCYTHE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQlGMPTmkATM.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	}
}

function onEndState_NeckUpScythe(CQ7wfgDGVrb, CQrxSqWi)
{
	if(!CQ7wfgDGVrb) return;
	local CQCdfIlbG6 = CQ7wfgDGVrb.getSkillSubState();
	if(CQrxSqWi != STATE_NECKUPSCYTHE || CQ7wfgDGVrb.getSkillSubState() > 0)
	{
		for(local CQcfAC4Ncw5T = 0; CQcfAC4Ncw5T < CQ7wfgDGVrb.getVar("NeckUpScytheobj").get_obj_vector_size(); CQcfAC4Ncw5T++)
		{
			local CQA1cfpSs = CQ7wfgDGVrb.getVar("NeckUpScytheobj").get_obj_vector(CQcfAC4Ncw5T);
			CQA1cfpSs = sq_GetCNRDObjectToActiveObject(CQA1cfpSs);
			if(!CQA1cfpSs) continue;
			CNSquirrelAppendage.sq_RemoveAppendage(CQA1cfpSs, "character/atpriest/neckupscythe/ap_neckupscythe.nut");
		}
		if(CQrxSqWi == 1)
			return;
	}
	if(CQ7wfgDGVrb.getSkillSubState() == 1)
		CQ7wfgDGVrb.setCurrentDirection(sq_GetOppositeDirection(CQ7wfgDGVrb.getDirection()));
}

function onKeyFrameFlag_NeckUpScythe(CQdJCnbt2jg, CQysrE99)
{
	if (!CQdJCnbt2jg) return false;
	local CQNr7ZZCLH = sq_GetSkillLevel(CQdJCnbt2jg, SKILL_NECKUPSCYTHE);
	local CQbYs8EOhgLA = CQdJCnbt2jg.getSkillSubState();
	local CQoR6vnzAuq = "character/atpriest/neckupscythe/ap_neckupscythe.nut";
	switch(CQbYs8EOhgLA)
	{
	case 0:	
		switch(CQysrE99)
		{
		case 402:
			if(CQdJCnbt2jg.isMyControlObject())
				sq_SetMyShake(CQdJCnbt2jg, 3, 120);
			HoldAndMoveToForce(CQdJCnbt2jg, CQoR6vnzAuq, [87,0,27], "NeckUpScytheobj");
			break;
		case 406:
			
			break;
		}
		return true;
	case 1:	
		switch(CQysrE99)
		{
		case 400:
			HoldAndMoveToForce(CQdJCnbt2jg, CQoR6vnzAuq, [92,0,30], "NeckUpScytheobj");
			break;
		case 403:
			HoldAndMoveToForce(CQdJCnbt2jg, CQoR6vnzAuq, [76,-45,9], "NeckUpScytheobj");
			break;
		case 404:
			HoldAndMoveToForce(CQdJCnbt2jg, CQoR6vnzAuq, [-130,-90,9], "NeckUpScytheobj");
			if(CQdJCnbt2jg.isMyControlObject())
				sq_SetMyShake(CQdJCnbt2jg, 2, 160);
			CQdJCnbt2jg.sq_PlaySound("NECKUP_02");
			break;
		case 1:
			HoldAndMoveToForce(CQdJCnbt2jg, CQoR6vnzAuq, [-130,-1,9], "NeckUpScytheobj");
			break;
		case 409:
			onEndState_NeckUpScythe(CQdJCnbt2jg, 1);
			break;
		}
		return true;
	case 2:	
		switch(CQysrE99)
		{
		case 400:
			HoldAndMoveToForce(CQdJCnbt2jg, CQoR6vnzAuq, [92,0,30], "NeckUpScytheobj");
			break;
		case 403:
			HoldAndMoveToForce(CQdJCnbt2jg, CQoR6vnzAuq, [87,0,127], "NeckUpScytheobj");
			break;
		case 404:
			HoldAndMoveToForce(CQdJCnbt2jg, CQoR6vnzAuq, [128,0,8], "NeckUpScytheobj");
			if(CQdJCnbt2jg.isMyControlObject())
				sq_SetMyShake(CQdJCnbt2jg, 2, 160);
			break;
		case 1:
			HoldAndMoveToForce(CQdJCnbt2jg, CQoR6vnzAuq, [128,-1,8], "NeckUpScytheobj");
			break;
		case 0:
			if(IsOnDepravitySevenSins(CQdJCnbt2jg))
			{
				sq_CreateDrawOnlyObject(CQdJCnbt2jg, "character/priest/effect/animation/atneckupscythe/demonization/attack2_floor1.ani", 2, true);
				sq_CreateDrawOnlyObject(CQdJCnbt2jg, "character/priest/effect/animation/atneckupscythe/demonization/attack2_dust.ani", 1, true);
				if(CQdJCnbt2jg.isMyControlObject())
					sq_SetMyShake(CQdJCnbt2jg, 2, 240);
			}
			
			break;
		case 408:
			onEndState_NeckUpScythe(CQdJCnbt2jg, 1);
			break;
		}
		return true;
	}
	return true;
}

function onProcCon_NeckUpScythe(CQ22soN6)
{
	if(!CQ22soN6) return;
	if(CQ22soN6.getSkillSubState() == 0)
	{
		if(CQ22soN6.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQ22soN6.getDirection()) && !IsOnDepravitySevenSins(CQ22soN6))
			CQ22soN6.getVar("NeckUpScythe").setBool(0, true);
	}
}

