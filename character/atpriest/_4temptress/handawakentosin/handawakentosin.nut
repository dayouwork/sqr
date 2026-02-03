
function checkExecutableSkill_HandAwakenToSin(CQI6Nj7W)
{
	if (!CQI6Nj7W) return false;
	local CQ7CbQL9JF = CQI6Nj7W.sq_IsUseSkill(SKILL_HANDAWAKENTOSIN);
	
	if (CQ7CbQL9JF)
	{
		CQI6Nj7W.sq_IntVectClear();
		CQI6Nj7W.sq_IntVectPush(IsOnDepravitySevenSins(CQI6Nj7W) ? 1:0);
		CQI6Nj7W.sq_AddSetStatePacket(STATE_HANDAWAKENTOSIN, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_HandAwakenToSin(CQrSNOpCvRgJ)
{
	if (!CQrSNOpCvRgJ) return false;
	return true;
}

function onSetState_HandAwakenToSin(CQCiyVbOO, CQcm9RBz4Sc, CQAqPmO6, CQdlxaQLCW)
{
	if(!CQCiyVbOO) return;
	local CQy8XXhQqX1x = CQCiyVbOO.sq_GetVectorData(CQAqPmO6, 0);
	CQCiyVbOO.setSkillSubState(CQy8XXhQqX1x);
	local CQNBedNkD = sq_GetSkillLevel(CQCiyVbOO, SKILL_HANDAWAKENTOSIN);

	CQCiyVbOO.sq_StopMove();
	switch(CQy8XXhQqX1x)
	{
	case 0:
		CQCiyVbOO.setCurrentAnimation(CQCiyVbOO.getVar().GetAnimationMap("handawakentosin_human2devil_body", "character/priest/atanimation/handawakentosin_human2devil_body.ani"));
		break;
	case 1:
		CQCiyVbOO.setCurrentAnimation(CQCiyVbOO.getVar().GetAnimationMap("handawakentosin_skill_body_a", "character/priest/atanimation/handawakentosin_skill_body_a.ani"));
		CQCiyVbOO.sq_SetCurrentAttackInfo(ATK_HANDAWAKENTOSIN);
		local CQbGZbPK8w9 = CQCiyVbOO.sq_GetBonusRateWithPassive(SKILL_HANDAWAKENTOSIN, STATE_HANDAWAKENTOSIN, 0,1.0);
		CQCiyVbOO.sq_SetCurrentAttackBonusRate(CQbGZbPK8w9);
		CQCiyVbOO.getVar("HandAwakenToSinInfo").setBool(0, false);
		CQCiyVbOO.getVar("HandAwakenToSinDamager").clear_obj_vector();
		break;
	case 2:
		CQCiyVbOO.setCurrentAnimation(CQCiyVbOO.getVar().GetAnimationMap("handawakentosin_skill_body_b", "character/priest/atanimation/handawakentosin_skill_body_b.ani"));
		CQCiyVbOO.sq_SetCurrentAttackInfo(ATK_HANDAWAKENTOSINEXPLOSION);
		local CQbGZbPK8w9 = CQCiyVbOO.sq_GetBonusRateWithPassive(SKILL_HANDAWAKENTOSIN, STATE_HANDAWAKENTOSIN, 1,1.0);
		CQCiyVbOO.sq_SetCurrentAttackBonusRate(CQbGZbPK8w9);
		break;
	case 3:
		CQCiyVbOO.sq_SetCurrentAnimation(ANI_6_HANDAWAKENTOSIN_DEVIL2HUMAN_BODY);
		break;
	}
	CQCiyVbOO.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_HandAwakenToSin(CQgw5L5UMk)
{
	if(!CQgw5L5UMk) return;
	if(!CQgw5L5UMk.isMyControlObject()) return;
	local CQmxa7H2cqGi = CQgw5L5UMk.getSkillSubState();
	switch(CQmxa7H2cqGi)
	{
	case 2:
		if(IsOnDepravitySevenSins(CQgw5L5UMk))
		{
			CQgw5L5UMk.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
			break;
		}
		CQgw5L5UMk.sq_IntVectClear();
		CQgw5L5UMk.sq_IntVectPush(3);
		CQgw5L5UMk.sq_AddSetStatePacket(STATE_HANDAWAKENTOSIN, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 3:
		CQgw5L5UMk.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 1:
		if(!CQgw5L5UMk.getVar("HandAwakenToSinInfo").getBool(0))
		{
			CQgw5L5UMk.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
			break;
		}
		CQgw5L5UMk.sq_IntVectClear();
		CQgw5L5UMk.sq_IntVectPush(2);
		CQgw5L5UMk.sq_AddSetStatePacket(STATE_HANDAWAKENTOSIN, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQgw5L5UMk.sq_IntVectClear();
		CQgw5L5UMk.sq_IntVectPush(CQmxa7H2cqGi + 1);
		CQgw5L5UMk.sq_AddSetStatePacket(STATE_HANDAWAKENTOSIN, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onEndState_HandAwakenToSin(CQtKvnI1, CQ7qsdpn6PaD)
{
	if(!CQtKvnI1) return;
	if(CQ7qsdpn6PaD != STATE_HANDAWAKENTOSIN)
	{
		for(local CQaHUH6Rti = 0; CQaHUH6Rti < CQtKvnI1.getVar("HandAwakenToSinDamager").get_obj_vector_size(); CQaHUH6Rti++)
		{
			local CQ5aH5aN5F43 = CQtKvnI1.getVar("HandAwakenToSinDamager").get_obj_vector(CQaHUH6Rti);
			CQ5aH5aN5F43 = sq_GetCNRDObjectToActiveObject(CQ5aH5aN5F43);
			if(!CQ5aH5aN5F43) continue;
			destroyObjectByVar(CQ5aH5aN5F43, "HandAwakenToSinPool");
		}
	}
}

function onKeyFrameFlag_HandAwakenToSin(CQweUzUAU, CQZcMtfYVyR)
{
	if (!CQweUzUAU) return false;
	local CQzfuFC9 = sq_GetSkillLevel(CQweUzUAU, SKILL_HANDAWAKENTOSIN);
	
	switch(CQZcMtfYVyR)
	{
	case 402:	
		for(local CQO1f2IXo9 = 0; CQO1f2IXo9 < CQweUzUAU.getVar("HandAwakenToSinDamager").get_obj_vector_size(); CQO1f2IXo9++)
		{
			local CQ8JSTqr9WKe = CQweUzUAU.getVar("HandAwakenToSinDamager").get_obj_vector(CQO1f2IXo9);
			CQ8JSTqr9WKe = sq_GetCNRDObjectToActiveObject(CQ8JSTqr9WKe);
			if(!CQ8JSTqr9WKe || !CQ8JSTqr9WKe.isInDamagableState(CQweUzUAU)) continue;
			destroyObjectByVar(CQ8JSTqr9WKe, "HandAwakenToSinPool");
			local CQWKYe2zw = CQ8JSTqr9WKe.getCurrentAnimation() ? CQ8JSTqr9WKe.getObjectHeight()/2:20;
			sq_SendHitObjectPacket(CQweUzUAU,CQ8JSTqr9WKe,0,0, CQWKYe2zw);
			sq_AddDrawOnlyAniFromParent(CQ8JSTqr9WKe, "character/priest/effect/animation/athandawakentosin/handawakentosin_explosion_c.ani", 0 , 1, CQWKYe2zw);
		}
		
		if(CQweUzUAU.isMyControlObject())
		{
			sq_flashScreen(CQweUzUAU,0, 80, 160, 107, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQweUzUAU, 6, 300);
		}
		return true;
	case 404:	
		if(CQweUzUAU.isMyControlObject())
		{
			local CQVOCADZH7M = CQweUzUAU.sq_GetIntData(SKILL_HANDAWAKENTOSIN, 1);
			local CQYtcMWs = CQweUzUAU.sq_GetSkillLoad(SKILL_THESEVENDEADLYSINS);
			if(CQYtcMWs)
			{
				local CQAbChlQI = CQweUzUAU.sq_GetLevelData(SKILL_THESEVENDEADLYSINS, 0, sq_GetSkillLevel(CQweUzUAU, SKILL_THESEVENDEADLYSINS));	
				local CQdhrQ35hks = CQYtcMWs.getRemainLoadNumber();
				if(CQdhrQ35hks + CQVOCADZH7M > CQAbChlQI) CQVOCADZH7M = CQAbChlQI - CQdhrQ35hks;
				if(CQdhrQ35hks < CQAbChlQI)
				{
					CQYtcMWs.increaseLoadCount(CQVOCADZH7M);
					CQYtcMWs.setStartCool();
				}
			}
		}
		return true;
	}
	return true;
}
