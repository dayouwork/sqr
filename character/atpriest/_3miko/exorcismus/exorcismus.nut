
function checkExecutableSkill_Exorcismus(CQvUjd5x)
{
	if (!CQvUjd5x) return false;
	local CQDkGbHCvK = CQvUjd5x.sq_IsUseSkill(SKILL_EXORCISMUS);
	
	if (CQDkGbHCvK)
	{
		CQvUjd5x.sq_IntVectClear();
		CQvUjd5x.sq_IntVectPush(0);
		CQvUjd5x.sq_AddSetStatePacket(STATE_EXORCISMUS, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Exorcismus(CQR6npuIOjLp)
{
	if (!CQR6npuIOjLp) return false;
	return true;
}

function onSetState_Exorcismus(CQiCMLcwj, CQ1Su7X6uH1, CQjifYsKCg, CQEmyumEmu84)
{
	if(!CQiCMLcwj) return;
	local CQ4TdHRkD = CQiCMLcwj.sq_GetVectorData(CQjifYsKCg, 0);
	CQiCMLcwj.setSkillSubState(CQ4TdHRkD);
	local CQQ7A5V2zfk = sq_GetSkillLevel(CQiCMLcwj, SKILL_EXORCISMUS);
	
	CQiCMLcwj.sq_StopMove();
	switch(CQ4TdHRkD)
	{
	case 0:
		CQiCMLcwj.sq_SetCurrentAnimation(ANI_6_EXORCISMUS_START_BODY);
		break;
	case 1:
		CQiCMLcwj.sq_SetCurrentAnimation(ANI_6_EXORCISMUS_LOOP_BODY);
		local CQwk7SpTHqy5 = CQiCMLcwj.sq_GetLevelData(SKILL_EXORCISMUS, 2, CQQ7A5V2zfk);;
		CQiCMLcwj.sq_SetStaticMoveInfo(0, CQwk7SpTHqy5, CQwk7SpTHqy5, true);
		CQiCMLcwj.sq_SetStaticMoveInfo(1, CQwk7SpTHqy5, CQwk7SpTHqy5, true);
		CQiCMLcwj.sq_SetMoveDirection(CQiCMLcwj.getDirection(), ENUM_DIRECTION_NEUTRAL);
		
		local CQOdHYyiKdv = CQiCMLcwj.sq_GetLevelData(SKILL_EXORCISMUS, 1, CQQ7A5V2zfk);	
		local CQN7gAXMzb = CQiCMLcwj.sq_GetIntData(SKILL_EXORCISMUS, 1);				
		CQiCMLcwj.setTimeEvent(0, CQN7gAXMzb, CQOdHYyiKdv, false);
		
		break;
	case 2:
		CQiCMLcwj.sq_SetCurrentAnimation(ANI_6_EXORCISMUS_END_BODY);
		break;
	}
	CQiCMLcwj.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function getScrollBasisPos_Exorcismus(CQk1jQzMN1)
{
	if (!CQk1jQzMN1) return false;
	if (!CQk1jQzMN1.isMyControlObject()) return false;
	local CQGbFdADoO = CQk1jQzMN1.getSkillSubState();
	local CQhhbbxbB6cf = CQk1jQzMN1.sq_GetCurrentAni();
	local CQp4Np5dz = sq_GetCurrentTime(CQhhbbxbB6cf);
	local CQ3ZtLJVHaq = CQhhbbxbB6cf.getDelaySum(false);
	local CQqP97it = CQk1jQzMN1.getXPos();
	local CQKAPYYcIm = sq_GetDistancePos(CQqP97it, CQk1jQzMN1.getDirection(), 250);
	local CQTu9u773G9Q = CQk1jQzMN1.getYPos();
	if(CQGbFdADoO == 0)
	{
		local CQsUOHsOb = sq_GetUniformVelocity(CQqP97it, CQKAPYYcIm, CQp4Np5dz, CQ3ZtLJVHaq);
		CQk1jQzMN1.sq_SetCameraScrollPosition(CQsUOHsOb, CQTu9u773G9Q, 0);
	}
	else if(CQGbFdADoO == 1)
		CQk1jQzMN1.sq_SetCameraScrollPosition(CQKAPYYcIm, CQTu9u773G9Q, 0);
	else if(CQGbFdADoO == 2)
	{
		local CQsUOHsOb = sq_GetUniformVelocity(CQKAPYYcIm, CQqP97it, CQp4Np5dz, CQ3ZtLJVHaq);
		CQk1jQzMN1.sq_SetCameraScrollPosition(CQsUOHsOb, CQTu9u773G9Q, 0);
	}
	return true;
}

function onTimeEvent_Exorcismus(CQe6ZzRT, CQXCwtVLiN, CQxS5FIa7YVA)
{
	if(!CQe6ZzRT) return false;
	local CQtoE2Qmq = sq_GetSkillLevel(CQe6ZzRT, SKILL_EXORCISMUS);
	local CQBqjT33 = CQe6ZzRT.sq_GetLevelData(SKILL_EXORCISMUS, 1, CQtoE2Qmq);	
	
	if(CQe6ZzRT.isMyControlObject())
	{
		local CQYlEeFHx = CQe6ZzRT.sq_GetBonusRateWithPassive(SKILL_EXORCISMUS, STATE_EXORCISMUS, 0,1.0);
			
		CQe6ZzRT.sq_StartWrite();
		CQe6ZzRT.sq_WriteDword(SKILL_EXORCISMUS);
		CQe6ZzRT.sq_WriteDword(CQYlEeFHx);
		CQe6ZzRT.sq_WriteDword(CQxS5FIa7YVA - 1);
		CQe6ZzRT.sq_WriteDword(CQe6ZzRT.sq_GetIntData(SKILL_EXORCISMUS, 3));
		CQe6ZzRT.sq_SendCreatePassiveObjectPacket(24382, 0, 111, 0, 88);
	}
	
	if(CQxS5FIa7YVA >= CQBqjT33)
	{
		if(CQe6ZzRT.isMyControlObject())
		{
			CQe6ZzRT.sq_IntVectClear();
			CQe6ZzRT.sq_IntVectPush(2);
			CQe6ZzRT.sq_AddSetStatePacket(STATE_EXORCISMUS, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		return true;
	}
	return false;
}

function onEndCurrentAni_Exorcismus(CQS8jAtiaIR)
{
	if(!CQS8jAtiaIR) return;
	if(!CQS8jAtiaIR.isMyControlObject()) return;
	local CQfBHMzg = CQS8jAtiaIR.getSkillSubState();
	switch(CQfBHMzg)
	{
	case 2:
		CQS8jAtiaIR.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQS8jAtiaIR.sq_IntVectClear();
		CQS8jAtiaIR.sq_IntVectPush(CQfBHMzg + 1);
		CQS8jAtiaIR.sq_AddSetStatePacket(STATE_EXORCISMUS, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_Exorcismus(CQuFnh4MWQ, CQMpMQGiLaLV, CQnQuObvn)
{
	if(!CQuFnh4MWQ) return;
	if(CQMpMQGiLaLV != SKILL_EXORCISMUS) return;
	CQuFnh4MWQ.setDirection(sq_GetOppositeDirection(CQuFnh4MWQ.getDirection()));
}

function onProcCon_Exorcismus(CQGzfV9dAmM)
{
	if(!CQGzfV9dAmM) return;
	local CQh9yRZS = CQGzfV9dAmM.getSkillSubState();
	if(CQh9yRZS != 1) return;
	sq_SetKeyxEnable(CQGzfV9dAmM, E_JUMP_COMMAND, true);
	if(sq_IsEnterCommand(CQGzfV9dAmM, E_JUMP_COMMAND))
	{
		CQGzfV9dAmM.sq_IntVectClear();
		CQGzfV9dAmM.sq_IntVectPush(2);
		CQGzfV9dAmM.sq_AddSetStatePacket(STATE_EXORCISMUS, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	
	sq_SetKeyxEnable(CQGzfV9dAmM, E_SKILL_COMMAND, true);
	if(sq_IsEnterCommand(CQGzfV9dAmM, E_SKILL_COMMAND) && IsIntervalEx(CQGzfV9dAmM, "ExorcisInter",150))
	{
		sq_BinaryStartWrite();
		sq_SendChangeSkillEffectPacket(CQGzfV9dAmM, SKILL_EXORCISMUS);
	}
}



function po_onEndCurrentAni_Exorcismus(CQpNdmaWi1)
{
    if(CQpNdmaWi1.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQpNdmaWi1);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_EXORCISMUS, po_onEndCurrentAni_Exorcismus);


function po_onAttack_Exorcismus(CQ3MAaUxVbsh, CQqHcXfCQ, CQKaC9AIGdF, CQTrebew)
{
	if(!CQqHcXfCQ || CQTrebew) return 0;
	onAttack_TalismanChange(CQ3MAaUxVbsh, CQqHcXfCQ, CQKaC9AIGdF, CQTrebew);
	local CQsY6pk6sP = sq_GetCenterZPos(CQKaC9AIGdF) - CQqHcXfCQ.getZPos();
	local CQ6RsK1L28wI = "passiveobject/changqing_751675335_new/atpriest/animation/atexorcismus/exorcismus_hitpass.ani";
	sq_AddDrawOnlyAniFromParent(CQqHcXfCQ, CQ6RsK1L28wI, 0 , 0, CQsY6pk6sP);
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_EXORCISMUS, po_onAttack_Exorcismus);


