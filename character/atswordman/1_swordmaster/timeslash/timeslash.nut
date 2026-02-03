
function checkExecutableSkill_TimeSlash(CQQTXW2QYR)
{
	if (!CQQTXW2QYR) return false;
	local CQL7xDD5Iu7s = CQQTXW2QYR.sq_IsUseSkill(SKILL_TIMESLASH);
	
	if (CQL7xDD5Iu7s)
	{
		CQQTXW2QYR.sq_IntVectClear();
		CQQTXW2QYR.sq_IntVectPush(0);
		CQQTXW2QYR.sq_AddSetStatePacket(STATE_TIMESLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_TimeSlash(CQlVX2tJhDsWyo)
{
	if (!CQlVX2tJhDsWyo) return false;
	return true;
}

function onSetState_TimeSlash(CQIDekzpydj, CQ7o6e4jZWFkn, CQrqaPG1UC, CQClkNboS8XB)
{
	if(!CQIDekzpydj) return;
	local CQc8Jh9nlewHcn = CQIDekzpydj.sq_GetVectorData(CQrqaPG1UC, 0);
	CQIDekzpydj.setSkillSubState(CQc8Jh9nlewHcn);
	local CQABmqZfpL3 = sq_GetSkillLevel(CQIDekzpydj, SKILL_TIMESLASH);

	CQIDekzpydj.sq_StopMove();
	switch(CQc8Jh9nlewHcn)
	{
	case 0:
		if(CQABmqZfpL3 > 2)
			sq_SendMessage(CQIDekzpydj, OBJECT_MESSAGE_INVINCIBLE, 1, 0);
		
		CQIDekzpydj.sq_SetCurrentAnimation(ATSWORDMAN_ANI_TIMESLASHSTART);
		ChangQingMagicSword(CQIDekzpydj, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_TIMESLASHSTART]);
		break;
	case 1:
		CQIDekzpydj.sq_SetCurrentAnimation(ATSWORDMAN_ANI_TIMESLASHCHARGE);
		ChangQingMagicSword(CQIDekzpydj, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_TIMESLASHCHARGE]);
		destroyObjectByVar(CQIDekzpydj, "timeslash_ground");
		local CQdFHIEDNTiWY = sq_CreateDrawOnlyObject(CQIDekzpydj, "passiveobject/changqing_751675335_new/atswordman/animation/attimeslash/start_timeslash_ground.ani", 2, false);
		CQIDekzpydj.getVar("timeslash_ground").push_obj_vector(CQdFHIEDNTiWY);
		
		sq_CreateParticle("character/swordman/effect/particle/timeslashstone.ptl",CQIDekzpydj,0,0,0,true,100,500,100);
		
		if(CQIDekzpydj.isMyControlObject())
		{
			local CQyEUVnyeQ = CQIDekzpydj.getVar();
			local CQNa1fdYJJPm = sq_flashScreen(CQIDekzpydj, 220, 100060, 103, 150 , sq_RGB(0,0,0), GRAPHICEFFECT_NONE, 2);
			CQyEUVnyeQ.setObject(0,CQNa1fdYJJPm);
		}
		break;
	case 2:
		CQIDekzpydj.sq_SetCurrentAnimation(ATSWORDMAN_ANI_TIMESLASHSLASH);
		ChangQingMagicSword(CQIDekzpydj, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_TIMESLASHSLASH]);
		sq_RemoveParticle("character/swordman/effect/particle/timeslashstone.ptl",CQIDekzpydj);
		break;
	case 3:
		CQIDekzpydj.sq_SetCurrentAnimation(ATSWORDMAN_ANI_TIMESLASHEXP);
		ChangQingMagicSword(CQIDekzpydj, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_TIMESLASHEXP]);
		destroyObjectByVar(CQIDekzpydj, "timeslash_ground");
		
		if(CQIDekzpydj.isMyControlObject())
		{
			CQIDekzpydj.sq_SetShake(CQIDekzpydj, 9, CQIDekzpydj.getCurrentAnimation().getDelaySum(0, 14));
			sq_setFullScreenEffect(CQIDekzpydj,"character/swordman/effect/animation/attimeslash/finish_timeslash_crack.ani");
			
			local CQyEUVnyeQ = CQIDekzpydj.getVar();
			local CQNa1fdYJJPm = sq_flashScreen(CQIDekzpydj,0,1060,103,255,sq_RGB(0,0,0),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_NORMAL);
			CQyEUVnyeQ.setObject(1, CQNa1fdYJJPm);
			
			CQIDekzpydj.sq_StartWrite();
			CQIDekzpydj.sq_WriteDword(SKILL_TIMESLASH);
			CQIDekzpydj.sq_WriteDword(55);
			CQIDekzpydj.sq_WriteDword(CQIDekzpydj.sq_GetBonusRateWithPassive(SKILL_TIMESLASH, STATE_TIMESLASH, 1,1.0));
			CQIDekzpydj.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		}
		
		if(CQABmqZfpL3 < 6) break;
		local CQgfSZkr4Gn18 = CNSquirrelAppendage.sq_AppendAppendage(CQIDekzpydj, CQIDekzpydj, SKILL_TIMESLASH, false, "character/atswordman/1_swordmaster/timeslash/ap_timeslash.nut", false);
		local CQo1Y917bR = sq_GetLevelData(CQIDekzpydj, SKILL_TIMESLASH, 3, CQABmqZfpL3);
		local CQ2JVvSZXyWP = sq_GetLevelData(CQIDekzpydj, SKILL_TIMESLASH, 4, CQABmqZfpL3);	
		local CQksYorskD6 = sq_GetLevelData(CQIDekzpydj, SKILL_TIMESLASH, 6, CQABmqZfpL3);
		CQIDekzpydj.addSkillLevelAppendage(SKILL_DRAWSWORD, CQ2JVvSZXyWP, CQo1Y917bR);
		if (CQgfSZkr4Gn18 != null)
		{
			CQgfSZkr4Gn18.sq_SetValidTime(CQo1Y917bR);
			CQgfSZkr4Gn18.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQIDekzpydj), SKILL_TIMESLASH, CQABmqZfpL3);
			CQgfSZkr4Gn18.setEnableIsBuff(true);
			CNSquirrelAppendage.sq_Append(CQgfSZkr4Gn18, CQIDekzpydj, CQIDekzpydj, true);
			
			if(CQABmqZfpL3 < 8)
				break;
			local CQarVK6TDdEmd = CQgfSZkr4Gn18.sq_getChangeStatus("Timeslash");
			if(!CQarVK6TDdEmd)
				CQarVK6TDdEmd = CQgfSZkr4Gn18.sq_AddChangeStatus("Timeslash",CQIDekzpydj, CQIDekzpydj, 0, 49, false, CQksYorskD6 );
			if(CQarVK6TDdEmd)
			{
				CQksYorskD6 = CQksYorskD6 * -0.01;
				CQarVK6TDdEmd.clearParameter();
				CQarVK6TDdEmd.addParameter(49, false, CQksYorskD6.tofloat());
			}
		}
			
		break;
	}
	CQIDekzpydj.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndState_TimeSlash(CQ5Yr6J48W, CQwR7ciJQCDd)
{
	if(!CQ5Yr6J48W) return;
	if(CQwR7ciJQCDd != STATE_TIMESLASH)
	{
		sq_RemoveParticle("character/swordman/effect/particle/timeslashstone.ptl",CQ5Yr6J48W);
		destroyObjectByVar(CQ5Yr6J48W, "timeslash_ground");
			
		if(sq_GetSkillLevel(CQ5Yr6J48W, SKILL_TIMESLASH) > 2)
			sq_SendMessage(CQ5Yr6J48W, OBJECT_MESSAGE_INVINCIBLE, 0, 0);
		
		if(!CQ5Yr6J48W.isMyControlObject()) return;
		for(local CQZ2IuYqM8c16p = 0; CQZ2IuYqM8c16p < 2; CQZ2IuYqM8c16p++)
		{
			local CQzKlG8hceZ = CQ5Yr6J48W.getVar().getObject(CQZ2IuYqM8c16p);
			if(CQzKlG8hceZ)
			{
				local CQOIL4LHsLqPV = sq_GetCNRDObjectToFlashScreen(CQzKlG8hceZ);
				if(CQOIL4LHsLqPV)
					CQOIL4LHsLqPV.fadeOut();
			}
		}
	}
}

function onEndCurrentAni_TimeSlash(CQ8tqlqogT)
{
	if(!CQ8tqlqogT) return;
	if(!CQ8tqlqogT.isMyControlObject()) return;
	local CQWbKWgbtQum = CQ8tqlqogT.getSkillSubState();
	switch(CQWbKWgbtQum)
	{
	case 3:
		CQ8tqlqogT.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ8tqlqogT.sq_IntVectClear();
		CQ8tqlqogT.sq_IntVectPush(CQWbKWgbtQum + 1);
		CQ8tqlqogT.sq_AddSetStatePacket(STATE_TIMESLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function getScrollBasisPos_TimeSlash(CQVhqDBMZJ9wLU)
{
	if (!CQVhqDBMZJ9wLU) return;
	local CQY431ODnhI = CQVhqDBMZJ9wLU.getSkillSubState();
	local CQS5okQtAokRZ = CQVhqDBMZJ9wLU.getCurrentAnimation();
	if (CQVhqDBMZJ9wLU.isMyControlObject())
	{
		local CQfXgehdTG = sq_GetDistancePos(CQVhqDBMZJ9wLU.getXPos(), CQVhqDBMZJ9wLU.getDirection(), 200);
		local CQuAFPFVoRbX = CQVhqDBMZJ9wLU.getXPos();

		if (CQY431ODnhI == 1)
		{
			local CQMubNtOByVSHb = CQVhqDBMZJ9wLU.sq_GetStateTimer();
			CQuAFPFVoRbX = sq_GetUniformVelocity(CQuAFPFVoRbX, CQfXgehdTG, CQMubNtOByVSHb, CQS5okQtAokRZ.getDelaySum(0, 1));
		}
		else if(CQY431ODnhI == 3)
		{
			local CQMubNtOByVSHb = CQVhqDBMZJ9wLU.sq_GetStateTimer();
			CQuAFPFVoRbX = sq_GetUniformVelocity(CQfXgehdTG, CQuAFPFVoRbX, CQMubNtOByVSHb, CQS5okQtAokRZ.getDelaySum(0, 1));
		}
		else if(CQY431ODnhI == 2)
		{
			CQuAFPFVoRbX = CQfXgehdTG;
		}
		CQVhqDBMZJ9wLU.sq_SetCameraScrollPosition(CQuAFPFVoRbX, CQVhqDBMZJ9wLU.getYPos(), 0);
		return true;
	}

	return false;
}

function onKeyFrameFlag_TimeSlash(CQGkvq57Hd5wa, CQh6BIHZfW)
{
	if (!CQGkvq57Hd5wa) return false;
	local CQpCtCuwIXRg = sq_GetSkillLevel(CQGkvq57Hd5wa, SKILL_TIMESLASH);
	local CQKS9fdT38A4iR = CQGkvq57Hd5wa.getSkillSubState();
	switch(CQh6BIHZfW)
	{
	case 1:
		if(CQKS9fdT38A4iR == 1)
		{
			sq_AddDrawOnlyAniFromParent(CQGkvq57Hd5wa, "character/swordman/effect/animation/attimeslash/charge_timeslash_cutin_face.ani", 0 ,0 ,0);
			sq_AddDrawOnlyAniFromParent(CQGkvq57Hd5wa, "character/swordman/effect/animation/attimeslash/charge_timeslash_cutin_effect.ani", 0 ,0 ,0);
		}
		if(CQKS9fdT38A4iR != 3 && CQGkvq57Hd5wa.isMyControlObject())
		{
			CQGkvq57Hd5wa.sq_SetShake(CQGkvq57Hd5wa, 4,150);
			sq_flashScreen(CQGkvq57Hd5wa, 0, 60, 0, 102, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
			
			if(CQKS9fdT38A4iR != 2) break;
			CQGkvq57Hd5wa.sq_StartWrite();
			CQGkvq57Hd5wa.sq_WriteDword(SKILL_TIMESLASH);
			CQGkvq57Hd5wa.sq_WriteDword(56);
			CQGkvq57Hd5wa.sq_WriteDword(CQGkvq57Hd5wa.sq_GetBonusRateWithPassive(SKILL_TIMESLASH, STATE_TIMESLASH, 0,1.0));
			CQGkvq57Hd5wa.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		} 
		break;
	}
	return true;
}

function onProcCon_TimeSlash(CQTiPUXLyezXr)
{
	if(!CQTiPUXLyezXr) return;
	useDrawSwordSkillCount(CQTiPUXLyezXr, CQTiPUXLyezXr.getCurrentSkillIndex());	
}


function ChangQingATSwordmanFun1TimeSlash(CQsqzEaEXL, CQ5lZZUmjkmp)
{
	local CQw8z9f3SQMwq = CQ5lZZUmjkmp.readDword();
	local CQZBZvCG7J = sq_GetCustomAttackInfo(CQsqzEaEXL, CQw8z9f3SQMwq);
	sq_SetCurrentAttackBonusRate(CQZBZvCG7J, CQ5lZZUmjkmp.readDword());
	sq_SetCurrentAttackInfo(CQsqzEaEXL, CQZBZvCG7J);
	setCurrentAnimationFromCutomIndex(CQsqzEaEXL, 76);
	CQsqzEaEXL.getVar().push_vector(CQw8z9f3SQMwq);
}


function ChangQingATSwordmanFun3TimeSlash(CQzFworiqh8b)
{
	if(CQzFworiqh8b.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQzFworiqh8b);
}


function ChangQingATSwordmanFun6TimeSlash(CQOp4JTgNisjbg, CQ8QE62MxGj, CQWzjcDSaRFBn, CQVxHyWvRy)
{
	if(!CQ8QE62MxGj.isObjectType(17)) return 0;
	local CQYdnGldWVCs = CQOp4JTgNisjbg.getTopCharacter();
	if(sq_IsHoldable(CQOp4JTgNisjbg,CQ8QE62MxGj) && CQYdnGldWVCs && CQOp4JTgNisjbg.getVar().get_vector(0) != 55)
	{
		local CQSMG4KC4dwWYf = CNSquirrelAppendage.sq_AppendAppendage(CQ8QE62MxGj, CQYdnGldWVCs, SKILL_TIMESLASH, false, "character/atswordman/1_swordmaster/timeslash/ap_timeslashhold.nut", true);				 
		if(CQSMG4KC4dwWYf) 
			sq_HoldAndDelayDie(CQ8QE62MxGj, CQYdnGldWVCs, true, true, true, 100, 100, ENUM_DIRECTION_NEUTRAL , CQSMG4KC4dwWYf);
	}
    return 0;
}

