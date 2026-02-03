
function checkExecutableSkill_AtUpperSlash(CQ3EVU9zVizHN2)
{
	if (!CQ3EVU9zVizHN2) return false;
	local CQqwWEZXQFL = CQ3EVU9zVizHN2.sq_IsUseSkill(SKILL_ATUPPERSLASH);
	
	if (CQqwWEZXQFL)
	{
		CQ3EVU9zVizHN2.sq_IntVectClear();
		CQ3EVU9zVizHN2.sq_IntVectPush(0);
		CQ3EVU9zVizHN2.sq_AddSetStatePacket(STATE_ATUPPERSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_AtUpperSlash(CQKx8ZEsFfmW1)
{
	if (!CQKx8ZEsFfmW1) return false;
	return true;
}

function onSetState_AtUpperSlash(CQTdW9hQxy, CQsM7vN5aVtk, CQ6HIoPJ1987VM, CQealKwpWrs)
{
	if(!CQTdW9hQxy) return;
	local CQXeL6jjLXj1D = CQTdW9hQxy.sq_GetVectorData(CQ6HIoPJ1987VM, 0);
	CQTdW9hQxy.setSkillSubState(CQXeL6jjLXj1D);
	local CQxrqcM2h7 = sq_GetSkillLevel(CQTdW9hQxy, SKILL_ATUPPERSLASH);

	CQTdW9hQxy.sq_StopMove();
	switch(CQXeL6jjLXj1D)
	{
	case 0:
		CQTdW9hQxy.sq_SetCurrentAnimation(ATSWORDMAN_ANI_UPPERSLASH1);
		ChangQingMagicSword(CQTdW9hQxy, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_UPPERSLASH1]);
		CQTdW9hQxy.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_UPPERSLASH1);
		CQTdW9hQxy.sq_SetCurrentAttackBonusRate(CQTdW9hQxy.sq_GetBonusRateWithPassive(SKILL_ATUPPERSLASH, STATE_ATUPPERSLASH, 0,1.0));
		CQTdW9hQxy.sq_SetMoveDirection(CQTdW9hQxy.getDirection(), ENUM_DIRECTION_NEUTRAL);
		CQTdW9hQxy.sq_SetStaticMoveInfo(0, 400, 0, false);
		break;
	case 1:
		CQTdW9hQxy.sq_SetCurrentAnimation(ATSWORDMAN_ANI_UPPERSLASH2);
		ChangQingMagicSword(CQTdW9hQxy, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_UPPERSLASH2]);
		CQTdW9hQxy.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_UPPERSLASH2);
		CQTdW9hQxy.sq_SetCurrentAttackBonusRate(CQTdW9hQxy.sq_GetBonusRateWithPassive(SKILL_ATUPPERSLASH, STATE_ATUPPERSLASH, 1,1.0));
		break;
	}
	CQTdW9hQxy.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onTimeEvent_AtUpperSlash(CQPv3uuoAwYO, CQVgpGcn6LC, CQY3346Rmkwm)
{
	if(!CQPv3uuoAwYO) return false;
	CQPv3uuoAwYO.resetHitObjectList();
	return false;
}

function onEndCurrentAni_AtUpperSlash(CQSLplJDBq3lP1)
{
	if(!CQSLplJDBq3lP1) return;
	if(!CQSLplJDBq3lP1.isMyControlObject()) return;
	local CQfOgWiylHi = CQSLplJDBq3lP1.getSkillSubState();
	switch(CQfOgWiylHi)
	{
	case 1:
		CQSLplJDBq3lP1.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQSLplJDBq3lP1.sq_IntVectClear();
		CQSLplJDBq3lP1.sq_IntVectPush(CQfOgWiylHi + 1);
		CQSLplJDBq3lP1.sq_AddSetStatePacket(STATE_ATUPPERSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_AtUpperSlash(CQutFDYYGhf1A, CQMbb1CVdi)
{
	if (!CQutFDYYGhf1A) return false;
	local CQnhNksPeFlP = sq_GetSkillLevel(CQutFDYYGhf1A, SKILL_ATUPPERSLASH);
	local CQG4yemr2fJusM = CQutFDYYGhf1A.getSkillSubState();
	switch(CQMbb1CVdi)
	{
	case 401:	
		local CQhZ9PR7vyn = sq_GetIntData(CQutFDYYGhf1A, SKILL_ATUPPERSLASH, 3) - 1;
		CQutFDYYGhf1A.setTimeEvent(0, sq_GetCurrentAnimation(CQutFDYYGhf1A).getDelaySum(1, 5)/CQhZ9PR7vyn, CQhZ9PR7vyn, true);
		break;
	}
	return true;
}

function onProcCon_AtUpperSlash(CQpPtNBZOVNzr)
{
	if(!CQpPtNBZOVNzr) return;
	useDrawSwordSkillCount(CQpPtNBZOVNzr, CQpPtNBZOVNzr.getCurrentSkillIndex());	
}

