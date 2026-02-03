
function checkExecutableSkill_Brandish(CQDY7fCHq)
{
	if (!CQDY7fCHq) return false;
	local CQRRIUemNzJ = CQDY7fCHq.sq_IsUseSkill(SKILL_BRANDISH);
	
	if (CQRRIUemNzJ)
	{
		CQDY7fCHq.sq_IntVectClear();
		CQDY7fCHq.sq_IntVectPush(0);
		CQDY7fCHq.sq_AddSetStatePacket(STATE_BRANDISH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Brandish(CQi2TETg)
{
	if (!CQi2TETg) return false;
	return true;
}

function onSetState_Brandish(CQ1KKZ2MJZ, CQUIT8D, CQHWKvWvr, CQjvqold33E)
{
	if(!CQ1KKZ2MJZ) return;
	local CQEg2JKS = CQ1KKZ2MJZ.sq_GetVectorData(CQHWKvWvr, 0);
	CQ1KKZ2MJZ.setSkillSubState(CQEg2JKS);
	local CQL3o6o = sq_GetSkillLevel(CQ1KKZ2MJZ, SKILL_BRANDISH);

	CQ1KKZ2MJZ.sq_StopMove();
	switch(CQEg2JKS)
	{
	case 0:
		CQ1KKZ2MJZ.sq_PlaySound("DL_BRANDISH");
		
		CQ1KKZ2MJZ.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BRANDISH][0]);
		CQ1KKZ2MJZ.sq_SetStaticSpeedInfo(0, 0, 0, 1000, 0.0, 0.0);
		local CQlLgcv9k = CQ1KKZ2MJZ.sq_GetDelaySum();
		CQ1KKZ2MJZ.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		local CQIOFy8CibZ = CQ1KKZ2MJZ.sq_GetDelaySum();
		local CQ7tvGLO = CQlLgcv9k.tofloat()/CQIOFy8CibZ.tofloat();
		
		CQ1KKZ2MJZ.sq_SetCurrentAttackInfo(ATK_9_BRANDISH_FIRST);
		CQ1KKZ2MJZ.sq_SetCurrentAttackBonusRate(CQ1KKZ2MJZ.sq_GetBonusRateWithPassive(SKILL_BRANDISH, STATE_BRANDISH, 0,1.0));
		
		local CQrnD4EzQB = sq_GetCurrentAttackInfo(CQ1KKZ2MJZ);
		local CQXjvlh = sq_GetAttackInfoHitDelayRateDamager(CQrnD4EzQB);
		local CQx5BWNL = CQ1KKZ2MJZ.sq_GetIntData(SKILL_BRANDISH, 1)*0.01;
		
		sq_SetAttackInfoHitDelayRateDamager(CQrnD4EzQB, CQXjvlh*CQx5BWNL);
		
		sq_AddDrawOnlyAniFromParent(CQ1KKZ2MJZ, "character/demoniclancer/effect/animation/brandish/brandish_slash02.ani", 0 , -1,0).getCurrentAnimation().setSpeedRate(100.0*CQ7tvGLO);
		break;
	case 1:
		CQ1KKZ2MJZ.sq_PlaySound("DL_BRANDISH_02");
		
		CQ1KKZ2MJZ.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BRANDISH][1]);
		CQ1KKZ2MJZ.sq_SetCurrentAttackInfo(ATK_9_BRANDISH_SECOND);
		CQ1KKZ2MJZ.sq_SetCurrentAttackBonusRate(CQ1KKZ2MJZ.sq_GetBonusRateWithPassive(SKILL_BRANDISH, STATE_BRANDISH, 2,1.0));
		
		local CQrnD4EzQB = sq_GetCurrentAttackInfo(CQ1KKZ2MJZ);
		local CQXjvlh = sq_GetAttackInfoHitDelayRateDamager(CQrnD4EzQB);
		local CQx5BWNL = CQ1KKZ2MJZ.sq_GetIntData(SKILL_BRANDISH, 3)*0.01;
		sq_SetAttackInfoHitDelayRateDamager(CQrnD4EzQB, CQXjvlh*CQx5BWNL);
		CQ1KKZ2MJZ.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		break;
	}
	if(CQ1KKZ2MJZ.sq_GetInputDirection(0) == CQ1KKZ2MJZ.getDirection())
	{
		CQ1KKZ2MJZ.sq_SetStaticMoveInfo(0, 300, 300, true, 200, true);
		CQ1KKZ2MJZ.sq_SetMoveDirection(CQ1KKZ2MJZ.getDirection(), ENUM_DIRECTION_NEUTRAL);
	}
}

function onEndCurrentAni_Brandish(CQBizwMpLZb)
{
	if(!CQBizwMpLZb) return;
	if(!CQBizwMpLZb.isMyControlObject()) return;
	local CQvmZPyU = CQBizwMpLZb.getSkillSubState();
	switch(CQvmZPyU)
	{
	case 1:
		CQBizwMpLZb.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQBizwMpLZb.sq_IntVectClear();
		CQBizwMpLZb.sq_IntVectPush(CQvmZPyU + 1);
		CQBizwMpLZb.sq_AddSetStatePacket(STATE_BRANDISH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_Brandish(CQDTzNxgAE, CQR7Lg5)
{
	if (!CQDTzNxgAE) return false;
	local CQiVQqJuo = sq_GetSkillLevel(CQDTzNxgAE, SKILL_BRANDISH);
	switch(CQR7Lg5)
	{
	case 401:
		
		return true;
	case 402:
	case 404:
		CQDTzNxgAE.sq_StopMove();
		if(CQDTzNxgAE.isMyControlObject()) sq_SetMyShake(CQDTzNxgAE, 4, 50);
		return true;
	}
	return true;
}

function onProcCon_Brandish(CQ1D4siRBoR)
{
	if(!CQ1D4siRBoR) return;
	local CQUoECYN = CQ1D4siRBoR.getSkillSubState();
	
	ForceUse_ImpactSmash(CQ1D4siRBoR, SKILL_DEMONICLANCERSMASH, [10, 12], STATE_DEMONICLANCERSMASH);
	
}
