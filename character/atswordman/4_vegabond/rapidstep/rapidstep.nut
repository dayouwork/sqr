


function checkExecutableSkill_RapidStep(CQ859L788IHf)
{
	if (!CQ859L788IHf) return false;
	local CQWXP8IZQ5b25V = CQ859L788IHf.sq_IsUseSkill(SKILL_RAPIDSTEP);
	
	if (CQWXP8IZQ5b25V)
	{
		CQ859L788IHf.sq_AddSetStatePacket(STATE_RAPIDSTEP, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_RapidStep(CQVAxYqsGlV)
{
	if (!CQVAxYqsGlV) return false;
	return true;
}

function onSetState_RapidStep(CQYuZiglcaeAX, CQSUzJB4a3, CQfkZ5OJ1UpE, CQu6wxQqWpReJX)
{
	if(!CQYuZiglcaeAX) return;
	local CQMC5y3hL1A = sq_GetSkillLevel(CQYuZiglcaeAX, SKILL_RAPIDSTEP);

	CQYuZiglcaeAX.sq_StopMove();
	CQYuZiglcaeAX.sq_PlaySound("SW_GUARD");
	CQYuZiglcaeAX.sq_SetCurrentAnimation(ATSWORDMAN_ANI_RAPIDSTEP_BODY);
	
	CQYuZiglcaeAX.getVar("pos").clear_vector();
	CQYuZiglcaeAX.getVar("pos").push_vector(CQYuZiglcaeAX.getXPos());
	CQYuZiglcaeAX.getVar("pos").push_vector(sq_GetDistancePos(CQYuZiglcaeAX.getXPos(), CQYuZiglcaeAX.getDirection(), CQYuZiglcaeAX.sq_GetIntData(SKILL_RAPIDSTEP, 0)));
	CQYuZiglcaeAX.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_RapidStep(CQnSEFFHnbzhK)
{
	if(!CQnSEFFHnbzhK) return;
	if(!CQnSEFFHnbzhK.isMyControlObject()) return;
	CQnSEFFHnbzhK.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onEndState_RapidStep(CQGij3toAi, CQhmHlzn6NmC)
{
	if(!CQGij3toAi) return;
	if(CQhmHlzn6NmC != STATE_RAPIDSTEP)
		sq_SimpleMoveToNearMovablePos(CQGij3toAi, 900);
}

function onProc_RapidStep(CQpTUr5MoYMFGO)
{
	if(!CQpTUr5MoYMFGO) return;
	
	local CQ37HSHDBPt = CQpTUr5MoYMFGO.getVar("pos").get_vector(0);
	local CQqBnMnyzV8eE = CQpTUr5MoYMFGO.getVar("pos").get_vector(1);
	local CQKFMjddHx = sq_GetCurrentAnimation(CQpTUr5MoYMFGO);
	local CQTpuwXVfIjh = sq_GetCurrentFrameIndex(CQpTUr5MoYMFGO);
	
	local CQsEfOaPs5F5us = CQKFMjddHx.getDelaySum(0, 7);
	local CQ6wABUx2lY = CQpTUr5MoYMFGO.sq_GetStateTimer();
	local CQexcgf7vaCFi = sq_GetUniformVelocity(CQ37HSHDBPt, CQqBnMnyzV8eE, CQ6wABUx2lY, CQsEfOaPs5F5us);
	if(CQpTUr5MoYMFGO.isMovablePos(CQexcgf7vaCFi, CQpTUr5MoYMFGO.getYPos()))
		sq_setCurrentAxisPos(CQpTUr5MoYMFGO, 0, CQexcgf7vaCFi);
	if(CQTpuwXVfIjh < 5)
		sq_setCurrentAxisPos(CQpTUr5MoYMFGO, 2, sq_GetUniformVelocity(0, 20, CQ6wABUx2lY, CQKFMjddHx.getDelaySum(0, 4)));
	else
		sq_setCurrentAxisPos(CQpTUr5MoYMFGO, 2, sq_GetUniformVelocity(20, 0, CQ6wABUx2lY - CQKFMjddHx.getDelaySum(0, 4), CQKFMjddHx.getDelaySum(5, 7)));
}

function onKeyFrameFlag_RapidStep(CQPdAmAZZ3wE, CQ9McsewjU3soV)
{
	if (!CQPdAmAZZ3wE) return false;
	local CQtHCCTTupi = sq_GetSkillLevel(CQPdAmAZZ3wE, SKILL_RAPIDSTEP);
	local CQBaed2L71fnq = sq_GetCurrentFrameIndex(CQPdAmAZZ3wE);
	if(CQBaed2L71fnq < 9)
	{
		if(CQPdAmAZZ3wE.isMyControlObject())
		{
			sq_SetMyShake(CQPdAmAZZ3wE, 2, 100);
			CQPdAmAZZ3wE.sq_StartWrite();
			CQPdAmAZZ3wE.sq_WriteDword(SKILL_RAPIDSTEP);
			CQPdAmAZZ3wE.sq_WriteDword(CQPdAmAZZ3wE.sq_GetBonusRateWithPassive(SKILL_RAPIDSTEP, STATE_RAPIDSTEP, 0,1.0));	
			CQPdAmAZZ3wE.sq_WriteDword(CQBaed2L71fnq);
			CQPdAmAZZ3wE.sq_WriteDword(CQPdAmAZZ3wE.sq_GetIntData(SKILL_RAPIDSTEP, 1));							
			CQPdAmAZZ3wE.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 40);
		} 
	}
	return true;
}


function ChangQingATSwordmanFun1RapidStep(CQve6nDaqb, CQDcspWmFSl8)
{
	local CQRfTL73xNJNbC = sq_GetCustomAttackInfo(CQve6nDaqb, 168);
	sq_SetCurrentAttackBonusRate(CQRfTL73xNJNbC, CQDcspWmFSl8.readDword());
	sq_SetCurrentAttackInfo(CQve6nDaqb, CQRfTL73xNJNbC);
	setCurrentAnimationFromCutomIndex(CQve6nDaqb, 325 + CQDcspWmFSl8.readDword());
	changQingATSwordmanMyAnimationS(CQve6nDaqb, CQDcspWmFSl8.readDword()*0.01);
}


function ChangQingATSwordmanFun3RapidStep(CQi1K8KHaYn)
{
	if(CQi1K8KHaYn.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQi1K8KHaYn);
}
