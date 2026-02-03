
function checkExecutableSkill_SliceImpact(CQJsuwSZVdwq2q)
{
	if (!CQJsuwSZVdwq2q) return false;
	local CQkIfPrslW3z = CQJsuwSZVdwq2q.sq_IsUseSkill(SKILL_SLICEIMPACT);
	
	if (CQkIfPrslW3z)
	{
		CQJsuwSZVdwq2q.getVar("deepDuskUse").setBool(0, false);
		CQJsuwSZVdwq2q.sq_IntVectClear();
		CQJsuwSZVdwq2q.sq_IntVectPush(0);
		CQJsuwSZVdwq2q.sq_AddSetStatePacket(STATE_SLICEIMPACT, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SliceImpact(CQaWSBTqpPidKs)
{
	if (!CQaWSBTqpPidKs) return false;
	return true;
}

function onSetState_SliceImpact(CQ5vcg2497d, CQwgCqDJwePLL, CQZ3rsYo1I, CQzL7C7hY5JD)
{
	if(!CQ5vcg2497d) return;
	local CQOOIfK1IqnpGw = CQ5vcg2497d.sq_GetVectorData(CQZ3rsYo1I, 0);
	CQ5vcg2497d.setSkillSubState(CQOOIfK1IqnpGw);
	local CQ8t6noDhJB = sq_GetSkillLevel(CQ5vcg2497d, SKILL_SLICEIMPACT);

	CQ5vcg2497d.sq_StopMove();
	switch(CQOOIfK1IqnpGw)
	{
	case 0:
		CQ5vcg2497d.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SLICEIMPACTCAST_BODY);
		Body5Blade(CQ5vcg2497d, "SLICEIMPACTCAST_BODY");
		CQ5vcg2497d.getVar("licenseInfo").clear_vector();
		CQ5vcg2497d.getVar("licenseInfo").push_vector(CQ5vcg2497d.sq_GetBonusRateWithPassive(SKILL_SLICEIMPACT, STATE_SLICEIMPACT, 0,1.0));
		break;
	case 1:
		CQ5vcg2497d.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SLICEIMPACTMOVE_BODY);
		Body5Blade(CQ5vcg2497d, "SLICEIMPACTMOVE_BODY");
		CQ5vcg2497d.getVar("pos").clear_vector();
		CQ5vcg2497d.getVar("pos").push_vector(CQ5vcg2497d.getXPos());
		CQ5vcg2497d.getVar("pos").push_vector(sq_GetDistancePos(CQ5vcg2497d.getXPos(), CQ5vcg2497d.getDirection(), CQ5vcg2497d.sq_GetIntData(SKILL_SLICEIMPACT, 0)));
		CQ5vcg2497d.getVar("pos").push_vector(CQ5vcg2497d.getDirection());
		break;
	case 2:
		CQ5vcg2497d.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SLICEIMPACTATTACK_BODY);
		Body5Blade(CQ5vcg2497d, "SLICEIMPACTATTACK_BODY");
		local CQWbsEbby3WYE = CQ5vcg2497d.getVar("pos").get_vector(2);
		local CQVhTL9fXU = CQWbsEbby3WYE == sq_GetOppositeDirection(CQ5vcg2497d.getDirection()) ? -CQ5vcg2497d.sq_GetIntData(SKILL_SLICEIMPACT, 0)/2:CQ5vcg2497d.sq_GetIntData(SKILL_SLICEIMPACT, 0)/2;
		CQ5vcg2497d.setDirection(CQWbsEbby3WYE);
		CQ5vcg2497d.getVar("licenseInfo").clear_vector();
		if(!CQ5vcg2497d.isMyControlObject()) break;
		sq_SetMyShake(CQ5vcg2497d, 5, 100);
		
		CQ5vcg2497d.sq_StartWrite();
		CQ5vcg2497d.sq_WriteDword(SKILL_SLICEIMPACT);
		CQ5vcg2497d.sq_WriteDword(CQ5vcg2497d.sq_GetBonusRateWithPassive(SKILL_SLICEIMPACT, STATE_SLICEIMPACT, 0,1.0));	
		CQ5vcg2497d.sq_WriteDword(CQ5vcg2497d.sq_GetIntData(SKILL_SLICEIMPACT, 1));										
		CQ5vcg2497d.sq_SendCreatePassiveObjectPacket(24381, 0, -CQVhTL9fXU, 0, 70);
		break;
	}
	CQ5vcg2497d.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_SliceImpact(CQY4K8OBmFE4)
{
	if(!CQY4K8OBmFE4) return;
	if(!CQY4K8OBmFE4.isMyControlObject()) return;
	local CQSZqvQtDRgCuq = CQY4K8OBmFE4.getSkillSubState();
	switch(CQSZqvQtDRgCuq)
	{
	case 2:
		CQY4K8OBmFE4.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQY4K8OBmFE4.sq_IntVectClear();
		CQY4K8OBmFE4.sq_IntVectPush(CQSZqvQtDRgCuq + 1);
		CQY4K8OBmFE4.sq_AddSetStatePacket(STATE_SLICEIMPACT, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onEndState_SliceImpact(CQfA2ihczbD, CQuuoJN8EScpi)
{
	if(!CQfA2ihczbD) return;
	if(!FORCEUSESKILLINFO_LICENSESTATE.rawin(CQuuoJN8EScpi))
		CQfA2ihczbD.getVar("licenseInfo").clear_vector();
}

function onProc_SliceImpact(CQMU26PON9)
{
	if(!CQMU26PON9) return;
	local CQnkoxweeWqY = CQMU26PON9.getSkillSubState();
	switch(CQnkoxweeWqY)
	{
	case 1:
		local CQG6Ry47JP2gtj = sq_GetCurrentAnimation(CQMU26PON9);
		local CQhCDGGLR7u = CQG6Ry47JP2gtj.getDelaySum(0, 1);
		local CQpVv3uaOw9Cb = sq_GetUniformVelocity(CQMU26PON9.getVar("pos").get_vector(0), CQMU26PON9.getVar("pos").get_vector(1), CQMU26PON9.sq_GetStateTimer(), CQhCDGGLR7u);
		if(CQMU26PON9.isMovablePos(CQpVv3uaOw9Cb, CQMU26PON9.getYPos()))
			sq_setCurrentAxisPos(CQMU26PON9, 0, CQpVv3uaOw9Cb);
		CQMU26PON9.getVar("pos").set_vector(2, CQMU26PON9.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQMU26PON9.getDirection()) ? CQMU26PON9.sq_GetInputDirection(0):CQMU26PON9.getDirection());
		break;
	}
}

function onKeyFrameFlag_SliceImpact(CQKDBlcT4LID, CQTotr64n5kpnI)
{
	if (!CQKDBlcT4LID) return false;
	local CQsq8SJHCqH = sq_GetSkillLevel(CQKDBlcT4LID, SKILL_SLICEIMPACT);
	local CQ6lW1UmTHbWU = CQKDBlcT4LID.getSkillSubState();
	switch(CQTotr64n5kpnI)
	{
	case 402:
		sq_AddDrawOnlyAniFromParent(CQKDBlcT4LID, "character/swordman/effect/animation/atsliceimpact/castsmoke_00.ani", 0, 0, 0);
		break;
	case 401:
		
		break;
	}
	return true;
}

function onProcCon_SliceImpact(CQe88UfhFh)
{
	if(!CQe88UfhFh) return;
	local CQXBOaCM9Uek = CQe88UfhFh.getSkillSubState();
	onProcConLicense(CQe88UfhFh);
	
}


function ChangQingATSwordmanFun1SliceImpact(CQxFzXsiQF57Yw, CQPEL9mbMfp)
{
	local CQ9wQbgdcbRHR = sq_GetCustomAttackInfo(CQxFzXsiQF57Yw, 187);
	sq_SetCurrentAttackBonusRate(CQ9wQbgdcbRHR, CQPEL9mbMfp.readDword());
	sq_SetCurrentAttackInfo(CQxFzXsiQF57Yw, CQ9wQbgdcbRHR);
	
	setCurrentAnimationFromCutomIndex(CQxFzXsiQF57Yw, 362);
	changQingATSwordmanMyAnimationS(CQxFzXsiQF57Yw, CQPEL9mbMfp.readDword()*0.01);
}


function ChangQingATSwordmanFun3SliceImpact(CQtx4pDSsS)
{
	if(CQtx4pDSsS.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQtx4pDSsS);
}

