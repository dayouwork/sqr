
function checkExecutableSkill_DualSlash(CQvZpTQ2)
{
	if (!CQvZpTQ2) return false;
	local CQDPhrjo1U = CQvZpTQ2.sq_IsUseSkill(SKILL_DUALSLASH);
	
	if (CQDPhrjo1U)
	{
		CQvZpTQ2.sq_AddSetStatePacket(STATE_DUALSLASH, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_DualSlash(CQRyGAMnWo7h)
{
	if (!CQRyGAMnWo7h) return false;
	return true;
}

function onEndCurrentAni_DualSlash(CQinnMARK)
{
	if(!CQinnMARK) return;
	if(!CQinnMARK.isMyControlObject()) return;
	CQinnMARK.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_DualSlash(CQ1jMjxDgbj, CQj5bQ5yPS)
{
	if (!CQ1jMjxDgbj) return false;
	local CQEXNOHY5BYa = sq_GetSkillLevel(CQ1jMjxDgbj, SKILL_DUALSLASH);
	local CQ4AyBuVi = CQ1jMjxDgbj.sq_GetIntData(SKILL_DUALSLASH, 2);
	switch(CQj5bQ5yPS)
	{
	case 402:
		if(!IsOnDepravitySevenSins(CQ1jMjxDgbj) && CQ1jMjxDgbj.sq_GetInputDirection(0) == CQ1jMjxDgbj.getDirection())
		{
			CQ1jMjxDgbj.sq_SetStaticMoveInfo(0, CQ4AyBuVi, CQ4AyBuVi, false);
			CQ1jMjxDgbj.sq_SetMoveDirection(CQ1jMjxDgbj.getDirection(), ENUM_DIRECTION_NEUTRAL);
		}
		return true;
	case 407:	
		CQ1jMjxDgbj.sq_StopMove();
		CQ1jMjxDgbj.sq_SetCurrentAttackInfo(ATK_DUALSLASH_SECOND);
		local CQQudRcPVPQ = CQ1jMjxDgbj.sq_GetBonusRateWithPassive(SKILL_DUALSLASH, STATE_DUALSLASH, 1,1.0);
		CQ1jMjxDgbj.sq_SetCurrentAttackBonusRate(CQQudRcPVPQ);
		return true;
	case 401:
		if(CQ1jMjxDgbj.sq_GetInputDirection(0) == CQ1jMjxDgbj.getDirection())
		{
			CQ1jMjxDgbj.sq_SetStaticMoveInfo(0, CQ4AyBuVi, CQ4AyBuVi, false);
			CQ1jMjxDgbj.sq_SetMoveDirection(CQ1jMjxDgbj.getDirection(), ENUM_DIRECTION_NEUTRAL);
		}
		return true;
	case 404:
		if(IsOnDepravitySevenSins(CQ1jMjxDgbj))
			CQ1jMjxDgbj.sq_StopMove();
		return true;
	}
	return true;
}

function onProcCon_DualSlash(CQLUPm6r)
{
	if(!CQLUPm6r) return;
	
}
