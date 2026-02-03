
function checkExecutableSkill_Jihad(CQAMW26S7BKfOe)
{
	if (!CQAMW26S7BKfOe) return false;
	local CQdH8TJtmcU = CQAMW26S7BKfOe.sq_IsUseSkill(SKILL_JIHAD);
	
	if (CQdH8TJtmcU)
	{
		AIMPOINT_ATSWORDMAN = 82;
		CQAMW26S7BKfOe.sq_IsEnterSkillLastKeyUnits(SKILL_JIHAD);
		CQAMW26S7BKfOe.sq_IntVectClear();
		CQAMW26S7BKfOe.sq_IntVectPush(0);
		CQAMW26S7BKfOe.sq_AddSetStatePacket(STATE_JIHAD, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Jihad(CQyaOro9DtMZP)
{
	if (!CQyaOro9DtMZP) return false;
	return true;
}

function onSetState_Jihad(CQNrlAvCzC, CQbYIM8OEz7i, CQFRlhIzMsaQwz, CQg2LQq6rZj)
{
	if(!CQNrlAvCzC) return;
	local CQoKQOgIKTFfe = CQNrlAvCzC.sq_GetVectorData(CQFRlhIzMsaQwz, 0);
	CQNrlAvCzC.setSkillSubState(CQoKQOgIKTFfe);
	local CQ2I3VBwbE = sq_GetSkillLevel(CQNrlAvCzC, SKILL_JIHAD);

	CQNrlAvCzC.sq_StopMove();
	switch(CQoKQOgIKTFfe)
	{
	case 0:
		CQNrlAvCzC.sq_PlaySound("SW_JIHAD");
		CQNrlAvCzC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_JIHAD_START_BODY);
		local CQmOpROkP2X5 = sq_GetCastTime(CQNrlAvCzC, SKILL_CONGEST, CQ2I3VBwbE);
		local CQJthmQK5jQCmT = sq_GetDelaySum(sq_GetCurrentAnimation(CQNrlAvCzC));
		local CQkbGa3Eio3 = CQJthmQK5jQCmT.tofloat() / CQmOpROkP2X5.tofloat();
		CQNrlAvCzC.sq_SetStaticSpeedInfo(4, 4, 1000, 1000, CQkbGa3Eio3, CQkbGa3Eio3);
		sq_StartDrawCastGauge(CQNrlAvCzC, CQmOpROkP2X5, true);
		break;
	case 1:
		CQNrlAvCzC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_JIHAD_CASTING_BODY);
		CQNrlAvCzC.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		local CQwhhXGUVMiEq = 100;
		CQwhhXGUVMiEq = CQNrlAvCzC.sq_GetDistancePos(CQNrlAvCzC.getXPos(), CQNrlAvCzC.sq_GetDirection(), CQwhhXGUVMiEq);
		local CQZ4F9y2Tvde = 500;
		local CQzZbbxGFuOvlt = 250;
		CQNrlAvCzC.sq_AddAimPointMark(CQwhhXGUVMiEq, CQNrlAvCzC.getYPos(), CQZ4F9y2Tvde, CQzZbbxGFuOvlt);
		break;
	case 2:
		CQNrlAvCzC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_JIHAD_CASTINGEND_BODY);
		CQNrlAvCzC.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		
		if(CQNrlAvCzC.isMyControlObject())
		{
			local CQOPNp5u9Bl = 0;
			local CQ8yyKHRacJ5z = CQNrlAvCzC.sq_GetSkillLoad(SKILL_EVOLVE);
			local CQWU97nN1W = CQNrlAvCzC.sq_GetLevelData(SKILL_JIHAD, 2, CQ2I3VBwbE);
			if(CQ8yyKHRacJ5z)
			{
				local CQVkPYdSYCBF = CQ8yyKHRacJ5z.getRemainLoadNumber();
				if(CQVkPYdSYCBF >= CQWU97nN1W)
					CQVkPYdSYCBF = CQWU97nN1W;
				if(CQNrlAvCzC.sq_GetIntData(SKILL_JIHAD, 5) != 0)	
				{
					CQ8yyKHRacJ5z.decreaseLoadCount(CQWU97nN1W > CQVkPYdSYCBF ? CQVkPYdSYCBF:CQWU97nN1W);
					CQVkPYdSYCBF = CQWU97nN1W;
				}
				CQOPNp5u9Bl += (CQVkPYdSYCBF*CQNrlAvCzC.sq_GetLevelData(SKILL_JIHAD, 3, CQ2I3VBwbE)*0.1).tointeger();
			}
			local CQY69uXYLzrEjr = CQNrlAvCzC.sq_GetAimPosX(CQNrlAvCzC.getXPos(), CQNrlAvCzC.getYPos(), false);
			local CQSCPHa9hs6 = CQNrlAvCzC.sq_GetAimPosY(CQNrlAvCzC.getXPos(), CQNrlAvCzC.getYPos(), false);
			sq_flashScreen(CQNrlAvCzC,400, 0, 0, 191, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			
			if(CQNrlAvCzC.sq_GetIntData(SKILL_JIHAD, 5) != 0)	
			{
				local CQfSx5UCyLEv5 = CQNrlAvCzC.getVar("usiriconMDamager").get_obj_vector(0);
				CQfSx5UCyLEv5 = sq_GetCNRDObjectToCollisionObject(CQfSx5UCyLEv5);
				if(CQfSx5UCyLEv5)
				{
					CQY69uXYLzrEjr = CQfSx5UCyLEv5.getXPos();
					CQSCPHa9hs6 = CQfSx5UCyLEv5.getYPos();
				}
			}
			
			CQNrlAvCzC.sq_StartWrite();
			CQNrlAvCzC.sq_WriteDword(SKILL_JIHAD);
			CQNrlAvCzC.sq_WriteDword(0);
			CQNrlAvCzC.sq_WriteDword(CQNrlAvCzC.sq_GetBonusRateWithPassive(SKILL_JIHAD, STATE_JIHAD, 0,1.0 + CQOPNp5u9Bl));	
			CQNrlAvCzC.sq_WriteDword(CQNrlAvCzC.sq_GetBonusRateWithPassive(SKILL_JIHAD, STATE_JIHAD, 1,1.0 + CQOPNp5u9Bl));	
			CQNrlAvCzC.sq_WriteDword(CQNrlAvCzC.sq_GetIntData(SKILL_JIHAD, 0));											
			sq_SendCreatePassiveObjectPacketPos(CQNrlAvCzC, 24381, 0, CQY69uXYLzrEjr, CQSCPHa9hs6, 0);
		}
		CQNrlAvCzC.sq_RemoveAimPointMark();
		break;
	case 3:
		CQNrlAvCzC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_JIHAD_ATTACKBODY_A);
		CQNrlAvCzC.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		break;
	}
}

function onEndState_Jihad(CQuiZzRr6T, CQMmwtSzmES6)
{
	if(!CQuiZzRr6T) return;
	local CQnT5DrXD2cV1x = CQuiZzRr6T.getSkillSubState();
	if(CQMmwtSzmES6 != STATE_JIHAD)
		CQuiZzRr6T.sq_RemoveAimPointMark();
}

function onEndCurrentAni_Jihad(CQG7a2TslhZ)
{
	if(!CQG7a2TslhZ) return;
	if(!CQG7a2TslhZ.isMyControlObject()) return;
	local CQhVkT2QpoqJ3 = CQG7a2TslhZ.getSkillSubState();
	switch(CQhVkT2QpoqJ3)
	{
	case 0:
		CQG7a2TslhZ.sq_IntVectClear();
		CQG7a2TslhZ.sq_IntVectPush(CQG7a2TslhZ.sq_GetIntData(SKILL_JIHAD, 5) != 0 ? 2:1);	
		CQG7a2TslhZ.sq_AddSetStatePacket(STATE_JIHAD, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 3:
		CQG7a2TslhZ.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQG7a2TslhZ.sq_IntVectClear();
		CQG7a2TslhZ.sq_IntVectPush(CQhVkT2QpoqJ3 + 1);
		CQG7a2TslhZ.sq_AddSetStatePacket(STATE_JIHAD, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProcCon_Jihad(CQpBEeD5dM)
{
	if(!CQpBEeD5dM) return;
	local CQ3FjAWJevut = CQpBEeD5dM.getSkillSubState();
	
	if(CQ3FjAWJevut == 1 && (!CQpBEeD5dM.isDownSkillLastKey() || CQpBEeD5dM.sq_GetStateTimer() > 1000))
	{
		CQpBEeD5dM.sq_IntVectClear();
		CQpBEeD5dM.sq_IntVectPush(2);
		CQpBEeD5dM.sq_IntVectPush(CQpBEeD5dM.sq_GetStateTimer());
		CQpBEeD5dM.sq_AddSetStatePacket(STATE_JIHAD, STATE_PRIORITY_IGNORE_FORCE, true);
	}
}



function ChangQingATSwordmanFun2Jihad(CQqpHM7pJy9nNl, CQKQUhKjvBI, CQTzMQo2Ock8M)
{
	local CQeduObF4OGN = CQqpHM7pJy9nNl.getVar().get_vector(1)*0.01;
	switch(CQKQUhKjvBI)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQqpHM7pJy9nNl, 254);
		if(!CQqpHM7pJy9nNl.isMyControlObject()) break;
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_JIHAD);
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(CQqpHM7pJy9nNl.getVar().get_vector(0));
		sq_BinaryWriteDword(CQqpHM7pJy9nNl.getVar().get_vector(1));
		sq_SendCreatePassiveObjectPacket(CQqpHM7pJy9nNl, 24381, 0, 0, 0, CQqpHM7pJy9nNl.getObjectManager().getFieldZPos(100, CQqpHM7pJy9nNl.getYPos(), ENUM_DRAWLAYER_NORMAL), CQqpHM7pJy9nNl.getDirection());
		break;
	case 11:
		setCurrentAnimationFromCutomIndex(CQqpHM7pJy9nNl, 253);
		break;
	case 12:
		setCurrentAnimationFromCutomIndex(CQqpHM7pJy9nNl, 252);
		break;
	case 20:
		setCurrentAnimationFromCutomIndex(CQqpHM7pJy9nNl, 255);
		break;
	case 21:
		setCurrentAnimationFromCutomIndex(CQqpHM7pJy9nNl, 256);
		sq_setCurrentAxisPos(CQqpHM7pJy9nNl, 2, 0);
		local CQZMfV9nuCbJHt = sq_CreateDrawOnlyObject(CQqpHM7pJy9nNl, "passiveobject/changqing_751675335_new/atswordman/animation/atjihad/jihad_attackground_crack.ani", 2, true);
		changQingATSwordmanMyAnimationS(CQZMfV9nuCbJHt, CQeduObF4OGN);
		if(!CQqpHM7pJy9nNl.isMyControlObject()) break;
		sq_flashScreen(CQqpHM7pJy9nNl,0, 80, 480, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQqpHM7pJy9nNl, 11, 720);
		break;
	}
	changQingATSwordmanMyAnimationS(CQqpHM7pJy9nNl, CQeduObF4OGN);
}


function ChangQingATSwordmanFun3Jihad(CQzHSRZRCz)
{
	local CQOafUQBqset = CQzHSRZRCz.getState();
	switch(CQOafUQBqset)
	{
	case 12:
	case 21:
		if(CQzHSRZRCz.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQzHSRZRCz);
		break;
	default:
		if(CQzHSRZRCz.isMyControlObject())
			CQzHSRZRCz.addSetStatePacket(CQOafUQBqset + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}
