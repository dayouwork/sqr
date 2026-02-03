
function checkExecutableSkill_CrescentSlash(CQwIbkpD)
{
	if (!CQwIbkpD) return false;
	local CQZWBebtmh = CQwIbkpD.sq_IsUseSkill(SKILL_CRESCENTSLASH);
	
	if (CQZWBebtmh)
	{
		CQwIbkpD.sq_AddSetStatePacket(STATE_CRESCENTSLASH, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_CrescentSlash(CQzbtA9)
{
	if (!CQzbtA9) return false;
	return true;
}

function onSetState_CrescentSlash(CQIh9NZV, CQ74PhEPHf, CQrZxQj, CQCPOIM7r)
{
	if(!CQIh9NZV) return;

	CQIh9NZV.sq_StopMove();
	CQIh9NZV.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_CRESCENTSLASH][0]);
	CQIh9NZV.sq_SetCurrentAttackInfo(ATK_9_CRESCENTSLASH);
	CQIh9NZV.sq_SetCurrentAttackBonusRate(CQIh9NZV.sq_GetBonusRateWithPassive(SKILL_CRESCENTSLASH, STATE_CRESCENTSLASH, 0,1.0));
	
	CQIh9NZV.sq_SetStaticMoveInfo(0, 400, 400, true, 200, true);
	CQIh9NZV.sq_SetMoveDirection(CQIh9NZV.getDirection(), ENUM_DIRECTION_NEUTRAL);
	sq_SetZVelocity(CQIh9NZV, 150, 100);
	
	local CQcyzVAZ39N = CQIh9NZV.sq_GetIntData(SKILL_CRESCENTSLASH, 6)*0.01;
	sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQIh9NZV), CQcyzVAZ39N, CQcyzVAZ39N, CQcyzVAZ39N);
	
	CQIh9NZV.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndState_CrescentSlash(CQAnZfew, CQdjwUkTOX)
{
	if(!CQAnZfew) return;
	
	local CQb55a1 = 100.0/CQAnZfew.sq_GetIntData(SKILL_CRESCENTSLASH, 6).tofloat();
	sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQAnZfew), CQb55a1, CQb55a1, CQb55a1);
}

function onKeyFrameFlag_CrescentSlash(CQnbjYIlSb, CQp8NVppF)
{
	if (!CQnbjYIlSb) return false;
	local CQX4rcNH = sq_GetSkillLevel(CQnbjYIlSb, SKILL_CRESCENTSLASH);
	local CQf9b4v1 = CQnbjYIlSb.sq_GetIntData(SKILL_CRESCENTSLASH, 6)*0.01;
	switch(CQp8NVppF)
	{
	case 405:
		CQnbjYIlSb.sq_SetStaticMoveInfo(0, 200, 100, true, 200, true);
		CQnbjYIlSb.sq_SetMoveDirection(CQnbjYIlSb.getDirection(), ENUM_DIRECTION_NEUTRAL);
		sq_SetZVelocity(CQnbjYIlSb, -450, -1500);
		return true;
	case 408:
		sq_CreateDrawOnlyObject(CQnbjYIlSb, "character/demoniclancer/effect/animation/crescentslash/crescentslash_smoke_b.ani", 2, true).getCurrentAnimation().setImageRateFromOriginal(CQf9b4v1, CQf9b4v1);
		return true;
	case 406:
		sq_AddDrawOnlyAniFromParent(CQnbjYIlSb, "character/demoniclancer/effect/animation/crescentslash/crescentslash_eff.ani", 0 ,0 ,0).getCurrentAnimation().setImageRateFromOriginal(CQf9b4v1, CQf9b4v1);
		if(!CQnbjYIlSb.isMyControlObject()) return true;
		sq_flashScreen(CQnbjYIlSb,0, 80, 160, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQnbjYIlSb, 5, 240);
		return true;
	}
	return true;
}

function onProc_CrescentSlash(CQPr8AEF)
{
	if(!CQPr8AEF) return;
	if(CQPr8AEF.getZPos() == 0) CQPr8AEF.sq_StopMove();
}

function onEndCurrentAni_CrescentSlash(CQ9vINnnZ2)
{
	if(!CQ9vINnnZ2) return;
	if(!CQ9vINnnZ2.isMyControlObject()) return;
	CQ9vINnnZ2.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onProcCon_CrescentSlash(CQtglhd)
{
	if(!CQtglhd) return;
	
	ForceUse_ImpactSmash(CQtglhd, SKILL_DEMONICLANCERSMASH, [10, 12], STATE_DEMONICLANCERSMASH);
	
}
