
function checkExecutableSkill_BloodDemonSword(CQpTYjASlQJIiW)
{
	if (!CQpTYjASlQJIiW) return false;
	local CQ37CwetGJn = CQpTYjASlQJIiW.sq_IsUseSkill(SKILL_BLOODDEMONSWORD);
	
	if (CQ37CwetGJn)
	{
		CQpTYjASlQJIiW.sq_IntVectClear();
		CQpTYjASlQJIiW.sq_IntVectPush(0);
		CQpTYjASlQJIiW.sq_AddSetStatePacket(STATE_BLOODDEMONSWORD, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BloodDemonSword(CQqVrPTx9hNio)
{
	if (!CQqVrPTx9hNio) return false;
	return true;
}

function onSetState_BloodDemonSword(CQKD7B2Cwi, CQTorgiO1G6x, CQsq7mYzYREfvx, CQ6zss76Lyg)
{
	if(!CQKD7B2Cwi) return;
	local CQe9TCKLhVDZb = CQKD7B2Cwi.sq_GetVectorData(CQsq7mYzYREfvx, 0);
	CQKD7B2Cwi.setSkillSubState(CQe9TCKLhVDZb);
	local CQXNKdowyd = sq_GetSkillLevel(CQKD7B2Cwi, SKILL_BLOODDEMONSWORD);

	CQKD7B2Cwi.sq_StopMove();
	switch(CQe9TCKLhVDZb)
	{
	case 0:
		CQKD7B2Cwi.getVar("ExtraRate").setFloat(0, 0.0);
		CQKD7B2Cwi.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLOODDEMONSWORDCAST_BODY);
		changQingSetAnimationATSwordman(CQKD7B2Cwi, "ExtraRate");
		BodyCalldaimus(CQKD7B2Cwi, "BLOODDEMONSWORDCAST_BODY");
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQKD7B2Cwi, "character/swordman/effect/animation/atblooddemonsword/daimus/daimuscast_body.ani", 0, 0, 0), CQKD7B2Cwi.getVar("aniSpeedRate").getFloat(0));
		if(CQKD7B2Cwi.isMyControlObject())
			sq_flashScreen(CQKD7B2Cwi,0, 80, 240, 204, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CLOSEBACK);
		break;
	case 1:
		CQKD7B2Cwi.getVar("ExtraRate").setFloat(0, 0.0);
		local CQxGqnvk6WZi = sq_GetIntData(CQKD7B2Cwi, SKILL_BLOODDEMONSWORD, 0)*0.01;
		changQingSetAnimationATSwordman(CQKD7B2Cwi, "ExtraRate");
		local CQPE3EV3mXqQxz = CQKD7B2Cwi.getVar("aniSpeedRate").getFloat(0);
		CQKD7B2Cwi.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLOODDEMONSWORDHIT_BODY);
		local CQ9woLIEDz2 = sq_AddDrawOnlyAniFromParent(CQKD7B2Cwi, "character/swordman/effect/animation/atblooddemonsword/daimus/daimushit_body.ani", 0, 0, 0);
		changQingSetFloatSizeATSwordman(CQ9woLIEDz2, CQPE3EV3mXqQxz);
		changQingATSwordmanMyAnimationS(CQ9woLIEDz2, CQxGqnvk6WZi);
		CQ9woLIEDz2 = sq_AddDrawOnlyAniFromParent(CQKD7B2Cwi, "character/swordman/effect/animation/atblooddemonsword/daimus/daimushitback_00.ani", 0, 0, 0);
		changQingSetFloatSizeATSwordman(CQ9woLIEDz2, CQPE3EV3mXqQxz);
		changQingATSwordmanMyAnimationS(CQ9woLIEDz2, CQxGqnvk6WZi);
		CQ9woLIEDz2 = sq_AddDrawOnlyAniFromParent(CQKD7B2Cwi, "character/swordman/effect/animation/atblooddemonsword/hitfront_07.ani", 0, 0, 0);
		changQingSetFloatSizeATSwordman(CQ9woLIEDz2, CQPE3EV3mXqQxz);
		changQingATSwordmanMyAnimationS(CQ9woLIEDz2, CQxGqnvk6WZi);
		sq_CreateDrawOnlyObject(CQKD7B2Cwi, "character/swordman/effect/animation/atblooddemonsword/hitback_dust.ani", ENUM_DRAWLAYER_NORMAL, true);
		CQKD7B2Cwi.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_BLOODDEMONSWORD);
		CQKD7B2Cwi.sq_SetCurrentAttackBonusRate(CQKD7B2Cwi.sq_GetBonusRateWithPassive(SKILL_BLOODDEMONSWORD, STATE_BLOODDEMONSWORD, 0,1.0));
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQKD7B2Cwi), CQxGqnvk6WZi, CQxGqnvk6WZi, CQxGqnvk6WZi);
		break;
	}
}

function onEndCurrentAni_BloodDemonSword(CQtx28QUzeufY)
{
	if(!CQtx28QUzeufY) return;
	if(!CQtx28QUzeufY.isMyControlObject()) return;
	local CQBdoYhgEL = CQtx28QUzeufY.getSkillSubState();
	switch(CQBdoYhgEL)
	{
	case 1:
		CQtx28QUzeufY.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQtx28QUzeufY.sq_IntVectClear();
		CQtx28QUzeufY.sq_IntVectPush(CQBdoYhgEL + 1);
		CQtx28QUzeufY.sq_AddSetStatePacket(STATE_BLOODDEMONSWORD, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_BloodDemonSword(CQvMgiNGdkIZ, CQDHFJPueETAl6)
{
	if (!CQvMgiNGdkIZ) return false;
	local CQRav5zvJJH = sq_GetSkillLevel(CQvMgiNGdkIZ, SKILL_BLOODDEMONSWORD);
	local CQieBx4NvhbQ8 = CQvMgiNGdkIZ.getSkillSubState();
	switch(CQDHFJPueETAl6)
	{
	case 401:
		if(!CQvMgiNGdkIZ.isMyControlObject()) break;
		sq_flashScreen(CQvMgiNGdkIZ,0, 120, 400, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CLOSEBACK);
		sq_SetMyShake(CQvMgiNGdkIZ, 7, 200);
		break;
	case 404:
		sq_AddDrawOnlyAniFromParent(CQvMgiNGdkIZ, "character/swordman/effect/animation/atblooddemonsword/daimus/daimusdisappear_body.ani", 0, 0, 0);
		break;
	}
	return true;
}
