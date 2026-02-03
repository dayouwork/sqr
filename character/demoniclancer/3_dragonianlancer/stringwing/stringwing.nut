
function checkExecutableSkill_StringWing(CQYbrveKm)
{
	if (!CQYbrveKm) return false;
	local CQSh7okQDoj = CQYbrveKm.sq_IsUseSkill(SKILL_STRINGWING);
	
	if (CQSh7okQDoj)
	{
		CQYbrveKm.sq_IntVectClear();
		CQYbrveKm.sq_IntVectPush(0);
		CQYbrveKm.sq_AddSetStatePacket(STATE_STRINGWING, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_StringWing(CQf4sJHj)
{
	if (!CQf4sJHj) return false;
	return true;
}

function onSetState_StringWing(CQuZT6u2Eb, CQMPKcc, CQnyTy6Uc, CQGnJGJRKY3)
{
	if(!CQuZT6u2Eb) return;
	local CQhjm4iF = CQuZT6u2Eb.sq_GetVectorData(CQnyTy6Uc, 0);
	CQuZT6u2Eb.setSkillSubState(CQhjm4iF);
	local CQp52lfuP7 = sq_GetSkillLevel(CQuZT6u2Eb, SKILL_STRINGWING);

	CQuZT6u2Eb.sq_StopMove();
	switch(CQhjm4iF)
	{
	case 0:
		CQuZT6u2Eb.sq_SetCurrentAnimation(ANI_9_STRINGWINGREADYBODY);
		break;
	case 1:
		CQuZT6u2Eb.sq_SetCurrentAnimation(ANI_9_STRINGWINGADD_BODY);
		CQuZT6u2Eb.sq_SetCurrentAttackInfo(ATK_9_STRINGWINGATTACK);
		CQuZT6u2Eb.sq_SetCurrentAttackBonusRate(CQuZT6u2Eb.sq_GetBonusRateWithPassive(SKILL_STRINGWING, STATE_STRINGWING, 1,1.0));
		break;
	case 2:		
		CQuZT6u2Eb.sq_SetCurrentAnimation(ANI_9_STRINGWINGDASHBODY);
		CQuZT6u2Eb.sq_SetCurrentAttackInfo(ATK_9_STRINGWINGDASH);
		CQuZT6u2Eb.sq_SetCurrentAttackBonusRate(CQuZT6u2Eb.sq_GetBonusRateWithPassive(SKILL_STRINGWING, STATE_STRINGWING, 1,1.0));
		break;
	}
	CQuZT6u2Eb.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_StringWing(CQ36oWV)
{
	if(!CQ36oWV) return;
	if(!CQ36oWV.isMyControlObject()) return;
	local CQqCgDIBn = CQ36oWV.getSkillSubState();
	switch(CQqCgDIBn)
	{
	case 1:
		CQ36oWV.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ36oWV.sq_IntVectClear();
		CQ36oWV.sq_IntVectPush(CQqCgDIBn + 1);
		CQ36oWV.sq_AddSetStatePacket(STATE_STRINGWING, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_StringWing(CQKDD1qAC5J, CQTovkgc)
{
	if (!CQKDD1qAC5J) return false;
	local CQsqDwB8oE = sq_GetSkillLevel(CQKDD1qAC5J, SKILL_STRINGWING);
	switch(CQTovkgc)
	{
	case 403:
		if(CQKDD1qAC5J.isMyControlObject())	sq_SetMyShake(CQKDD1qAC5J, 4, 300);
		return true;
	}
	return true;
}

