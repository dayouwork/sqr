
function checkExecutableSkill_BurnLocust(CQkPrXK)
{
	if (!CQkPrXK) return false;
	local CQay79oFX = CQkPrXK.sq_IsUseSkill(SKILL_BURNLOCUST);
	
	if (CQay79oFX)
	{
		CQkPrXK.sq_IntVectClear();
		CQkPrXK.sq_IntVectPush(0);
		CQkPrXK.sq_AddSetStatePacket(STATE_BURNLOCUST, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BurnLocust(CQ5nIbvukrT)
{
	if (!CQ5nIbvukrT) return false;
	return true;
}

function onSetState_BurnLocust(CQwjlo8f, CQZ5KKIB8T, CQ8Xq7qAQ, CQWA3cgcMKr)
{
	if(!CQwjlo8f) return;
	local CQVuquB8 = CQwjlo8f.sq_GetVectorData(CQ8Xq7qAQ, 0);
	CQwjlo8f.setSkillSubState(CQVuquB8);
	local CQYU3HOXao = sq_GetSkillLevel(CQwjlo8f, SKILL_BURNLOCUST);

	CQwjlo8f.sq_StopMove();
	CQwjlo8f.sq_ZStop();
	switch(CQVuquB8)
	{
	case 0:
		CQwjlo8f.sq_PlaySound("DL_BURN_LOCUST_01");
		CQwjlo8f.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BURNLOCUST][0]);
		CQwjlo8f.sq_SetCurrentAttackInfo(ATK_9_BURNLOCUST);
		CQwjlo8f.sq_SetCurrentAttackBonusRate(CQwjlo8f.sq_GetBonusRateWithPassive(SKILL_BURNLOCUST, STATE_BURNLOCUST, 0,1.0));
		break;
	case 1:
		CQwjlo8f.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BURNLOCUST][1]);	
		CQwjlo8f.sq_SetCurrentAttackInfo(ATK_9_BURNLOCUSTPUSH);
		CQwjlo8f.sq_SetCurrentAttackBonusRate(CQwjlo8f.sq_GetBonusRateWithPassive(SKILL_BURNLOCUST, STATE_BURNLOCUST, 1,1.0));
		
		break;
	case 2:
		CQwjlo8f.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BURNLOCUST][2]);
		break;
	case 3:
		CQwjlo8f.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BURNLOCUST][3]);
		CQwjlo8f.sq_SetCurrentAttackInfo(ATK_9_BURNLOCUSTJUMPATTACK);
		CQwjlo8f.sq_SetCurrentAttackBonusRate(CQwjlo8f.sq_GetBonusRateWithPassive(SKILL_BURNLOCUST, STATE_BURNLOCUST, 2,1.0));
		
		local CQSTo4w = sq_GetCurrentAnimation(CQwjlo8f).getDelaySum(false);
		local CQf7gz4lW = sq_GetIntData(CQwjlo8f, SKILL_BURNLOCUST, 6);
		CQwjlo8f.setTimeEvent(0, CQf7gz4lW, CQSTo4w/CQf7gz4lW, false);
		break;
	}
	CQwjlo8f.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onTimeEvent_BurnLocust(CQyVFWG54u, CQNBbDy, CQbFN2xqA)
{
	if(!CQyVFWG54u) return false;
	switch(CQNBbDy)
	{
	case 0:
		CQyVFWG54u.resetHitObjectList();
		break;
	}
	return false;
}

function onEndCurrentAni_BurnLocust(CQFpvk54TtM)
{
	if(!CQFpvk54TtM) return;
	if(!CQFpvk54TtM.isMyControlObject()) return;
	local CQgQBeHJ = CQFpvk54TtM.getSkillSubState();
	switch(CQgQBeHJ)
	{
	case 0:
		CQFpvk54TtM.sq_IntVectClear();
		CQFpvk54TtM.sq_IntVectPush(CQFpvk54TtM.sq_GetInputDirection(1) == 2 ? 2:1);
		CQFpvk54TtM.sq_AddSetStatePacket(STATE_BURNLOCUST, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 3:
		CQFpvk54TtM.sq_IntVectClear();
		CQFpvk54TtM.sq_IntVectPush(1);
		CQFpvk54TtM.sq_IntVectPush(0);
		CQFpvk54TtM.sq_IntVectPush(0);
		CQFpvk54TtM.sq_AddSetStatePacket(STATE_JUMP, STATE_PRIORITY_USER, true);
		break;
	case 1:
		CQFpvk54TtM.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQFpvk54TtM.sq_IntVectClear();
		CQFpvk54TtM.sq_IntVectPush(CQgQBeHJ + 1);
		CQFpvk54TtM.sq_AddSetStatePacket(STATE_BURNLOCUST, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_BurnLocust(CQoztAnoBz)
{
	if(!CQoztAnoBz) return;
	local CQ299dd = CQoztAnoBz.getSkillSubState();
	switch(CQ299dd)
	{
	case 3:
		local CQmNOnX1H = sq_GetCurrentAnimation(CQoztAnoBz).getDelaySum(false);
		local CQJGzEsDdTG = CQoztAnoBz.sq_GetStateTimer();
		local CQkEZLmb = sq_GetUniformVelocity(0, 160, CQJGzEsDdTG, CQmNOnX1H > 150 ? 150:CQmNOnX1H);
		sq_setCurrentAxisPos(CQoztAnoBz, 2, CQkEZLmb);
		break;
	}
}

function onKeyFrameFlag_BurnLocust(CQaww8Rf2K, CQ5xZYS)
{
	if (!CQaww8Rf2K) return false;
	local CQwfQirtZ = sq_GetSkillLevel(CQaww8Rf2K, SKILL_BURNLOCUST);
	local CQO14JTcjMo = CQaww8Rf2K.getSkillSubState();
	switch(CQ5xZYS)
	{
	case 400:
		if(CQO14JTcjMo == 3)	
		{
			sq_AddDrawOnlyAniFromParent(CQaww8Rf2K, "character/demoniclancer/effect/animation/burnlocust/burnlocustairfloor_01.ani", 0 ,0 ,0);
			sq_AddDrawOnlyAniFromParent(CQaww8Rf2K, "character/demoniclancer/effect/animation/burnlocust/burnlocustairback_00.ani", 0 , -1,0);
			sq_AddDrawOnlyAniFromParent(CQaww8Rf2K, "character/demoniclancer/effect/animation/burnlocust/burnlocustairfront_02.ani", 0 ,0 ,0);
			if(CQaww8Rf2K.isMyControlObject())	sq_SetMyShake(CQaww8Rf2K, 5, 150);
		}
		break;
	case 401:
		local CQ8JE528Sg = sq_GetCurrentAnimation(CQaww8Rf2K).getDelaySum(1, 4);
		local CQWsjxD = sq_GetIntData(CQaww8Rf2K, SKILL_BURNLOCUST, 7);
		CQaww8Rf2K.setTimeEvent(0, CQWsjxD, CQ8JE528Sg/CQWsjxD, false);
		
		if(CQaww8Rf2K.isMyControlObject())	sq_SetMyShake(CQaww8Rf2K, 9, 250);
		break;
	}
	return true;
}
