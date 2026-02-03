
function checkExecutableSkill_LastOrder(CQD6hRgfflq)
{
	if (!CQD6hRgfflq) return false;
	local CQxKWS9tRk = CQD6hRgfflq.sq_IsUseSkill(SKILL_LASTORDER);
	
	if (CQxKWS9tRk)
	{
		CQD6hRgfflq.getVar("deepDuskUse").setBool(0, false);
		CQD6hRgfflq.sq_IntVectClear();
		CQD6hRgfflq.sq_IntVectPush(0);
		CQD6hRgfflq.sq_AddSetStatePacket(STATE_LASTORDER, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_LastOrder(CQLjTmnYE8EBU)
{
	if (!CQLjTmnYE8EBU) return false;
	return true;
}

function onSetState_LastOrder(CQl5ssf8fx, CQIXTXCPrOSs, CQ7AJdsrK6xWYD, CQcumnmlvQL)
{
	if(!CQl5ssf8fx) return;
	local CQAU2pRZOa = CQl5ssf8fx.sq_GetVectorData(CQ7AJdsrK6xWYD, 0);
	CQl5ssf8fx.setSkillSubState(CQAU2pRZOa);
	local CQdkoLSsj41l = sq_GetSkillLevel(CQl5ssf8fx, SKILL_LASTORDER);

	CQl5ssf8fx.sq_StopMove();
	switch(CQAU2pRZOa)
	{
	case 0:
		CQl5ssf8fx.getVar("extraRate").setFloat(0, 0.0);
		CQl5ssf8fx.sq_PlaySound("LASTORDER_CAST");
		CQl5ssf8fx.sq_SetCurrentAnimation(ATSWORDMAN_ANI_LASTORDERCAST_BODY);
		Body5Blade(CQl5ssf8fx, "LASTORDERCAST_BODY");
		changQingSetAnimationATSwordman(CQl5ssf8fx, "extraRate");
		CQl5ssf8fx.setShowEquipmentLayer(10, false);
		if(!CQl5ssf8fx.isMyControlObject()) break;
		local CQy6g8rqumy9g4 = sq_flashScreen(CQl5ssf8fx, 100, 1200, 0, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		CQl5ssf8fx.getVar("flashobj").setObject(0,CQy6g8rqumy9g4);
		if(CQl5ssf8fx.sq_GetIntData(SKILL_LASTORDER, 3) > 0)
			sq_SendMessage(CQl5ssf8fx, 3, 1, 0);
		break;
	case 1:
		CQl5ssf8fx.sq_PlaySound("LASTORDER_SHOT");
		CQl5ssf8fx.sq_SetCurrentAnimation(ATSWORDMAN_ANI_LASTORDERATTACK_BODY);
		Body5Blade(CQl5ssf8fx, "LASTORDERATTACK_BODY");
		changQingSetAnimationATSwordman(CQl5ssf8fx, "extraRate");
		
		local CQNCiYT4CG8 = 0;
		for(local CQbSRi2Jq2IKh = 0; CQbSRi2Jq2IKh < CQl5ssf8fx.getVar("licenseInfo").size_vector(); CQbSRi2Jq2IKh++)
			CQNCiYT4CG8 += CQl5ssf8fx.getVar("licenseInfo").get_vector(CQbSRi2Jq2IKh);
		CQl5ssf8fx.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_LASTORDER);
		CQl5ssf8fx.sq_SetCurrentAttackBonusRate(CQl5ssf8fx.sq_GetBonusRateWithPassive(SKILL_LASTORDER, STATE_LASTORDER, 0,1.0) + CQNCiYT4CG8);
		local CQFiDJDpFn = CQl5ssf8fx.sq_GetIntData(SKILL_LASTORDER, 2)/100.0;
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQl5ssf8fx), CQFiDJDpFn, CQFiDJDpFn, CQFiDJDpFn);
		sq_AddDrawOnlyAniFromParent(CQl5ssf8fx, "character/swordman/effect/animation/atlastorder/attackback_dust.ani", 0, 0, 0);
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQl5ssf8fx, "character/swordman/effect/animation/atlastorder/attackbackflash_01.ani", 0, -1, 0), CQl5ssf8fx.getVar("aniSpeedRate").getFloat(0));
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQl5ssf8fx, "character/swordman/effect/animation/atlastorder/attackbackflash_02.ani", 0, -1, 0), CQl5ssf8fx.getVar("aniSpeedRate").getFloat(0));
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQl5ssf8fx, "character/swordman/effect/animation/atlastorder/attackbfront_00.ani", 0, 0, 0), CQl5ssf8fx.getVar("aniSpeedRate").getFloat(0));
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQl5ssf8fx, "character/swordman/effect/animation/atlastorder/attackfront_01.ani", 0, 0, 0), CQl5ssf8fx.getVar("aniSpeedRate").getFloat(0));
		if(!CQl5ssf8fx.isMyControlObject()) break;
		sq_flashScreen(CQl5ssf8fx,0, 60, 0, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	}
}

function onEndCurrentAni_LastOrder(CQgov5th9DGu)
{
	if(!CQgov5th9DGu) return;
	if(!CQgov5th9DGu.isMyControlObject()) return;
	local CQoqBx81advmf2 = CQgov5th9DGu.getSkillSubState();
	switch(CQoqBx81advmf2)
	{
	case 1:
		CQgov5th9DGu.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQgov5th9DGu.sq_IntVectClear();
		CQgov5th9DGu.sq_IntVectPush(CQoqBx81advmf2 + 1);
		CQgov5th9DGu.sq_AddSetStatePacket(STATE_LASTORDER, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onAttack_LastOrder(CQ2zWPLo1vV, CQm98NpbYAe91, CQJNOhbfL8, CQkG8q9DgeoK)
{
	if(!CQ2zWPLo1vV || CQkG8q9DgeoK)	return false;
	return true;
}

function onKeyFrameFlag_LastOrder(CQaEIIZtPOfOV1, CQ5wlVQc56A)
{
	if (!CQaEIIZtPOfOV1) return false;
	local CQwxLfhVUQzmB = sq_GetSkillLevel(CQaEIIZtPOfOV1, SKILL_LASTORDER);
	local CQZdQUNOVa = CQaEIIZtPOfOV1.getSkillSubState();
	switch(CQ5wlVQc56A)
	{
	case 402:
		if(!CQaEIIZtPOfOV1.isMyControlObject())
		sq_flashScreen(CQaEIIZtPOfOV1,0, 150, 150, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		sq_SetMyShake(CQaEIIZtPOfOV1, 20, 240);
		break;
	}
	return true;
}

function onProcCon_LastOrder(CQzM4aAel4Uc)
{
	if(!CQzM4aAel4Uc) return;
	local CQOHpZe7pmMRZF = CQzM4aAel4Uc.getSkillSubState();
	
}

