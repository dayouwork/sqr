
function checkExecutableSkill_DoubleShot(CQPiaOAmLJPE3c)
{
	if (!CQPiaOAmLJPE3c) return false;
	local CQ9mk8e3hhl = CQPiaOAmLJPE3c.sq_IsUseSkill(SKILL_DOUBLESHOT);
	
	if (CQ9mk8e3hhl)
	{
		CQPiaOAmLJPE3c.getVar("deepDuskUse").setBool(0, false);
		CQPiaOAmLJPE3c.sq_IntVectClear();
		CQPiaOAmLJPE3c.sq_IntVectPush(CQPiaOAmLJPE3c.getState() == 38 ? 1:0);
		CQPiaOAmLJPE3c.sq_AddSetStatePacket(STATE_DOUBLESHOT, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DoubleShot(CQtTJvkHAUKvL)
{
	if (!CQtTJvkHAUKvL) return false;
	return true;
}

function onSetState_DoubleShot(CQBlmo1U6F, CQv81JDgmRN6, CQDBi6WMByWVGx, CQRFRx7izS6)
{
	if(!CQBlmo1U6F) return;
	local CQipDyKvE9aaH = CQBlmo1U6F.sq_GetVectorData(CQDBi6WMByWVGx, 0);
	CQBlmo1U6F.setSkillSubState(CQipDyKvE9aaH);
	local CQHQRGodfWhI = sq_GetSkillLevel(CQBlmo1U6F, SKILL_DOUBLESHOT);

	CQBlmo1U6F.sq_StopMove();
	switch(CQipDyKvE9aaH)
	{
	case 0:
		CQBlmo1U6F.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DOUBLESHOT_BODY_CHARGING);
		Body5Blade(CQBlmo1U6F, "DOUBLESHOT_BODY_CHARGING");
		break;
	case 1:
		CQBlmo1U6F.sq_PlaySound("DOUBLESHOT");
		CQBlmo1U6F.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DOUBLESHOT_BODY);
		Body5Blade(CQBlmo1U6F, "DOUBLESHOT_BODY");
		CQBlmo1U6F.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_BLADEDOUBLESHOT);
		CQBlmo1U6F.sq_SetCurrentAttackBonusRate(CQBlmo1U6F.sq_GetBonusRateWithPassive(SKILL_DOUBLESHOT, STATE_DOUBLESHOT, 0,1.0));
		CQBlmo1U6F.getVar("aniSpeedRate").setFloat(0, 0.0);
		changQingSetAnimationATSwordman(CQBlmo1U6F, "extraRate");
		local CQjxS3vSrXDtau = sq_AddDrawOnlyAniFromParent(CQBlmo1U6F, "character/swordman/effect/animation/atdoubleshot/slashback_00.ani", 0, -1, 0);
		sq_moveWithParent(CQBlmo1U6F, CQjxS3vSrXDtau);
		changQingSetFloatSizeATSwordman(CQjxS3vSrXDtau, CQBlmo1U6F.getVar("aniSpeedRate").getFloat(0));
		CQjxS3vSrXDtau = sq_AddDrawOnlyAniFromParent(CQBlmo1U6F, "character/swordman/effect/animation/atdoubleshot/slashfront_00.ani", 0, 0, 0);
		sq_moveWithParent(CQBlmo1U6F, CQjxS3vSrXDtau);
		changQingSetFloatSizeATSwordman(CQjxS3vSrXDtau, CQBlmo1U6F.getVar("aniSpeedRate").getFloat(0));
		if(CQBlmo1U6F.sq_GetInputDirection(0) == CQBlmo1U6F.getDirection())
		{
			CQBlmo1U6F.sq_SetStaticMoveInfo(0, 1600, 1600, false);	
			CQBlmo1U6F.sq_SetMoveDirection(CQBlmo1U6F.getDirection(), ENUM_DIRECTION_NEUTRAL);
		}
		break;
	}
	CQBlmo1U6F.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DoubleShot(CQEdYl8WJ7c)
{
	if(!CQEdYl8WJ7c) return;
	if(!CQEdYl8WJ7c.isMyControlObject()) return;
	local CQ4MVWLxveXTs = CQEdYl8WJ7c.getSkillSubState();
	switch(CQ4MVWLxveXTs)
	{
	case 1:
		CQEdYl8WJ7c.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQEdYl8WJ7c.sq_IntVectClear();
		CQEdYl8WJ7c.sq_IntVectPush(CQ4MVWLxveXTs + 1);
		CQEdYl8WJ7c.sq_AddSetStatePacket(STATE_DOUBLESHOT, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_DoubleShot(CQQHWSqCOL, CQLa81gIjk2M)
{
	if (!CQQHWSqCOL) return false;
	local CQleIkNwuquJoy = sq_GetSkillLevel(CQQHWSqCOL, SKILL_DOUBLESHOT);
	local CQIc7wP6CJd = CQQHWSqCOL.getSkillSubState();
	switch(CQLa81gIjk2M)
	{
	case 400:
		break;
	case 402:
		CQQHWSqCOL.resetHitObjectList();
		CQQHWSqCOL.sq_StopMove();
		break;
	}
	return true;
}

function onProcCon_DoubleShot(CQ7fIPwLqhOyE)
{
	if(!CQ7fIPwLqhOyE) return;
	
}

