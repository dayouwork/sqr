
function checkExecutableSkill_AtSpeedSlash(CQJnAX5zsqg)
{
	if (!CQJnAX5zsqg) return false;
	local CQkjcdH62JD4Q = CQJnAX5zsqg.sq_IsUseSkill(SKILL_ATSPEEDSLASH);
	
	if (CQkjcdH62JD4Q)
	{
		CQJnAX5zsqg.sq_AddSetStatePacket(STATE_ATSPEEDSLASH, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_AtSpeedSlash(CQa5CnuIth)
{
	if (!CQa5CnuIth) return false;
	return true;
}

function onSetState_AtSpeedSlash(CQ5XepdwZUZD, CQwA6LXkjFqpnN, CQZue8aKSR1, CQzU6WUE7yuYU)
{
	if(!CQ5XepdwZUZD) return;
	local CQOksDRUqS = sq_GetSkillLevel(CQ5XepdwZUZD, SKILL_ATSPEEDSLASH);

	CQ5XepdwZUZD.sq_StopMove();
	CQ5XepdwZUZD.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SPEEDSLASH);
	ChangQingMagicSword(CQ5XepdwZUZD, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_SPEEDSLASH]);
	CQ5XepdwZUZD.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SPEEDSLASH);
	CQ5XepdwZUZD.sq_SetCurrentAttackBonusRate(CQ5XepdwZUZD.sq_GetBonusRateWithPassive(SKILL_ATSPEEDSLASH, STATE_ATSPEEDSLASH, 0,1.0));
	local CQVTk1V2B9I4kk = sq_GetCurrentAttackInfo(CQ5XepdwZUZD);
	sq_SetCurrentAttackeDamageAct(CQVTk1V2B9I4kk, 1);
	sq_SetAttackInfoHitDelayRateDamager(CQVTk1V2B9I4kk, sq_GetIntData(CQ5XepdwZUZD, SKILL_ATSPEEDSLASH, 2)*0.01);
	
	CQ5XepdwZUZD.getVar("posEx").setBool(0, false);
	CQ5XepdwZUZD.getVar("pos").clear_vector();
	CQ5XepdwZUZD.getVar("pos").push_vector(CQ5XepdwZUZD.getXPos());
	CQ5XepdwZUZD.getVar("pos").push_vector(sq_GetDistancePos(CQ5XepdwZUZD.getXPos(), CQ5XepdwZUZD.getDirection(), sq_GetLevelData(CQ5XepdwZUZD, SKILL_ATSPEEDSLASH, 1, CQOksDRUqS)));
	CQ5XepdwZUZD.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_AtSpeedSlash(CQY7JkrGzWk)
{
	if(!CQY7JkrGzWk) return;
	if(!CQY7JkrGzWk.isMyControlObject()) return;
	CQY7JkrGzWk.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onProc_AtSpeedSlash(CQSVmeTnEXHBT)
{
	if(!CQSVmeTnEXHBT) return;
	if(CQSVmeTnEXHBT.getVar("posEx").getBool(0)) return;
	
	local CQfD2P2Rf7 = sq_GetCurrentAnimation(CQSVmeTnEXHBT);
	local CQupiNDNrwVs = CQfD2P2Rf7.getDelaySum(0, 4);
	local CQMQ1hWu3LeWgh = sq_GetAccel(CQSVmeTnEXHBT.getVar("pos").get_vector(0), CQSVmeTnEXHBT.getVar("pos").get_vector(1), CQSVmeTnEXHBT.sq_GetStateTimer(), CQupiNDNrwVs, true);
	if(CQSVmeTnEXHBT.isMovablePos(CQMQ1hWu3LeWgh, CQSVmeTnEXHBT.getYPos()))
		sq_setCurrentAxisPos(CQSVmeTnEXHBT, 0, CQMQ1hWu3LeWgh);
	
}

function onChangeSkillEffect_AtSpeedSlash(CQnziqlYbk4, CQG9RIK9Pqpk3, CQhNDVoAkH)
{
	if(!CQnziqlYbk4) return;
	if(CQG9RIK9Pqpk3 != CQnziqlYbk4.getCurrentSkillIndex()) return;
	sq_SetAnimationCurrentTimeByFrame(CQnziqlYbk4.getCurrentAnimation(), 3, true);
	CQnziqlYbk4.getVar("posEx").setBool(0, true);
}

function onProcCon_AtSpeedSlash(CQpGYfbrihAB)
{
	if(!CQpGYfbrihAB) return;
	useDrawSwordSkillCount(CQpGYfbrihAB, CQpGYfbrihAB.getCurrentSkillIndex());	
	CQpGYfbrihAB.setSkillCommandEnable(SKILL_ATSPEEDSLASH, true);
	if(CQpGYfbrihAB.sq_IsEnterSkill(SKILL_ATSPEEDSLASH) != -1 && sq_GetCurrentFrameIndex(CQpGYfbrihAB) < 4)
	{
		sq_BinaryStartWrite();
		sq_SendChangeSkillEffectPacket(CQpGYfbrihAB, SKILL_ATSPEEDSLASH);
	}
}

