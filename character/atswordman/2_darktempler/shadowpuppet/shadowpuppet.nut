
function checkExecutableSkill_ShadowPuppet(CQ8yfSoFzaKFA)
{
	if (!CQ8yfSoFzaKFA) return false;
	local CQWnS1bnE3 = CQ8yfSoFzaKFA.sq_IsUseSkill(SKILL_SHADOWPUPPET);
	
	if (CQWnS1bnE3)
	{
		CQ8yfSoFzaKFA.sq_IntVectClear();
		CQ8yfSoFzaKFA.sq_IntVectPush(0);
		CQ8yfSoFzaKFA.sq_AddSetStatePacket(STATE_SHADOWPUPPET, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ShadowPuppet(CQVjYjBRfUMr)
{
	if (!CQVjYjBRfUMr) return false;
	return true;
}

function onSetState_ShadowPuppet(CQY5VwONrFtvsz, CQSXWPQy317, CQfS7BhYbbs6r, CQuiIgNBPS)
{
	if(!CQY5VwONrFtvsz) return;
	local CQMm7qPPj9FM = CQY5VwONrFtvsz.sq_GetVectorData(CQfS7BhYbbs6r, 0);
	CQY5VwONrFtvsz.setSkillSubState(CQMm7qPPj9FM);
	local CQhTIswruYYJql = sq_GetSkillLevel(CQY5VwONrFtvsz, SKILL_SHADOWPUPPET);

	CQY5VwONrFtvsz.sq_StopMove();
	switch(CQMm7qPPj9FM)
	{
	case 0:
		CQY5VwONrFtvsz.sq_PlaySound("SW_SHADOW_PUPPET");
		CQY5VwONrFtvsz.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHADOWPUPPETCASTING);
		CQY5VwONrFtvsz.getVar("extraRate").setFloat(0, 0.0);
		break;
	case 1:
		CQY5VwONrFtvsz.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHADOWPUPPETCHARGESTART);
		break;
	case 2:
		CQY5VwONrFtvsz.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHADOWPUPPETCHARGELOOP);
		sq_AddDrawOnlyAniFromParent(CQY5VwONrFtvsz, "passiveobject/changqing_751675335_new/atswordman/animation/atshadowpuppet/_puppetdash_shadowpuppet_dash.ani", 0, 1, 0);
		break;
	case 3:
		CQY5VwONrFtvsz.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHADOWPUPPETFINISH);
		local CQplTC48CPCIy = CQY5VwONrFtvsz.sq_GetBonusRateWithPassive(SKILL_SHADOWPUPPET, STATE_SHADOWPUPPET, 2,1.0);
		if(sq_GetSkillLevel(CQY5VwONrFtvsz, SKILL_VESPERS) > 0)
			CQplTC48CPCIy += CQY5VwONrFtvsz.sq_GetBonusRateWithPassive(SKILL_SHADOWPUPPET, STATE_SHADOWPUPPET, 0,1.0);
		
		if(CQY5VwONrFtvsz.isMyControlObject())
		{
			CQY5VwONrFtvsz.sq_StartWrite();
			CQY5VwONrFtvsz.sq_WriteDword(SKILL_SHADOWPUPPET);
			CQY5VwONrFtvsz.sq_WriteDword(1);
			CQY5VwONrFtvsz.sq_WriteDword(CQplTC48CPCIy);	
			CQY5VwONrFtvsz.sq_WriteDword(CQY5VwONrFtvsz.sq_GetIntData(SKILL_SHADOWPUPPET, 2));						
			CQY5VwONrFtvsz.sq_WriteDword(CQY5VwONrFtvsz.sq_GetLevelData(SKILL_SHADOWPUPPET, 1, CQhTIswruYYJql));			
			CQY5VwONrFtvsz.sq_WriteDword(CQY5VwONrFtvsz.sq_GetIntData(SKILL_SHADOWPUPPET, 1));						
			CQY5VwONrFtvsz.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 70);
		} 
		break;
	}
	changQingSetAnimationATSwordman(CQY5VwONrFtvsz, "extraRate");
}

function onEndCurrentAni_ShadowPuppet(CQ38KfGZq7)
{
	if(!CQ38KfGZq7) return;
	if(!CQ38KfGZq7.isMyControlObject()) return;
	local CQqBqnusFw3U = CQ38KfGZq7.getSkillSubState();
	switch(CQqBqnusFw3U)
	{
	case 3:
		CQ38KfGZq7.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ38KfGZq7.sq_IntVectClear();
		CQ38KfGZq7.sq_IntVectPush(CQqBqnusFw3U + 1);
		CQ38KfGZq7.sq_AddSetStatePacket(STATE_SHADOWPUPPET, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_ShadowPuppet(CQKF3EclxIiTet, CQTppL65a5d)
{
	if (!CQKF3EclxIiTet) return false;
	local CQsQg8JJ1qPMc = sq_GetSkillLevel(CQKF3EclxIiTet, SKILL_SHADOWPUPPET);
	local CQ6zovUqWE = CQKF3EclxIiTet.getSkillSubState();
	switch(CQTppL65a5d)
	{
	case 405:
		if(sq_GetSkillLevel(CQKF3EclxIiTet, SKILL_VESPERS) > 0)	
			break;
		local CQe9gifjL3JI = CQKF3EclxIiTet.sq_GetBonusRateWithPassive(SKILL_SHADOWPUPPET, STATE_SHADOWPUPPET, 0,1.0);
			
		if(CQKF3EclxIiTet.isMyControlObject())
		{
			CQKF3EclxIiTet.sq_StartWrite();
			CQKF3EclxIiTet.sq_WriteDword(SKILL_SHADOWPUPPET);
			CQKF3EclxIiTet.sq_WriteDword(0);
			CQKF3EclxIiTet.sq_WriteDword(CQe9gifjL3JI);
			CQKF3EclxIiTet.sq_WriteFloat(CQKF3EclxIiTet.getVar("aniSpeedRate").getFloat(0));
			CQKF3EclxIiTet.sq_SendCreatePassiveObjectPacket(24381, 0, 400, 0, 0);
		}
		break;
	}
	return true;
}



function ChangQingATSwordmanFun1ShadowPuppet(CQXNFJC1hUnyTY, CQxGb6soPFN)
{
	local CQPaBxmn5MWTl = CQxGb6soPFN.readDword();
	if(CQPaBxmn5MWTl == 0)
	{
		local CQ9etygMUb = sq_GetCustomAttackInfo(CQXNFJC1hUnyTY, 100);
		sq_SetCurrentAttackBonusRate(CQ9etygMUb, CQxGb6soPFN.readDword());
		sq_SetCurrentAttackInfo(CQXNFJC1hUnyTY, CQ9etygMUb);
		
		CQXNFJC1hUnyTY.getVar().setFloat(0, CQxGb6soPFN.readFloat());
		
		if(CQXNFJC1hUnyTY.isMyControlObject())
			CQXNFJC1hUnyTY.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQPaBxmn5MWTl == 1)
	{
		local CQ9etygMUb = sq_GetCustomAttackInfo(CQXNFJC1hUnyTY, 101);
		sq_SetCurrentAttackBonusRate(CQ9etygMUb, CQxGb6soPFN.readDword());
		sq_SetCurrentAttackInfo(CQXNFJC1hUnyTY, CQ9etygMUb);
		
		local CQBft3Wyl9g2hx = CQXNFJC1hUnyTY.getCustomAnimation(206);
		local CQv19lldGcD = CQxGb6soPFN.readDword() / 100.0;
		local CQDJOr3VdPcA4 = CQxGb6soPFN.readDword();
		CQBft3Wyl9g2hx.setFrameDelay(0, CQDJOr3VdPcA4 - 160, true);
		CQBft3Wyl9g2hx.setImageRateFromOriginal(CQv19lldGcD, CQv19lldGcD);
		CQBft3Wyl9g2hx.setAutoLayerWorkAnimationAddSizeRate(CQv19lldGcD);
		sq_SetAttackBoundingBoxSizeRate(CQBft3Wyl9g2hx, CQv19lldGcD, CQv19lldGcD, CQv19lldGcD);
		CQXNFJC1hUnyTY.setCurrentAnimation(CQBft3Wyl9g2hx);
		
		local CQRszSFPe7 = CQxGb6soPFN.readDword();
		CQXNFJC1hUnyTY.getVar().push_vector(CQDJOr3VdPcA4);	
		CQXNFJC1hUnyTY.setTimeEvent(0, CQRszSFPe7, CQBft3Wyl9g2hx.getDelaySum(0, 9)/CQRszSFPe7, true);
		
		CQXNFJC1hUnyTY.sq_SetMoveParticle( "particle/magicswordshoot.ptl", 0.0, 0.0);
	}
	
}


function ChangQingATSwordmanFun4ShadowPuppet(CQiIZ1tc2wqQ, CQ1Wwj87vI2xM7, CQjv4wLZO5uf6)
{
	switch(CQ1Wwj87vI2xM7)
	{
	case 0:
		CQiIZ1tc2wqQ.resetHitObjectList();
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun2ShadowPuppet(CQEgEPpejq, CQ434BnTyHIZ, CQQLEgd463kA2y)
{
	switch(CQ434BnTyHIZ)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQEgEPpejq, 203);
		CQEgEPpejq.getCurrentAnimation().setSpeedRate(CQEgEPpejq.getVar().getFloat(0));
		sq_CreateDrawOnlyObject(CQEgEPpejq, "passiveobject/changqing_751675335_new/atswordman/animation/atshadowpuppet/summon_new_floor.ani", 2, true);
		break;
	case 11:
		setCurrentAnimationFromCutomIndex(CQEgEPpejq, 202);
		CQEgEPpejq.getCurrentAnimation().setSpeedRate(CQEgEPpejq.getVar().getFloat(0));
		CQEgEPpejq.getVar("pos").push_vector(CQEgEPpejq.getXPos());
		CQEgEPpejq.getVar("pos").push_vector(sq_GetDistancePos(CQEgEPpejq.getXPos(), CQEgEPpejq.getDirection(), -300));
		break;
	}
}


function ChangQingATSwordmanFun3ShadowPuppet(CQLOjmXamUH)
{
	local CQlyGswmDFbQK = CQLOjmXamUH.getState();
	switch(CQlyGswmDFbQK)
	{
	case 10:
		if(CQLOjmXamUH.isMyControlObject())
			CQLOjmXamUH.addSetStatePacket(CQlyGswmDFbQK + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQLOjmXamUH.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQLOjmXamUH);
		break;
	}
}


function ChangQingATSwordmanFun7ShadowPuppet(CQInnCjhzf)
{
	local CQ6jMdMHEbe = CQInnCjhzf.getState();
	switch(CQ6jMdMHEbe)
	{
	case 11:
		local CQe5unAoMS53G = CQInnCjhzf.getCurrentAnimation();
		local CQXXfEegr9 = CQe5unAoMS53G.getCurrentTime();
		local CQxAyLkMKcRC = CQe5unAoMS53G.getDelaySum(false);
		sq_setCurrentAxisPos(CQInnCjhzf, 0, sq_GetUniformVelocity(CQInnCjhzf.getVar("pos").get_vector(0), CQInnCjhzf.getVar("pos").get_vector(1), CQXXfEegr9, CQxAyLkMKcRC));
		break;
	}
}


function ChangQingATSwordmanFun6ShadowPuppet(CQPud8HDgPAFA7, CQ9UAvivP7x, CQtkciYd5wLeS, CQB6CJ7Vus)
{
	local CQvCe5KWC5Mh = CQPud8HDgPAFA7.getState();
    switch(CQvCe5KWC5Mh)
    {
    case 11:
		if(!CQ9UAvivP7x.isObjectType(17)) return 0;
		if(!sq_IsFixture(CQ9UAvivP7x))
			CNSquirrelAppendage.sq_AppendAppendage(CQ9UAvivP7x, CQPud8HDgPAFA7, SKILL_SHADOWPUPPET, false, "character/atswordman/2_darktempler/shadowpuppet/ap_shadowpuppet.nut", true);				 
		break;
    }
    return 0;
}
