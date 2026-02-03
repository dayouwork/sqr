
function checkExecutableSkill_Siryun(CQfjz6mAjlB1)
{
	if (!CQfjz6mAjlB1) return false;
	local CQu5Zc1Wyar = CQfjz6mAjlB1.sq_IsUseSkill(SKILL_SIRYUN);
	
	if (CQu5Zc1Wyar)
	{
		CQfjz6mAjlB1.sq_AddSetStatePacket(STATE_SIRYUN, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_Siryun(CQMXQyS9646XF)
{
	if (!CQMXQyS9646XF) return false;
	return true;
}

function onSetState_Siryun(CQnC4GrXmk, CQGSQ4TIBpgo, CQhi4l2zz1SwP2, CQpmpWD5Enc)
{
	if(!CQnC4GrXmk) return;

	CQnC4GrXmk.sq_StopMove();
	CQnC4GrXmk.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SIRYUN);
	ChangQingMagicSword(CQnC4GrXmk, "SIRYUN");
	BodyCalldaimus(CQnC4GrXmk, "SIRYUN");
	CQnC4GrXmk.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_Siryun(CQ3lhDYKfiZRy)
{
	if(!CQ3lhDYKfiZRy) return;
	if(!CQ3lhDYKfiZRy.isMyControlObject()) return;
	CQ3lhDYKfiZRy.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onProcCon_Siryun(CQm8G17QrNq4aS)
{
	if(!CQm8G17QrNq4aS) return;
	useDrawSwordSkillCount(CQm8G17QrNq4aS, CQm8G17QrNq4aS.getCurrentSkillIndex());	
}

function onKeyFrameFlag_Siryun(CQaBnkKkKY1, CQ5FMep2bA)
{
	if (!CQaBnkKkKY1) return false;
	local CQwpyPbpPV9p = sq_GetSkillLevel(CQaBnkKkKY1, SKILL_SIRYUN);
	switch(CQ5FMep2bA)
	{
	case 1:
		if(CQaBnkKkKY1.isMyControlObject())
		{
			CQaBnkKkKY1.sq_StartWrite();
			CQaBnkKkKY1.sq_WriteDword(SKILL_SIRYUN);
			CQaBnkKkKY1.sq_WriteDword(CQaBnkKkKY1.sq_GetBonusRateWithPassive(SKILL_SIRYUN, STATE_SIRYUN, 0,1.0));	
			CQaBnkKkKY1.sq_WriteDword(CQaBnkKkKY1.sq_GetLevelData(SKILL_SIRYUN, 2, CQwpyPbpPV9p));		
			CQaBnkKkKY1.sq_SendCreatePassiveObjectPacket(24381, 0, 120, 0, 50);
		}
		break;
	}
	return true;
}


function ChangQingATSwordmanFun1Siryun(CQZQNN9U5xIwr3, CQzzygO1uIk)
{
	local CQO9dqQFC6GgY = sq_GetCustomAttackInfo(CQZQNN9U5xIwr3, 0);
	sq_SetCurrentAttackBonusRate(CQO9dqQFC6GgY, CQzzygO1uIk.readDword());
	sq_SetCurrentAttackInfo(CQZQNN9U5xIwr3, CQO9dqQFC6GgY);
	
	setCurrentAnimationFromCutomIndex(CQZQNN9U5xIwr3, 0);
	CQZQNN9U5xIwr3.sq_SetMoveParticle( "particle/siryun.ptl", 0.0, 0.0);
	CQZQNN9U5xIwr3.sq_SetMaxHitCounterPerObject(CQzzygO1uIk.readDword());
	CQZQNN9U5xIwr3.setTimeEvent(0, 100, 0, true);

}


function ChangQingATSwordmanFun4Siryun(CQ8NAIhuql, CQWGxCNfFaVX, CQVEXfPB93eBz1)
{
	switch(CQWGxCNfFaVX)
	{
	case 0:
		CQ8NAIhuql.resetHitObjectList();
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3Siryun(CQYweUwAak4)
{
	if(CQYweUwAak4.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQYweUwAak4);
}

