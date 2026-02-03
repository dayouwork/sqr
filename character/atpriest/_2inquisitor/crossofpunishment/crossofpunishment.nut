
function checkExecutableSkill_CrossOfPunishment(CQaQpy7xd)
{
	if (!CQaQpy7xd) return false;
	local CQ5zgFK7e6v = CQaQpy7xd.sq_IsUseSkill(SKILL_CROSSOFPUNISHMENT);
	
	if (CQ5zgFK7e6v)
	{
		CQaQpy7xd.sq_IntVectClear();
		CQaQpy7xd.sq_IntVectPush(0);
		CQaQpy7xd.sq_AddSetStatePacket(STATE_CROSSOFPUNISHMENT, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_CrossOfPunishment(CQw9F3oO)
{
	if (!CQw9F3oO) return false;
	return true;
}

function onEndState_CrossOfPunishment(CQZNblbwvK, CQzGNr9TOj4g)
{
	if(!CQZNblbwvK) return;
	if(CQzGNr9TOj4g != STATE_CROSSOFPUNISHMENT)
		HolyFlameEnergyUse(CQZNblbwvK);
}

function onAttack_CrossOfPunishment(CQOEbSOL4, CQ8eBMQEuHf, CQrctjhk, CQCf9wN3k)
{
	if(!CQOEbSOL4 || CQCf9wN3k)	return false;
	if(!IsOnHolyFlame(CQOEbSOL4)) 	return false;
	local CQc1POPGDDK = CQOEbSOL4.getSkillSubState();
	local CQyJzBwU8f = CQOEbSOL4.sq_GetBonusRateWithPassive(SKILL_CROSSOFPUNISHMENT, STATE_CROSSOFPUNISHMENT, 0 + CQc1POPGDDK,1.0);
	Attack_HolyFlameAdd(CQOEbSOL4, CQ8eBMQEuHf, CQrctjhk, CQCf9wN3k, CQyJzBwU8f);		
	return true;
}

function onEndCurrentAni_CrossOfPunishment(CQNsZg4gEtNb)
{
	if(!CQNsZg4gEtNb) return;
	if(!CQNsZg4gEtNb.isMyControlObject()) return;
	local CQbrzmGNM = CQNsZg4gEtNb.getSkillSubState();
	switch(CQbrzmGNM)
	{
	case 1:
		CQNsZg4gEtNb.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQNsZg4gEtNb.sq_IntVectClear();
		CQNsZg4gEtNb.sq_IntVectPush(CQbrzmGNM + 1);
		CQNsZg4gEtNb.sq_AddSetStatePacket(STATE_CROSSOFPUNISHMENT, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_CrossOfPunishment(CQr4RXINt)
{
	if(!CQr4RXINt) return;
	local CQ4HcwGYA2gU = CQr4RXINt.getSkillSubState();
	switch(CQ4HcwGYA2gU)
	{
	case 0:
		if(CQr4RXINt.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQr4RXINt.getDirection()))
			CQr4RXINt.sq_StopMove();
		break;
	}
}

function onChangeSkillEffect_CrossOfPunishment(CQog4d6dgZ, CQ23EnJAt6Ds, CQmLjpUW5)
{
	if(!CQog4d6dgZ) return;
	if(CQ23EnJAt6Ds != SKILL_CROSSOFPUNISHMENT) return;
	local CQJOHLfxUKX = CQmLjpUW5.readDword();
	
}

function onKeyFrameFlag_CrossOfPunishment(CQktU8CX, CQanGYsITm)
{
	if (!CQktU8CX) return false;
	local CQ5jnimwoHu9 = sq_GetSkillLevel(CQktU8CX, SKILL_CROSSOFPUNISHMENT);
	switch(CQanGYsITm)
	{
	case 401:	
		local CQw5MJg59 = IsOnHolyFlame(CQktU8CX) ? "character/priest/effect/animation/atcrossofpunishment/crossofpunishment_a_holyflame_smoke.ani":
		"character/priest/effect/animation/atcrossofpunishment/crossofpunishment_a_basic_slash02.ani";
		sq_AddDrawOnlyAniFromParent(CQktU8CX, CQw5MJg59, 0 ,0 ,0);
		CQktU8CX.sq_PlaySound(IsOnHolyFlame(CQktU8CX) ? "CROSS_PUNISHMENT_01_FLAME":"CROSS_PUNISHMENT_01");
		return true;
	case 400:	
		if(IsOnHolyFlame(CQktU8CX))
			sq_AddDrawOnlyAniFromParent(CQktU8CX, "character/priest/effect/animation/atcrossofpunishment/crossofpunishment_b_holyflame_backeff02.ani", 0 , -1,0);
		return true;
	case 403:	
		if(IsOnHolyFlame(CQktU8CX))
			sq_AddDrawOnlyAniFromParent(CQktU8CX, "character/priest/effect/animation/atcrossofpunishment/crossofpunishment_b_holyflame_smoke.ani", 0 ,0 ,0);
		else 
			sq_AddDrawOnlyAniFromParent(CQktU8CX, "character/priest/effect/animation/atcrossofpunishment/crossofpunishment_b_basic_slash02.ani", 0 ,0 ,0);
		
		CQktU8CX.sq_PlaySound(IsOnHolyFlame(CQktU8CX) ? "CROSS_PUNISHMENT_02_FLAME":"CROSS_PUNISHMENT_02");
		return true;
	case 406:	
		if(IsOnHolyFlame(CQktU8CX))
			sq_AddDrawOnlyAniFromParent(CQktU8CX, "character/priest/effect/animation/atcrossofpunishment/crossofpunishment_b_holyflame_endfire01.ani", 0 ,0 ,0);
		return true;
	}
	return true;
}

function onProcCon_CrossOfPunishment(CQZXu5DKwuO)
{
	if(!CQZXu5DKwuO) return;
	onForceUse_HolyFlame(CQZXu5DKwuO);
}









