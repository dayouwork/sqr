
function checkExecutableSkill_ThreeSide(CQG91G39A2uNCk)
{
	if (!CQG91G39A2uNCk) return false;
	local CQhNi3FXTn9 = CQG91G39A2uNCk.sq_IsUseSkill(SKILL_THREESIDE);
	
	if (CQhNi3FXTn9)
	{
		CQG91G39A2uNCk.sq_IntVectClear();
		CQG91G39A2uNCk.sq_IntVectPush(0);
		CQG91G39A2uNCk.sq_AddSetStatePacket(STATE_THREESIDE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ThreeSide(CQpGfltIoFIsV)
{
	if (!CQpGfltIoFIsV) return false;
	return true;
}

function onSetState_ThreeSide(CQ3aSWzzBf, CQqeYSL6wvHn, CQKcS1EsHAbkI4, CQTfYjnQf9V)
{
	if(!CQ3aSWzzBf) return;
	local CQs1CwdkIredO = CQ3aSWzzBf.sq_GetVectorData(CQKcS1EsHAbkI4, 0);
	CQ3aSWzzBf.setSkillSubState(CQs1CwdkIredO);
	local CQ6JrPXJ2O = sq_GetSkillLevel(CQ3aSWzzBf, SKILL_THREESIDE);

	CQ3aSWzzBf.sq_StopMove();
	switch(CQs1CwdkIredO)
	{
	case 0:
		CQ3aSWzzBf.sq_PlaySound("SW_THREE_SIDE");
		CQ3aSWzzBf.sq_SetCurrentAnimation(ATSWORDMAN_ANI_THREESIDEEX);
		if(CQ3aSWzzBf.isMyControlObject())
			CQ3aSWzzBf.getVar("ThreeSide").setBool(0, false);
		break;
	case 1:
		CQ3aSWzzBf.sq_SetCurrentAnimation(ATSWORDMAN_ANI_AFTER_THREESIDE);
		break;
	case 2:
		CQ3aSWzzBf.sq_SetCurrentAnimation(ATSWORDMAN_ANI_AFTER_THREESIDEEX);
		break;
	}
	CQ3aSWzzBf.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_THREESIDE);
	CQ3aSWzzBf.sq_SetCurrentAttackBonusRate(CQ3aSWzzBf.sq_GetBonusRateWithPassive(SKILL_THREESIDE, STATE_THREESIDE, 0,1.0));
	CQ3aSWzzBf.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_ThreeSide(CQes7Bapt6pL)
{
	if(!CQes7Bapt6pL) return;
	if(!CQes7Bapt6pL.isMyControlObject()) return;
	local CQXrIgjUZwRPE2 = CQes7Bapt6pL.getSkillSubState();
	switch(CQXrIgjUZwRPE2)
	{
	case 1:
	case 2:
		CQes7Bapt6pL.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 0:
		CQes7Bapt6pL.sq_IntVectClear();
		CQes7Bapt6pL.sq_IntVectPush(CQes7Bapt6pL.getVar("ThreeSide").getBool(0) ? 2:1);
		CQes7Bapt6pL.sq_AddSetStatePacket(STATE_THREESIDE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_ThreeSide(CQxYlqM1jKA, CQtRKsAFS4zqa)
{
	if (!CQxYlqM1jKA) return false;
	local CQB2TCeu7qLz = sq_GetSkillLevel(CQxYlqM1jKA, SKILL_THREESIDE);
	local CQvKKfkRqHmdez = CQxYlqM1jKA.getSkillSubState();
	switch(CQtRKsAFS4zqa)
	{
	case 400:
		break;
	case 403:
		if(CQxYlqM1jKA.isMyControlObject())
		{
			CQxYlqM1jKA.sq_StartWrite();
			CQxYlqM1jKA.sq_WriteDword(SKILL_THREESIDE);
			CQxYlqM1jKA.sq_WriteDword(CQxYlqM1jKA.sq_GetBonusRateWithPassive(SKILL_THREESIDE, STATE_THREESIDE, 1,1.0));	
			CQxYlqM1jKA.sq_WriteDword(CQxYlqM1jKA.sq_GetIntData(SKILL_THREESIDE, 0));							
			CQxYlqM1jKA.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		}
		break;
	}
	return true;
}

function onProcCon_ThreeSide(CQDIqn2BNgM)
{
	if(!CQDIqn2BNgM) return;
	if(CQDIqn2BNgM.getSkillSubState() == 0)
	{
		CQDIqn2BNgM.setSkillCommandEnable(SKILL_THREESIDE, true);		
		local CQRW3EiAxntLW = CQDIqn2BNgM.sq_IsEnterSkill(SKILL_THREESIDE);
		if(CQRW3EiAxntLW != -1)
			CQDIqn2BNgM.getVar("ThreeSide").setBool(0, true);
	}
}


function ChangQingATSwordmanFun1ThreeSide(CQiyoLYYJF, CQ1ng878Rfsu)
{
	local CQUjFvKPWvjqQ6 = sq_GetCustomAttackInfo(CQiyoLYYJF, 165);
	sq_SetCurrentAttackBonusRate(CQUjFvKPWvjqQ6, CQ1ng878Rfsu.readDword());
	sq_SetCurrentAttackInfo(CQiyoLYYJF, CQUjFvKPWvjqQ6);
	setCurrentAnimationFromCutomIndex(CQiyoLYYJF, 323);
}


function ChangQingATSwordmanFun3ThreeSide(CQH5bior3AF)
{
	if(CQH5bior3AF.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQH5bior3AF);
}
