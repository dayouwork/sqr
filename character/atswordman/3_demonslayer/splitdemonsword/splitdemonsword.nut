
function checkExecutableSkill_SplitDemonSword(CQ7hsbwZGoQ6v)
{
	if (!CQ7hsbwZGoQ6v) return false;
	local CQr4TojsdM = CQ7hsbwZGoQ6v.sq_IsUseSkill(SKILL_SPLITDEMONSWORD);
	
	if (CQr4TojsdM)
	{
		CQ7hsbwZGoQ6v.sq_AddSetStatePacket(STATE_SPLITDEMONSWORD, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_SplitDemonSword(CQCZKKMQevuF)
{
	if (!CQCZKKMQevuF) return false;
	return true;
}

function onSetState_SplitDemonSword(CQdPm6A42S9az6, CQyy2cxJvBOrh, CQNnmu5pOc, CQbj2GHjjOHU)
{
	if(!CQdPm6A42S9az6) return;
	local CQFki4u1uCbTdv = sq_GetSkillLevel(CQdPm6A42S9az6, SKILL_SPLITDEMONSWORD);

	CQdPm6A42S9az6.sq_StopMove();
	CQdPm6A42S9az6.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SPLITDEMONSWORD_BODY);
	CQdPm6A42S9az6.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SPLITDEMONSWORD_PULL);
	CQdPm6A42S9az6.sq_SetCurrentAttackBonusRate(CQdPm6A42S9az6.sq_GetBonusRateWithPassive(SKILL_SPLITDEMONSWORD, STATE_SPLITDEMONSWORD, 0,1.0));
		
	CQdPm6A42S9az6.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_SplitDemonSword(CQg6RzcoCzB)
{
	if(!CQg6RzcoCzB) return;
	if(!CQg6RzcoCzB.isMyControlObject()) return;
	CQg6RzcoCzB.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onAttack_SplitDemonSword(CQoCDW6nqsrMf, CQ2SvDsfD4, CQmiB2mDzTpI, CQJqWkRyEERy8c)
{
	if(!CQoCDW6nqsrMf)	return false;
	if(sq_IsHoldable(CQoCDW6nqsrMf,CQ2SvDsfD4) && sq_IsGrabable(CQoCDW6nqsrMf,CQ2SvDsfD4) && !sq_IsFixture(CQ2SvDsfD4))
	{
		local CQklVeVcM2S = "character/atswordman/3_demonslayer/splitdemonsword/ap_splitdemonsword.nut";
		local CQa8WPIVrnxTB = CNSquirrelAppendage.sq_AppendAppendage(CQ2SvDsfD4, CQoCDW6nqsrMf, SKILL_PIKESWORD, false, CQklVeVcM2S, true);
		if(CQa8WPIVrnxTB)
		{
			sq_MoveToAppendageForce(CQ2SvDsfD4, CQoCDW6nqsrMf, CQoCDW6nqsrMf, sq_GetCurrentFrameIndex(CQoCDW6nqsrMf) != 7 ? 400:250, 0, CQ2SvDsfD4.getZPos(), 250, true, CQa8WPIVrnxTB,true);
			CQa8WPIVrnxTB.getAppendageInfo().setValidTime(300);
			return;
		}
	}
}

function onTimeEvent_SplitDemonSword(CQskZUbR3epyzA, CQXfo1xr5nkuR, CQf7MhaXeq5N)
{
	if(!CQskZUbR3epyzA) return false;
	if(sq_GetCurrentFrameIndex(CQskZUbR3epyzA) != 7 && CQf7MhaXeq5N != 1)
		CQskZUbR3epyzA.resetHitObjectList();
	return false;
}

function onKeyFrameFlag_SplitDemonSword(CQq1294XR5Hj, CQ1buGeIHSJp)
{
	if (!CQq1294XR5Hj) return false;
	local CQUhf45Qf9nwvg = sq_GetSkillLevel(CQq1294XR5Hj, SKILL_SPLITDEMONSWORD);
	local CQH4SzJkIWB = CQq1294XR5Hj.getSkillSubState();
	switch(CQ1buGeIHSJp)
	{
	case 402:
		local CQjZcWiK3XWbb = sq_GetIntData(CQq1294XR5Hj, SKILL_SPLITDEMONSWORD, 2) - 1;
		if(CQjZcWiK3XWbb <= 0) CQjZcWiK3XWbb = 1;
		local CQQPCDYEb7 = CQq1294XR5Hj.getCurrentAnimation().getDelaySum(2, 13);
		CQq1294XR5Hj.setTimeEvent(0, CQQPCDYEb7/CQjZcWiK3XWbb, CQjZcWiK3XWbb, true);
		break;
	case 407:
		CQq1294XR5Hj.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SPLITDEMONSWORD_PULL);
		CQq1294XR5Hj.sq_SetCurrentAttackBonusRate(CQq1294XR5Hj.sq_GetBonusRateWithPassive(SKILL_SPLITDEMONSWORD, STATE_SPLITDEMONSWORD, 0,1.0));
		if(CQq1294XR5Hj.isMyControlObject()) sq_SetMyShake(CQq1294XR5Hj, 3, 200);
		break;
	}
	return true;
}
