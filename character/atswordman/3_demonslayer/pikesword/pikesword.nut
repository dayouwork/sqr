
function checkExecutableSkill_PikeSword(CQpPgR4a6r)
{
	if (!CQpPgR4a6r) return false;
	local CQ3yDmGqmXPb = CQpPgR4a6r.sq_IsUseSkill(SKILL_PIKESWORD);
	
	if (CQ3yDmGqmXPb)
	{
		CQpPgR4a6r.sq_IntVectClear();
		CQpPgR4a6r.sq_IntVectPush(0);
		CQpPgR4a6r.sq_AddSetStatePacket(SKILL_PIKESWORD, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_PikeSword(CQqnvsyjDlljCV)
{
	if (!CQqnvsyjDlljCV) return false;
	return true;
}

function onSetState_PikeSword(CQKjBXxHzwJ, CQT5td6oELUBS, CQs6BbJnMk, CQ6CWpU1rpWJ)
{
	if(!CQKjBXxHzwJ) return;
	local CQxS8LfDKH6OIX = CQKjBXxHzwJ.sq_GetVectorData(CQs6BbJnMk, 0);
	CQKjBXxHzwJ.setSkillSubState(CQxS8LfDKH6OIX);
	local CQPiO7CybhayF = sq_GetSkillLevel(CQKjBXxHzwJ, SKILL_PIKESWORD);

	CQKjBXxHzwJ.sq_StopMove();
	switch(CQxS8LfDKH6OIX)
	{
	case 0:
		CQKjBXxHzwJ.sq_PlaySound("SW_PIKESWORD");
		CQKjBXxHzwJ.sq_SetCurrentAnimation(sq_GetSkillLevel(CQKjBXxHzwJ, SKILL_DEVILSWORDTECH) > 0 ? ATSWORDMAN_ANI_PIKESWORD_START_BODY:ATSWORDMAN_ANI_PIKESWORD);
		CQKjBXxHzwJ.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_PIKESWORD);
		CQKjBXxHzwJ.sq_SetCurrentAttackBonusRate(CQKjBXxHzwJ.sq_GetBonusRateWithPassive(SKILL_PIKESWORD, STATE_PIKESWORD, 0,1.0));
		break;
	case 1:
		CQKjBXxHzwJ.sq_SetCurrentAnimation(sq_GetSkillLevel(CQKjBXxHzwJ, SKILL_DEVILSWORDTECH) > 0 ? ATSWORDMAN_ANI_PIKESWORD_END_BODY:ATSWORDMAN_ANI_PIKESWORDDRAG);
		CQKjBXxHzwJ.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_PIKESWORDDRAG);
		CQKjBXxHzwJ.sq_SetCurrentAttackBonusRate(CQKjBXxHzwJ.sq_GetBonusRateWithPassive(SKILL_PIKESWORD, STATE_PIKESWORD, 1,1.0));
		break;
	}
	CQKjBXxHzwJ.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_PikeSword(CQ9mzYsfPi)
{
	if(!CQ9mzYsfPi) return;
	if(!CQ9mzYsfPi.isMyControlObject()) return;
	local CQtTZimV5NDl = CQ9mzYsfPi.getSkillSubState();
	switch(CQtTZimV5NDl)
	{
	case 1:
		CQ9mzYsfPi.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ9mzYsfPi.sq_IntVectClear();
		CQ9mzYsfPi.sq_IntVectPush(CQtTZimV5NDl + 1);
		CQ9mzYsfPi.sq_AddSetStatePacket(STATE_PIKESWORD, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onAttack_PikeSword(CQB8QHRtufc9PR, CQvB45ScCyZ, CQDFQxW7TVQKy, CQRp4tlOFx)
{
	if(!CQB8QHRtufc9PR || CQRp4tlOFx || !CQvB45ScCyZ)	return false;
	local CQiQEF3e9ruy = CQB8QHRtufc9PR.getSkillSubState();
	
}
