
function checkExecutableSkill_SurroundBreak(CQZ2JdIX)
{
	if (!CQZ2JdIX) return false;
	local CQf7OZ6Z = CQZ2JdIX.sq_IsUseSkill(SKILL_SURROUNDBREAK);
	
	if(CQf7OZ6Z)
	{
		CQZ2JdIX.sq_IntVectClear();
		CQZ2JdIX.sq_IntVectPush(0);
		CQZ2JdIX.sq_AddSetStatePacket(STATE_SURROUNDBREAK, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SurroundBreak(CQPemyYI)
{
	if (!CQPemyYI) return false;
	return true;

}

function onSetState_SurroundBreak(CQ9c2G7QJ4, CQtfm4K, CQB12loKO, CQvJoWvp42K)
{
	if(!CQ9c2G7QJ4) return;
	local CQDsRD9j = CQ9c2G7QJ4.sq_GetVectorData(CQB12loKO, 0);
	CQ9c2G7QJ4.setSkillSubState(CQDsRD9j);
	CQ9c2G7QJ4.getVar("SurroundBreak").setBool(0,false);
	
	CQ9c2G7QJ4.sq_StopMove();
	switch(CQDsRD9j)
	{
	case 0:
		if(CQ9c2G7QJ4.sq_GetVectorData(CQB12loKO, 1) > 0 && CQ9c2G7QJ4.isMyControlObject()) CQ9c2G7QJ4.endSkillCoolTime(SKILL_HELMSHOT);
		CQ9c2G7QJ4.sq_SetCurrentAnimation(ANI_9_SURROUNDBREAK01_BODY);
		CQ9c2G7QJ4.sq_SetCurrentAttackInfo(ATK_9_SURROUNDBREAKATTACK1);
		CQ9c2G7QJ4.sq_SetCurrentAttackBonusRate(CQ9c2G7QJ4.sq_GetBonusRateWithPassive(SKILL_SURROUNDBREAK, STATE_SURROUNDBREAK, 0, 1.0));
		break;
	case 1:
		CQ9c2G7QJ4.setDirection(CQ9c2G7QJ4.sq_GetVectorData(CQB12loKO, 1));
		CQ9c2G7QJ4.sq_SetCurrentAnimation(ANI_9_SURROUNDBREAK02_BODY);
		CQ9c2G7QJ4.sq_SetCurrentAttackInfo(ATK_9_SURROUNDBREAKATTACK2);
		CQ9c2G7QJ4.sq_SetCurrentAttackBonusRate(CQ9c2G7QJ4.sq_GetBonusRateWithPassive(SKILL_SURROUNDBREAK, STATE_SURROUNDBREAK, 2, 1.0));
		break;
	case 2:
		CQ9c2G7QJ4.setDirection(CQ9c2G7QJ4.sq_GetVectorData(CQB12loKO, 1));
		CQ9c2G7QJ4.sq_SetCurrentAnimation(ANI_9_SURROUNDBREAK03_BODY);
		CQ9c2G7QJ4.sq_SetCurrentAttackInfo(ATK_9_SURROUNDBREAKATTACK3);
		CQ9c2G7QJ4.sq_SetCurrentAttackBonusRate(CQ9c2G7QJ4.sq_GetBonusRateWithPassive(SKILL_SURROUNDBREAK, STATE_SURROUNDBREAK, 2, 1.0));
		break;
	case 3:
		CQ9c2G7QJ4.setDirection(CQ9c2G7QJ4.sq_GetVectorData(CQB12loKO, 1));
		CQ9c2G7QJ4.sq_SetCurrentAnimation(ANI_9_SURROUNDBREAK04_BODY);
		CQ9c2G7QJ4.sq_SetCurrentAttackInfo(ATK_9_SURROUNDBREAKATTACK4);
		CQ9c2G7QJ4.sq_SetCurrentAttackBonusRate(CQ9c2G7QJ4.sq_GetBonusRateWithPassive(SKILL_SURROUNDBREAK, STATE_SURROUNDBREAK, 6, 1.0));
		break;
	}
	
	CQ9c2G7QJ4.sq_SetStaticMoveInfo(0, 400, 0, true, -200, true);
	CQ9c2G7QJ4.sq_SetMoveDirection(CQ9c2G7QJ4.getDirection(), ENUM_DIRECTION_NEUTRAL);
	CQ9c2G7QJ4.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onKeyFrameFlag_SurroundBreak(CQRrD1O2CF, CQiYvkQ)
{
	if (!CQRrD1O2CF) return false;
	local CQ1RBwhnF = CQRrD1O2CF.getSkillSubState();
	switch(CQiYvkQ)
	{
	case 1:
		if(CQRrD1O2CF.isMyControlObject() && CQ1RBwhnF == 1) sq_SetMyShake(CQRrD1O2CF, 4, 30);;
		break;
	case 402:
		if(CQRrD1O2CF.isMyControlObject()) sq_SetMyShake(CQRrD1O2CF, 7, 80);
		break;
	case 404:
		if(CQRrD1O2CF.isMyControlObject()) sq_SetMyShake(CQRrD1O2CF, 4, 30);
		break;
	case 405:
		CQRrD1O2CF.sq_StopMove();
		break;
	}
	return true;
}

function onEndCurrentAni_SurroundBreak(CQUgWPNR9Aa)
{
	if(!CQUgWPNR9Aa || !CQUgWPNR9Aa.isMyControlObject()) return;
	CQUgWPNR9Aa.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onAttack_SurroundBreak(CQH3VNPN, CQjLWgwy1r, CQEO8q4, CQ4tOIG9K)
{
	if(!CQH3VNPN)	return false;
	CQH3VNPN.getVar("SurroundBreak").setBool(0,true);
}

function onProcCon_SurroundBreak(CQQnlCuPgwQ)
{
	if(!CQQnlCuPgwQ) return;
	local CQIjLfcrPs = CQQnlCuPgwQ.getSkillSubState();
	local CQ65Qn6z54i = sq_GetCurrentFrameIndex(CQQnlCuPgwQ);
	
	switch(CQIjLfcrPs)
	{
	case 0:
	case 1:
	case 2:
		if(CQIjLfcrPs == 1 && CQ65Qn6z54i < 3) break;
		else if(CQ65Qn6z54i < 5)  break;
		CQQnlCuPgwQ.setSkillCommandEnable(SKILL_SURROUNDBREAK,true);		
		local CQeX4EJZ = CQQnlCuPgwQ.sq_IsEnterSkill(SKILL_SURROUNDBREAK);
		sq_SetKeyxEnable(CQQnlCuPgwQ, E_SKILL_COMMAND, true);
		if(CQeX4EJZ != -1 || sq_IsEnterCommand(CQQnlCuPgwQ, E_SKILL_COMMAND))
		{
			local CQXAQZUsVH = CQQnlCuPgwQ.sq_GetInputDirection(0);
			CQQnlCuPgwQ.sq_IntVectClear();
			CQQnlCuPgwQ.sq_IntVectPush(CQIjLfcrPs + 1);
			CQQnlCuPgwQ.sq_IntVectPush(CQXAQZUsVH > 1 ? CQQnlCuPgwQ.getDirection():CQXAQZUsVH);
			CQQnlCuPgwQ.sq_AddSetStatePacket(STATE_SURROUNDBREAK, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	}
}

