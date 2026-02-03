
function checkExecutableSkill_ATCure(CQDgg4OanarU)
{
	if (!CQDgg4OanarU) return false;
	if(IsOnDepravitySevenSins(CQDgg4OanarU)) return false;
	local CQ13FlQqA45 = CQDgg4OanarU.sq_IsUseSkill(SKILL_ATCURE);
	
	if (CQ13FlQqA45)
	{
		CQDgg4OanarU.sq_IntVectClear();
		CQDgg4OanarU.sq_IntVectPush(0);
		CQDgg4OanarU.sq_AddSetStatePacket(STATE_ATCURE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ATCure(CQULRW3j)
{
	if (!CQULRW3j) return false;
	if(IsOnDepravitySevenSins(CQULRW3j)) return false;
	return true;
}

function onSetState_ATCure(CQHODDGHip, CQjtv1yoV1SJ, CQEbBmxnQ, CQ4hta5MGDL)
{
	if(!CQHODDGHip) return;
	local CQQ58XHD = CQHODDGHip.sq_GetVectorData(CQEbBmxnQ, 0);
	CQHODDGHip.setSkillSubState(CQQ58XHD);
	local CQLXOdnysY = sq_GetSkillLevel(CQHODDGHip, SKILL_ATCURE);

	switch(CQQ58XHD)
	{
	case 0:
		CQHODDGHip.sq_StopMove();
		CQHODDGHip.sq_PlaySound("R_PW_CURE");
		CQHODDGHip.sq_SetCurrentAnimation(ANI_ATPRIEST_CURE_CAST_BODY);
		if(IsOnHolyFlame(CQHODDGHip))
			CQHODDGHip.sq_AddStateLayerAnimation(4,CQHODDGHip.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/buff.ani"), 0, 0);
		
		local CQlAzbdf2Ayx = sq_GetCastTime(CQHODDGHip, SKILL_ATCURE, CQLXOdnysY);
		local CQIuOpXVt = CQHODDGHip.getCurrentAnimation().getDelaySum(false);
		local CQ7izLaPZxs = CQIuOpXVt.tofloat() / CQlAzbdf2Ayx.tofloat();
		CQHODDGHip.sq_SetStaticSpeedInfo(4, 4,1000, 1000, CQ7izLaPZxs, CQ7izLaPZxs);
		sq_StartDrawCastGauge(CQHODDGHip, CQIuOpXVt, true);
		break;
	case 1:
		CQHODDGHip.sq_SetCurrentAnimation(ANI_ATPRIEST_CURE_START_BODY);
		if(IsOnHolyFlame(CQHODDGHip))
			CQHODDGHip.sq_AddStateLayerAnimation(4,CQHODDGHip.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/buff.ani"), 0, 0);
		
		local CQrmL7Uc = CQHODDGHip.sq_GetIntData(SKILL_ATCURE, 0);
		local CQCTQYR7S6 = CQHODDGHip.getObjectManager();
		for(local CQc74uSO7Qvi=0; CQc74uSO7Qvi<CQCTQYR7S6.getCollisionObjectNumber(); ++CQc74uSO7Qvi)
		{
			local CQAVEHrem = CQCTQYR7S6.getCollisionObject(CQc74uSO7Qvi);
			local CQdDj5TTB4e = sq_GetDistanceObject(CQAVEHrem, CQHODDGHip, false);
			if(CQAVEHrem && CQHODDGHip.getTeam() == CQAVEHrem.getTeam() && CQdDj5TTB4e<=CQrmL7Uc && CQAVEHrem.isObjectType(273))
			{
				local CQyoGz2L = sq_GetCNRDObjectToSQRCharacter(CQAVEHrem);
				if(CQyoGz2L)
					RealseActiveStatus(CQyoGz2L);
			}
		}
		break;
	}
	CQHODDGHip.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}



function onEndState_ATCure(CQNqhtDaEp, CQblGFWmf1fZ)
{
	if(!CQNqhtDaEp) return;
	sq_EndDrawCastGauge(CQNqhtDaEp);
}

function onEndCurrentAni_ATCure(CQF8n273r)
{
	if(!CQF8n273r) return;
	if(!CQF8n273r.isMyControlObject()) return;
	local CQ2BNTKH = CQF8n273r.getSkillSubState();
	switch(CQ2BNTKH)
	{
	case 1:
		CQF8n273r.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQF8n273r.sq_IntVectClear();
		CQF8n273r.sq_IntVectPush(CQ2BNTKH + 1);
		CQF8n273r.sq_AddSetStatePacket(STATE_ATCURE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_ATCure(CQmGyroobN, CQJEdAbgPYUx, CQkwAM9Mk)
{
	if(!CQmGyroobN) return;
	if(CQJEdAbgPYUx != SKILL_ATCURE) return;
	local CQaxdhZDi8t = CQkwAM9Mk.readDword();
	local CQ5dPQQv = CQkwAM9Mk.readDword();

	local CQwMxOhdqI = sq_GetObject(CQmGyroobN, 61440, CQaxdhZDi8t);
	CQwMxOhdqI = sq_GetCNRDObjectToCollisionObject(CQwMxOhdqI);
	if(!CQwMxOhdqI) return;
	CQwMxOhdqI.getVar("skill").push_vector(CQJEdAbgPYUx);

	local CQZHXVNSF6hF = sq_GetCurrentAttackInfo(CQwMxOhdqI);
	sq_SetCurrentAttackBonusRate(CQZHXVNSF6hF, CQ5dPQQv);
	sq_SetCurrentAttackInfo(CQwMxOhdqI, CQZHXVNSF6hF);
	
	sq_SetVelocity(CQwMxOhdqI, 0, CQmGyroobN.getDirection() == 1 ? 1000.0:-1000.0);
	sq_SetVelocity(CQwMxOhdqI, 2, -400.0);
	CQwMxOhdqI.setCustomRotate(true, sq_ToRadian(-30.0));
}



