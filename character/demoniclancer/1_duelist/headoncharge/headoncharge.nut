
function checkExecutableSkill_HeadOnCharge(CQITHe1g)
{
	if (!CQITHe1g) return false;
	local CQ78UASMLv = CQITHe1g.sq_IsUseSkill(SKILL_HEADONCHARGE);
	
	if (CQ78UASMLv)
	{
		CQITHe1g.sq_IntVectClear();
		CQITHe1g.sq_IntVectPush(0);
		CQITHe1g.sq_AddSetStatePacket(STATE_HEADONCHARGE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_HeadOnCharge(CQrB1Nr)
{
	if (!CQrB1Nr) return false;
	return true;
}

function onSetState_HeadOnCharge(CQCFih7vA, CQcpRqKd6cs, CQAQSIoS, CQdzfVvWV6)
{
	if(!CQCFih7vA) return;
	local CQb9Sf8xl = CQCFih7vA.sq_GetVectorData(CQAQSIoS, 0);
	CQCFih7vA.setSkillSubState(CQb9Sf8xl);
	local CQFNYULCGsC = sq_GetSkillLevel(CQCFih7vA, SKILL_HEADONCHARGE);

	CQCFih7vA.sq_StopMove();
	switch(CQb9Sf8xl)
	{
	case 0:
		CQCFih7vA.sq_PlaySound("DL_HEADON_CHARGE");
		
		CQCFih7vA.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_HEADONCHARGE][0]);
		CQCFih7vA.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		break;
	case 1:
		CQCFih7vA.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_HEADONCHARGE][1]);
		CQCFih7vA.sq_SetCurrentAttackInfo(ATK_9_HEADONCHARGEMOVE);
		CQCFih7vA.sq_SetCurrentAttackBonusRate(CQCFih7vA.sq_GetBonusRateWithPassive(SKILL_HEADONCHARGE, STATE_HEADONCHARGE, 2,1.0));
		sq_SetCurrentAttacknBackForce(sq_GetCurrentAttackInfo(CQCFih7vA), 1300);
		
		local CQgGVaqI = sq_GetCurrentAnimation(CQCFih7vA).getDelaySum(false);
		local CQoErZgwek = sq_GetLevelData(CQCFih7vA, SKILL_HEADONCHARGE, 1, CQFNYULCGsC);
		CQCFih7vA.setTimeEvent(0, CQgGVaqI/CQoErZgwek, CQoErZgwek, false);
		CQCFih7vA.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		
		local CQ2a79B = CQCFih7vA.sq_GetInputDirection(0) == CQCFih7vA.getDirection() ? 1500:1000
		CQCFih7vA.sq_SetStaticMoveInfo(0, CQ2a79B, CQ2a79B, true, 200, true);
		CQCFih7vA.sq_SetStaticMoveInfo(1, 200, 200, true);
		CQCFih7vA.sq_SetMoveDirection(CQCFih7vA.getDirection(), ENUM_DIRECTION_NEUTRAL);
		break;
	case 2:
		CQCFih7vA.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_HEADONCHARGE][2]);
		CQCFih7vA.sq_SetCurrentAttackInfo(ATK_9_HEADONCHARGEFINISH);
		CQCFih7vA.sq_SetCurrentAttackBonusRate(CQCFih7vA.sq_GetBonusRateWithPassive(SKILL_HEADONCHARGE, STATE_HEADONCHARGE, 3,1.0));
		CQCFih7vA.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		sq_CreateDrawOnlyObject(CQCFih7vA, "character/demoniclancer/effect/animation/headoncharge/02_loopstep/headoncharge_loopstep01.ani", 2, true);
		break;
	}
	
}

function onTimeEvent_HeadOnCharge(CQmeIbOLv, CQJclowEZnP, CQkfIKjk)
{
	if(!CQmeIbOLv) return false;
	if(CQmeIbOLv.getSkillSubState() != 1) return false;
	
	CQmeIbOLv.resetHitObjectList();
	return false;
}

function onEndCurrentAni_HeadOnCharge(CQa2T6G3uM)
{
	if(!CQa2T6G3uM) return;
	if(!CQa2T6G3uM.isMyControlObject()) return;
	local CQ5KKcy = CQa2T6G3uM.getSkillSubState();
	switch(CQ5KKcy)
	{
	case 2:
		CQa2T6G3uM.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQa2T6G3uM.sq_IntVectClear();
		CQa2T6G3uM.sq_IntVectPush(CQ5KKcy + 1);
		CQa2T6G3uM.sq_AddSetStatePacket(STATE_HEADONCHARGE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_HeadOnCharge(CQwIquxUq, CQZW3G5gDVW)
{
	if (!CQwIquxUq) return false;
	local CQzvo4HF = sq_GetSkillLevel(CQwIquxUq, SKILL_HEADONCHARGE);
	local CQOggzuuEO = CQwIquxUq.getSkillSubState();
	
	switch(CQZW3G5gDVW)
	{
	case 401:
		sq_AddDrawOnlyAniFromParent(CQwIquxUq, "character/demoniclancer/effect/animation/headoncharge/01_stepstart/headoncharge_stepstart01_stone07.ani", 0 ,0 ,0);
		if(CQwIquxUq.isMyControlObject()) sq_SetMyShake(CQwIquxUq, 3, 200);
		return true;
	case 402:
		sq_CreateDrawOnlyObject(CQwIquxUq, "character/demoniclancer/effect/animation/headoncharge/02_loopstep/loopstep01/headoncharge_loopstep01_stone08.ani", 2, true);
		sq_CreateDrawOnlyObject(CQwIquxUq, "character/demoniclancer/effect/animation/headoncharge/02_loopstep/headoncharge_loopstep01.ani", 2, true);
		if(CQwIquxUq.isMyControlObject()) sq_SetMyShake(CQwIquxUq, 1, 50);
		return true;
	case 407:
		sq_CreateDrawOnlyObject(CQwIquxUq, "character/demoniclancer/effect/animation/headoncharge/02_loopstep/loopstep02/headoncharge_loopstep02_stone08.ani", 2, true);
		sq_CreateDrawOnlyObject(CQwIquxUq, "character/demoniclancer/effect/animation/headoncharge/02_loopstep/headoncharge_loopstep01.ani", 2, true);
		if(CQwIquxUq.isMyControlObject()) sq_SetMyShake(CQwIquxUq, 2, 50);
		return true;
	}
	
	
	return true;
}

function onProcCon_HeadOnCharge(CQ83FWd)
{
	if(!CQ83FWd) return;
	local CQWLgDXBr = CQ83FWd.getSkillSubState();
	ForceUse_ImpactSmash(CQ83FWd, SKILL_DEMONICLANCERSMASH, [11], STATE_DEMONICLANCERSMASH);
}


function appendage_onStart_HeadOnCharge(CQVOF2sAKsc)
{
	
}

