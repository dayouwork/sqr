
function checkExecutableSkill_Doomsday(CQBuRvsSPo)
{
	if (!CQBuRvsSPo) return false;
	local CQvUDokv4MN = CQBuRvsSPo.sq_IsUseSkill(SKILL_DOOMSDAY);
	
	if (CQvUDokv4MN)
	{
		CQBuRvsSPo.sq_IntVectClear();
		CQBuRvsSPo.sq_IntVectPush(0);
		CQBuRvsSPo.sq_AddSetStatePacket(STATE_DOOMSDAY, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Doomsday(CQDkvJ19nvWip)
{
	if (!CQDkvJ19nvWip) return false;
	return true;
}

function onSetState_Doomsday(CQR6V6SCCu, CQiCWcrWTBEz, CQ1S8yTzFcgdyT, CQUiOG3X9PD)
{
	if(!CQR6V6SCCu) return;
	CQR6V6SCCu.sq_StopMove();
	local CQHmz3oIwCcLu = CQR6V6SCCu.sq_GetVectorData(CQ1S8yTzFcgdyT, 0);
	CQR6V6SCCu.setSkillSubState(CQHmz3oIwCcLu);
	local CQjTIlvw1z = sq_GetSkillLevel(CQR6V6SCCu, SKILL_DOOMSDAY);
	local CQE7lW85Ysqi = CQR6V6SCCu.sq_GetLevelData(SKILL_DOOMSDAY, 10, CQjTIlvw1z)*0.01;
	
	local CQ4VLSLKIZ2qrj = {
		[0] = ATSWORDMAN_ANI_DOOMSDAYBODYCASTATTACK,
		[1] = ATSWORDMAN_ANI_DOOMSDAYBODYATTACK1_BODY,
		[2] = ATSWORDMAN_ANI_DOOMSDAYBODYATTACK2_BODY,
		[3] = ATSWORDMAN_ANI_DOOMSDAYBODYATTACK3_BODY,
		[4] = ATSWORDMAN_ANI_DOOMSDAYBODYREADYFINISHATTACK,
		[5] = ATSWORDMAN_ANI_DOOMSDAYBODYFINISHLAST_BODY
	};
	if(CQ4VLSLKIZ2qrj.rawin(CQHmz3oIwCcLu))
		CQR6V6SCCu.sq_SetCurrentAnimation(CQ4VLSLKIZ2qrj[CQHmz3oIwCcLu]);
	local CQQDQ1pEhTu = {
		[0] = [ATSWORDMAN_ATK_DOOMSDAYCASTATTACK, 0],
		[1] = [ATSWORDMAN_ATK_DOOMSDAYATTACKLOOP, 1],
		[2] = [ATSWORDMAN_ATK_DOOMSDAYATTACKLOOP, 1],
		[3] = [ATSWORDMAN_ATK_DOOMSDAYATTACKLOOP, 1],
		[4] = [ATSWORDMAN_ATK_DOOMSDAYFINISH, 3],
		[5] = [ATSWORDMAN_ATK_DOOMSDAYFINISHLAST, 3]
	};
	if(CQQDQ1pEhTu.rawin(CQHmz3oIwCcLu))
	{
		CQR6V6SCCu.sq_SetCurrentAttackInfo(CQQDQ1pEhTu[CQHmz3oIwCcLu][0]);
		CQR6V6SCCu.sq_SetCurrentAttackBonusRate(CQR6V6SCCu.sq_GetBonusRateWithPassive(SKILL_DOOMSDAY, -1, CQQDQ1pEhTu[CQHmz3oIwCcLu][1], 1.0 + CQE7lW85Ysqi));
	}
	
	local CQLF4kbjyE9fW = CQR6V6SCCu.sq_GetIntData(SKILL_DOOMSDAY, 6)*0.01;
	switch(CQHmz3oIwCcLu)
	{
	case 0:
		CQR6V6SCCu.sq_PlaySound("SW_DOOMSDAY");
		CQR6V6SCCu.getVar("Doomsday").clear_vector();
		CQR6V6SCCu.getVar("Doomsday").push_vector(CQR6V6SCCu.getXPos());
		CQR6V6SCCu.getVar("Doomsday").push_vector(sq_GetDistancePos(CQR6V6SCCu.getXPos(), CQR6V6SCCu.getDirection(), (200*CQLF4kbjyE9fW).tointeger()));
		CQR6V6SCCu.getVar("Doomsday").push_vector(sq_GetDistancePos(CQR6V6SCCu.getXPos(), CQR6V6SCCu.getDirection(), (100*CQLF4kbjyE9fW).tointeger()));
		CQR6V6SCCu.getVar("extraRate").setFloat(0, 0.0);
		break;
	case 5:
		CQR6V6SCCu.getVar("Doomsday").clear_vector();
		CQR6V6SCCu.getVar("Doomsday").push_vector(CQR6V6SCCu.getXPos());
		CQR6V6SCCu.getVar("Doomsday").push_vector(sq_GetDistancePos(CQR6V6SCCu.getXPos(), CQR6V6SCCu.getDirection(), (300*CQLF4kbjyE9fW).tointeger()));
		break;
	case 2:
		break;
	}
	
	changQingSetAnimationATSwordman(CQR6V6SCCu, "extraRate");
}

function onEndState_Doomsday(CQlEpwB252, CQIwhPOGUjkL)
{
	if(!CQlEpwB252) return;
	if(CQIwhPOGUjkL != STATE_DOOMSDAY)
	{
		local CQ7xGNwnSoHAlh = sq_GetSkillLevel(CQlEpwB252, SKILL_DOOMSDAY);
		if(CQ7xGNwnSoHAlh > 2)
		{
			local CQcdhgjRlMb = sq_GetLevelData(CQlEpwB252, SKILL_DOOMSDAY, 5, CQ7xGNwnSoHAlh);
			local CQAMGqMNpv = sq_GetLevelData(CQlEpwB252, SKILL_DOOMSDAY, 8, CQ7xGNwnSoHAlh);
			local CQdHbsAyNuee = sq_GetLevelData(CQlEpwB252, SKILL_DOOMSDAY, 4, CQ7xGNwnSoHAlh)/10;
			local CQyaNCxYeB5Yxw = CNSquirrelAppendage.sq_AppendAppendage(CQlEpwB252, CQlEpwB252, SKILL_DOOMSDAY, false, "character/atswordman/2_darktempler/doomsday/ap_doomsday.nut", false);
			if (CQyaNCxYeB5Yxw)
			{
				CQyaNCxYeB5Yxw.getVar().setBool(0, false);
				CQyaNCxYeB5Yxw.getVar("info").clear_vector();
				CQyaNCxYeB5Yxw.getVar("info").push_vector(CQAMGqMNpv);	
				CQyaNCxYeB5Yxw.sq_SetValidTime(CQcdhgjRlMb);
				CQyaNCxYeB5Yxw.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQlEpwB252), SKILL_DOOMSDAY, CQ7xGNwnSoHAlh);
				CQyaNCxYeB5Yxw.setEnableIsBuff(true);
				CNSquirrelAppendage.sq_Append(CQyaNCxYeB5Yxw, CQlEpwB252, CQlEpwB252, true);
				
				local CQNeyf5BJcp = CQyaNCxYeB5Yxw.sq_getChangeStatus("doomsday");
				if(!CQNeyf5BJcp)
					CQNeyf5BJcp = CQyaNCxYeB5Yxw.sq_AddChangeStatus("doomsday",CQlEpwB252, CQlEpwB252, 0, 16, false, CQdHbsAyNuee );
				else
				{
					CQNeyf5BJcp.clearParameter();
					CQNeyf5BJcp.addParameter(16, false, CQdHbsAyNuee.tofloat());
				}
				
			}
		}
	}
}

function getScrollBasisPos_Doomsday(CQbcdnHAROR5d)
{
	if (!CQbcdnHAROR5d) return;
	local CQFfPEurOC = CQbcdnHAROR5d.getSkillSubState();
	if(CQFfPEurOC >= 5) return false;
	if (CQbcdnHAROR5d.isMyControlObject())
	{
		local CQg1xZc84zxD = sq_GetDistancePos(CQbcdnHAROR5d.getXPos(), CQbcdnHAROR5d.getDirection(), 300);
		local CQoJP86XusLE6l = CQbcdnHAROR5d.getXPos();

		if (CQFfPEurOC == 0)	
		{
			local CQ2sxvssX4m = CQbcdnHAROR5d.sq_GetStateTimer();
			CQoJP86XusLE6l = sq_GetUniformVelocity(CQoJP86XusLE6l, CQg1xZc84zxD, CQ2sxvssX4m, sq_GetCurrentAnimation(CQbcdnHAROR5d).getDelaySum(0, 2));
		}
		else
		{
			CQoJP86XusLE6l = CQg1xZc84zxD;
		}

		CQbcdnHAROR5d.sq_SetCameraScrollPosition(CQoJP86XusLE6l, CQbcdnHAROR5d.getYPos(), 0); 
		return true;
	}

	return false;
}

function onEndCurrentAni_Doomsday(CQmrXomlkTMY8)
{
	if(!CQmrXomlkTMY8) return;
	if(!CQmrXomlkTMY8.isMyControlObject()) return;
	local CQJvwJR5DE = CQmrXomlkTMY8.getSkillSubState();
	switch(CQJvwJR5DE)
	{
	case 5:
		CQmrXomlkTMY8.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQmrXomlkTMY8.sq_IntVectClear();
		CQmrXomlkTMY8.sq_IntVectPush(CQJvwJR5DE + 1);
		CQmrXomlkTMY8.sq_AddSetStatePacket(STATE_DOOMSDAY, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_Doomsday(CQkg56VJ8285)
{
	if(!CQkg56VJ8285) return;
	local CQa3axIqQnsC4k = CQkg56VJ8285.getSkillSubState();
	switch(CQa3axIqQnsC4k)
	{
	case 0:
		local CQ54kyqjMoj = sq_GetCurrentAnimation(CQkg56VJ8285);
		local CQwZaG22cMFEZ = sq_GetCurrentFrameIndex(CQkg56VJ8285);
		local CQZPj3DoKv = CQkg56VJ8285.sq_GetStateTimer();
		if(CQwZaG22cMFEZ == 8)
		{
			local CQzyHlWngyCW = CQkg56VJ8285.getVar("Doomsday").get_vector(0);
			local CQOnUWlRtBwnH4 = CQkg56VJ8285.getVar("Doomsday").get_vector(1);
			local CQ8j1S4D5c3 = sq_GetUniformVelocity(CQzyHlWngyCW, CQOnUWlRtBwnH4, CQZPj3DoKv - CQ54kyqjMoj.getDelaySum(0, 7), CQ54kyqjMoj.getDelaySum(8, 8));
			if(CQkg56VJ8285.isMovablePos(CQ8j1S4D5c3, CQkg56VJ8285.getYPos()))
				sq_setCurrentAxisPos(CQkg56VJ8285, 0, CQ8j1S4D5c3);
		}
		else if(CQwZaG22cMFEZ == 25)
		{
			local CQzyHlWngyCW = CQkg56VJ8285.getVar("Doomsday").get_vector(1);
			local CQOnUWlRtBwnH4 = CQkg56VJ8285.getVar("Doomsday").get_vector(2);
			local CQ8j1S4D5c3 = sq_GetUniformVelocity(CQzyHlWngyCW, CQOnUWlRtBwnH4, CQZPj3DoKv - CQ54kyqjMoj.getDelaySum(0, 24), CQ54kyqjMoj.getDelaySum(24, 24));
			if(CQkg56VJ8285.isMovablePos(CQ8j1S4D5c3, CQkg56VJ8285.getYPos()))
				sq_setCurrentAxisPos(CQkg56VJ8285, 0, CQ8j1S4D5c3);
		}
		break;
	case 5:
		local CQ54kyqjMoj = sq_GetCurrentAnimation(CQkg56VJ8285);
		local CQwZaG22cMFEZ = sq_GetCurrentFrameIndex(CQkg56VJ8285);
		local CQZPj3DoKv = CQkg56VJ8285.sq_GetStateTimer();
		local CQzyHlWngyCW = CQkg56VJ8285.getVar("Doomsday").get_vector(0);
		local CQOnUWlRtBwnH4 = CQkg56VJ8285.getVar("Doomsday").get_vector(1);
		local CQ8j1S4D5c3 = sq_GetUniformVelocity(CQzyHlWngyCW, CQOnUWlRtBwnH4, CQZPj3DoKv, CQ54kyqjMoj.getDelaySum(0, 1));
		if(CQkg56VJ8285.isMovablePos(CQ8j1S4D5c3, CQkg56VJ8285.getYPos()))
			sq_setCurrentAxisPos(CQkg56VJ8285, 0, CQ8j1S4D5c3);
		break;
	}
}

function onKeyFrameFlag_Doomsday(CQ2oIfk43oEH, CQmqTn1ayMhIy3)
{
	if (!CQ2oIfk43oEH) return false;
	local CQJQsESqXvD = sq_GetSkillLevel(CQ2oIfk43oEH, SKILL_DOOMSDAY);
	local CQkzTLrhjAcuu = CQ2oIfk43oEH.getSkillSubState();
	
	switch(CQkzTLrhjAcuu)
	{
	case 0:
		if(!CQ2oIfk43oEH.isMyControlObject()) break;
		if(CQmqTn1ayMhIy3 == 400)
		{
			sq_flashScreen(CQ2oIfk43oEH,30, 10, 70, 100, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQ2oIfk43oEH, 2, 100);
		}
		else if(CQmqTn1ayMhIy3 == 401)
			sq_SetMyShake(CQ2oIfk43oEH, 2, 100);
		else if(CQmqTn1ayMhIy3 == 409)
		{
			sq_SetMyShake(CQ2oIfk43oEH, 10, 100);
			sq_flashScreen(CQ2oIfk43oEH,10, 20, 30, 100, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			
			local CQa9K86HSB = sq_AddDrawOnlyAniFromParent(CQ2oIfk43oEH, "passiveobject/changqing_751675335_new/atswordman/animation/atdoomsday/boom.ani", 201, 0, 73);
			changQingATSwordmanMyAnimationS(CQa9K86HSB, CQ2oIfk43oEH.sq_GetIntData(SKILL_DOOMSDAY, 6)*0.01);
		}
		else if(CQmqTn1ayMhIy3 == 410)
		{
			sq_flashScreen(CQ2oIfk43oEH,20, 100, 200, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQ2oIfk43oEH, 1, 700);
			CQ2oIfk43oEH.sq_StartWrite();
			CQ2oIfk43oEH.sq_WriteDword(SKILL_DOOMSDAY);
			CQ2oIfk43oEH.sq_WriteDword(0);
			CQ2oIfk43oEH.sq_WriteDword(CQ2oIfk43oEH.sq_GetBonusRateWithPassive(SKILL_DOOMSDAY, STATE_DOOMSDAY, 9, 1.0 + CQ2oIfk43oEH.sq_GetLevelData(SKILL_DOOMSDAY, 10, CQJQsESqXvD)*0.01));	
			CQ2oIfk43oEH.sq_WriteDword(CQ2oIfk43oEH.sq_GetIntData(SKILL_DOOMSDAY, 6));									
			CQ2oIfk43oEH.sq_WriteFloat(CQ2oIfk43oEH.getVar("aniSpeedRate").getFloat(0));	
			CQ2oIfk43oEH.sq_SendCreatePassiveObjectPacket(24381, 0, 201, 0, 73);
		}
		else if(CQmqTn1ayMhIy3 == 418)
			sq_SetMyShake(CQ2oIfk43oEH, 10, 100);
		break;
	case 1:
		if(CQmqTn1ayMhIy3 == 401)
		{
			
			local CQa9K86HSB = sq_AddDrawOnlyAniFromParent(CQ2oIfk43oEH, "passiveobject/changqing_751675335_new/atswordman/animation/atdoomsday/domehit01_01.ani", 301, 0, 73);
			changQingATSwordmanMyAnimationS(CQa9K86HSB, CQ2oIfk43oEH.sq_GetIntData(SKILL_DOOMSDAY, 6)*0.01);
			if(!CQ2oIfk43oEH.isMyControlObject()) break;
			sq_SetMyShake(CQ2oIfk43oEH, 5, 100);
			sq_flashScreen(CQ2oIfk43oEH,30, 50, 70, 100, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CLOSEBACK);
		}
		break;
	case 2:
		if(CQmqTn1ayMhIy3 == 401)
		{
			
			local CQa9K86HSB = sq_AddDrawOnlyAniFromParent(CQ2oIfk43oEH, "passiveobject/changqing_751675335_new/atswordman/animation/atdoomsday/domehit01_01.ani", 301, 0, 73);
			changQingATSwordmanMyAnimationS(CQa9K86HSB, CQ2oIfk43oEH.sq_GetIntData(SKILL_DOOMSDAY, 6)*0.01);
			if(!CQ2oIfk43oEH.isMyControlObject()) break;
			sq_SetMyShake(CQ2oIfk43oEH, 5, 100);
			sq_flashScreen(CQ2oIfk43oEH,30, 50, 70, 100, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CLOSEBACK);	
		}
		break;
	case 3:
		if(CQmqTn1ayMhIy3 == 401)
		{
			
			local CQa9K86HSB = sq_AddDrawOnlyAniFromParent(CQ2oIfk43oEH, "passiveobject/changqing_751675335_new/atswordman/animation/atdoomsday/domehit01_01.ani", 301, 0, 73);
			changQingATSwordmanMyAnimationS(CQa9K86HSB, CQ2oIfk43oEH.sq_GetIntData(SKILL_DOOMSDAY, 6)*0.01);
			if(!CQ2oIfk43oEH.isMyControlObject()) break;
			sq_SetMyShake(CQ2oIfk43oEH, 5, 100);
			sq_flashScreen(CQ2oIfk43oEH,30, 50, 70, 100, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CLOSEBACK);	
		}
		break;
	case 5:
		if(!CQ2oIfk43oEH.isMyControlObject()) break;
		sq_flashScreen(CQ2oIfk43oEH,0, 180, 200, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		
		local CQzwg67Dxz9Lv = getObjectATSwordmanChangQing(CQ2oIfk43oEH, 24381, "skill", SKILL_DOOMSDAY, 11);
		if(CQzwg67Dxz9Lv)
			CQzwg67Dxz9Lv.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		
		CQ2oIfk43oEH.sq_StartWrite();
		CQ2oIfk43oEH.sq_WriteDword(SKILL_DOOMSDAY);
		CQ2oIfk43oEH.sq_WriteDword(1);
		CQ2oIfk43oEH.sq_WriteDword(CQ2oIfk43oEH.sq_GetBonusRateWithPassive(SKILL_DOOMSDAY, STATE_DOOMSDAY, 3, 1.0 + CQ2oIfk43oEH.sq_GetLevelData(SKILL_DOOMSDAY, 10, CQJQsESqXvD)*0.01));	
		CQ2oIfk43oEH.sq_WriteDword(CQ2oIfk43oEH.sq_GetIntData(SKILL_DOOMSDAY, 20));									
		CQ2oIfk43oEH.sq_WriteFloat(CQ2oIfk43oEH.getVar("aniSpeedRate").getFloat(0));	
		CQ2oIfk43oEH.sq_SendCreatePassiveObjectPacket(24381, 0, 2, 0, 0);
		break;
	}
	return true;
}




function ChangQingATSwordmanFun1Doomsday(CQOxFxKbJs, CQ8dgyqdR4Tu)
{
	local CQY1DFgVWkH = CQ8dgyqdR4Tu.readDword();
	if(CQY1DFgVWkH == 0)
	{
		sq_SetCurrentAttackInfoFromCustomIndex(CQOxFxKbJs, 115);
		local CQSJv3Bt4Ebzh = sq_GetCustomAttackInfo(CQOxFxKbJs, 114);
		sq_SetCurrentAttackBonusRate(CQSJv3Bt4Ebzh, CQ8dgyqdR4Tu.readDword());
		sq_SetCurrentAttackInfo(CQOxFxKbJs, CQSJv3Bt4Ebzh);
		
		CQOxFxKbJs.getVar().push_vector(CQ8dgyqdR4Tu.readDword());	
		CQOxFxKbJs.getVar("speed").setFloat(0, CQ8dgyqdR4Tu.readFloat());	
		
		if(CQOxFxKbJs.isMyControlObject())
			CQOxFxKbJs.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQY1DFgVWkH == 1)
	{
		local CQSJv3Bt4Ebzh = sq_GetCustomAttackInfo(CQOxFxKbJs, 116);
		sq_SetCurrentAttackBonusRate(CQSJv3Bt4Ebzh, CQ8dgyqdR4Tu.readDword());
		sq_SetCurrentAttackInfo(CQOxFxKbJs, CQSJv3Bt4Ebzh);
		
		setCurrentAnimationFromCutomIndex(CQOxFxKbJs, 237);
		
		local CQurtrQ7Anr2 = CQ8dgyqdR4Tu.readDword();	
		CQOxFxKbJs.setTimeEvent(0, 400/CQurtrQ7Anr2, CQurtrQ7Anr2, true);
		sq_moveWithParent(CQOxFxKbJs.getParent(), CQOxFxKbJs);
		changQingSetFloatSizeATSwordman(CQOxFxKbJs, CQ8dgyqdR4Tu.readFloat());
	}
	
}


function ChangQingATSwordmanFun2Doomsday(CQO4kMcXwW1, CQkEyylwws, CQG2zjtT8vRif)
{
	switch(CQkEyylwws)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQO4kMcXwW1, 236);
		changQingATSwordmanMyAnimationS(CQO4kMcXwW1, CQO4kMcXwW1.getVar().get_vector(0)*0.01);
		changQingSetFloatSizeATSwordman(CQO4kMcXwW1, CQO4kMcXwW1.getVar("speed").getFloat(0));
		local CQhKOwzLQA = sq_CreateDrawOnlyObject(CQO4kMcXwW1, "passiveobject/changqing_751675335_new/atswordman/animation/atdoomsday/beginningdown_02.ani", 2, true);
		changQingATSwordmanMyAnimationS(CQhKOwzLQA, CQO4kMcXwW1.getVar().get_vector(0)*0.01*1.5);
		changQingSetFloatSizeATSwordman(CQhKOwzLQA, CQO4kMcXwW1.getVar("speed").getFloat(0));
		sq_setCurrentAxisPos(CQhKOwzLQA, 2, 0);
		break;
	case 11:
		setCurrentAnimationFromCutomIndex(CQO4kMcXwW1, 234);
		changQingATSwordmanMyAnimationS(CQO4kMcXwW1, CQO4kMcXwW1.getVar().get_vector(0)*0.01);
		changQingSetFloatSizeATSwordman(CQO4kMcXwW1, CQO4kMcXwW1.getVar("speed").getFloat(0));
		local CQhKOwzLQA = sq_CreateDrawOnlyObject(CQO4kMcXwW1, "passiveobject/changqing_751675335_new/atswordman/animation/atdoomsday/domeloopdown_01.ani", 2, true);
		changQingATSwordmanMyAnimationS(CQhKOwzLQA, CQO4kMcXwW1.getVar().get_vector(0)*0.01*1.5);
		CQO4kMcXwW1.getVar("Pool").push_obj_vector(CQhKOwzLQA);
		sq_setCurrentAxisPos(CQhKOwzLQA, 2, 0);
		break;
	case 12:
		setCurrentAnimationFromCutomIndex(CQO4kMcXwW1, 235);
		changQingATSwordmanMyAnimationS(CQO4kMcXwW1, CQO4kMcXwW1.getVar().get_vector(0)*0.01);
		changQingSetFloatSizeATSwordman(CQO4kMcXwW1, CQO4kMcXwW1.getVar("speed").getFloat(0));
		sq_SetCurrentAttackInfoFromCustomIndex(CQO4kMcXwW1, 114);
		destroyObjectByVar(CQO4kMcXwW1, "Pool");
		for(local CQ3OLBHmccLY74 = 0; CQ3OLBHmccLY74 < CQO4kMcXwW1.getVar("damager").get_obj_vector_size(); CQ3OLBHmccLY74++)
		{
			local CQqtQgu3sOm = CQO4kMcXwW1.getVar("damager").get_obj_vector(CQ3OLBHmccLY74);
			CQqtQgu3sOm = sq_GetCNRDObjectToCollisionObject(CQqtQgu3sOm);
			if(!CQqtQgu3sOm) continue;
			CNSquirrelAppendage.sq_RemoveAppendage(CQqtQgu3sOm, "character/atswordman/2_darktempler/doomsday/ap_doomsday.nut");
		}
		break;
	}
}


function ChangQingATSwordmanFun4Doomsday(CQKb4mdH26M48, CQThEKXUtl, CQs4j7agZs8D)
{
	switch(CQThEKXUtl)
	{
	case 0:
		CQKb4mdH26M48.resetHitObjectList();
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3Doomsday(CQ6XGcUMj4sp42)
{
	local CQeAhufuAmj = CQ6XGcUMj4sp42.getState();
	switch(CQeAhufuAmj)
	{
	case 10:
		if(CQ6XGcUMj4sp42.isMyControlObject())
			CQ6XGcUMj4sp42.addSetStatePacket(CQeAhufuAmj + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQ6XGcUMj4sp42.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQ6XGcUMj4sp42);
		break;
	}
}


function ChangQingATSwordmanFun7Doomsday(CQXuGHCv6EGYZ)
{
	local CQxUn4edo2 = CQXuGHCv6EGYZ.getState();
	switch(CQxUn4edo2)
	{
	case 11:
		if(CQXuGHCv6EGYZ.isMyControlObject())
		{
			local CQPkMzkABnC5 = CQXuGHCv6EGYZ.getParent();
			if(CQPkMzkABnC5 && CQPkMzkABnC5.getState() != STATE_DOOMSDAY)
				sq_SendDestroyPacketPassiveObject(CQXuGHCv6EGYZ);
		}
		break;
	}
}


function ChangQingATSwordmanFun6Doomsday(CQB6yt2WziwCHH, CQvCdDDxHM4DA, CQDSA2WCfv, CQRidklIrAfe)
{
	local CQimPeKw3VPWI6 = CQB6yt2WziwCHH.getState();
    switch(CQimPeKw3VPWI6)
    {
    case 10:
    case 11:
		if(CQB6yt2WziwCHH.getVar("damager").is_obj_vector(CQvCdDDxHM4DA) || !CQvCdDDxHM4DA.isObjectType(17)) return 0;
		if(sq_IsHoldable(CQB6yt2WziwCHH,CQvCdDDxHM4DA))
		{
			local CQ1TxAo6bcl = CNSquirrelAppendage.sq_AppendAppendage(CQvCdDDxHM4DA, CQB6yt2WziwCHH, SKILL_DOOMSDAY, false, "character/atswordman/2_darktempler/doomsday/ap_doomsday.nut", true);				 
			if(CQ1TxAo6bcl) 
			{
				sq_HoldAndDelayDie(CQvCdDDxHM4DA, CQB6yt2WziwCHH, true, true, true, 100, 100, ENUM_DIRECTION_NEUTRAL , CQ1TxAo6bcl);
				sq_MoveToAppendageForce(CQvCdDDxHM4DA, CQB6yt2WziwCHH, CQB6yt2WziwCHH, 0, 0, CQvCdDDxHM4DA.getZPos() - CQB6yt2WziwCHH.getZPos(), 100, true, CQ1TxAo6bcl);
				CQB6yt2WziwCHH.getVar("damager").push_obj_vector(CQvCdDDxHM4DA);
			}
		}
        break;
    }
    return 0;
}

