
function checkExecutableSkill_ShineCross(CQqAP6LE91K)
{
	if (!CQqAP6LE91K) return false;
	local CQKuxcpU = CQqAP6LE91K.sq_IsUseSkill(SKILL_SHINECROSS);
	
	if (CQKuxcpU)
	{
		CQqAP6LE91K.sq_IntVectClear();
		CQqAP6LE91K.sq_IntVectPush(0);
		CQqAP6LE91K.sq_AddSetStatePacket(STATE_SHINECROSS, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ShineCross(CQTUXub2HD)
{
	if (!CQTUXub2HD) return false;
	return true;
}

function onEndState_ShineCross(CQskeG9GYdtD, CQ66X4PnI)
{
	if(!CQskeG9GYdtD) return;
	local CQeCwlwR2Pa = 100.0/CQskeG9GYdtD.sq_GetIntData(SKILL_SHINECROSS, 7);
	sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQskeG9GYdtD), CQeCwlwR2Pa, CQeCwlwR2Pa, CQeCwlwR2Pa);
}

function onSetState_ShineCross(CQXS5WjN, CQxiaDMyZe, CQPmk1AYUIYj, CQ9lHke9S)
{
	if(!CQXS5WjN) return;
	local CQtzUe5A7QQ = CQXS5WjN.sq_GetVectorData(CQPmk1AYUIYj, 0);
	CQXS5WjN.setSkillSubState(CQtzUe5A7QQ);
	local CQB91PHr = sq_GetSkillLevel(CQXS5WjN, SKILL_SHINECROSS);
	local CQRNUNuzN3 = CQXS5WjN.sq_GetIntData(SKILL_SHINECROSS, 7)*0.01;
	switch(CQtzUe5A7QQ)
	{
	case 0:
		CQXS5WjN.sq_StopMove();
		CQXS5WjN.getVar("BlessOfAngelSkill").setBool(SKILL_SHINECROSS , false);	
		CQXS5WjN.getVar("ZealOfFaithSkills").setBool(SKILL_SHINECROSS , false);	
		
		CQXS5WjN.sq_SetCurrentAnimation(ANI_6_SC_BODYA);
		CQXS5WjN.getVar("extraRate").setFloat(0, 0.0);
		characterSetStaticSpeed(CQXS5WjN, "extraRate");
		CQXS5WjN.sq_SetCurrentAttackInfo(ATK_SHINECROSSATK1);
		local CQiG1hcXx = CQXS5WjN.sq_GetPowerWithPassive(SKILL_SHINECROSS, STATE_SHINECROSS, 0,-1, 1.0);
		CQXS5WjN.sq_SetCurrentAttackPower(CQiG1hcXx);
		
		local CQ1Euq7sJGO = sq_AddDrawOnlyAniFromParent(CQXS5WjN, "character/priest/atanimation/sc_bodyaeffect.ani", 0, 0, 0);
		sq_moveWithParent(CQXS5WjN, CQ1Euq7sJGO);
		setObjectAnimationSizeSpeed(CQ1Euq7sJGO, CQXS5WjN.getVar("aniSpeedRate").getFloat(0), CQRNUNuzN3);
		break;
	case 1:
		CQXS5WjN.sq_SetCurrentAnimation(ANI_6_SC_BODYB);
		characterSetStaticSpeed(CQXS5WjN, "extraRate");
		CQXS5WjN.sq_SetCurrentAttackInfo(ATK_SHINECROSSATK2);
		local CQiG1hcXx = CQXS5WjN.sq_GetPowerWithPassive(SKILL_SHINECROSS, STATE_SHINECROSS, 1,-1, 1.0);
		CQXS5WjN.sq_SetCurrentAttackPower(CQiG1hcXx);
		
		local CQ1Euq7sJGO = sq_AddDrawOnlyAniFromParent(CQXS5WjN, "character/priest/atanimation/sc_bodybeffect.ani", 0, 0, 0);
		sq_moveWithParent(CQXS5WjN, CQ1Euq7sJGO);
		setObjectAnimationSizeSpeed(CQ1Euq7sJGO, CQXS5WjN.getVar("aniSpeedRate").getFloat(0), CQRNUNuzN3);
		break;
	case 2:
		CQXS5WjN.sq_SetCurrentAnimation(ANI_6_SC_BODYC);
		characterSetStaticSpeed(CQXS5WjN, "extraRate");
		CQXS5WjN.sq_SetCurrentAttackInfo(ATK_SHINECROSSATK3);
		local CQiG1hcXx = CQXS5WjN.sq_GetPowerWithPassive(SKILL_SHINECROSS, STATE_SHINECROSS, 2,-1, 1.0);
		CQXS5WjN.sq_SetCurrentAttackPower(CQiG1hcXx);
		
		local CQ1Euq7sJGO = sq_AddDrawOnlyAniFromParent(CQXS5WjN, "character/priest/atanimation/sc_bodyceffect.ani", 0, 0, 0);
		sq_moveWithParent(CQXS5WjN, CQ1Euq7sJGO);
		setObjectAnimationSizeSpeed(CQ1Euq7sJGO, CQXS5WjN.getVar("aniSpeedRate").getFloat(0), CQRNUNuzN3);
		break;
	}
	sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQXS5WjN), CQRNUNuzN3, CQRNUNuzN3, CQRNUNuzN3);
}

function onEndCurrentAni_ShineCross(CQ4HrEIjXYr)
{
	if(!CQ4HrEIjXYr) return;
	if(!CQ4HrEIjXYr.isMyControlObject()) return;
	local CQQaCZq1 = CQ4HrEIjXYr.getSkillSubState();
	switch(CQQaCZq1)
	{
	case 2:
		CQ4HrEIjXYr.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ4HrEIjXYr.sq_IntVectClear();
		CQ4HrEIjXYr.sq_IntVectPush(CQQaCZq1 + 1);
		CQ4HrEIjXYr.sq_AddSetStatePacket(STATE_SHINECROSS, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_ShineCross(CQLer9goi7, CQlc7vDn8egm)
{
	if (!CQLer9goi7) return false;
	local CQIfsoWRQ = sq_GetSkillLevel(CQLer9goi7, SKILL_SHINECROSS);
	switch(CQlc7vDn8egm)
	{
	case 401:
		if(CQLer9goi7.isMyControlObject())
		{
			sq_flashScreen(CQLer9goi7,0, 80, 0, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQLer9goi7, 6, 100);	
		}
		return true;
	}
	return true;
}
