
function checkExecutableSkill_Laevateinn(CQsOq5VsQ2GYDu)
{
	if (!CQsOq5VsQ2GYDu) return false;
	local CQhwSH4kwMfGC = CQsOq5VsQ2GYDu.sq_IsUseSkill(SKILL_LAEVATEINN);
	
	if (CQhwSH4kwMfGC)
	{
		CQsOq5VsQ2GYDu.sq_AddSetStatePacket(STATE_LAEVATEINN, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_Laevateinn(CQDKerx3VsM)
{
	if (!CQDKerx3VsM) return false;
	return true;
}

function onSetState_Laevateinn(CQRIZA5EQ5y49, CQiWwMJUGq, CQ1v5hi2dHsS, CQUgaQfGa2jp5N)
{
	if(!CQRIZA5EQ5y49) return;
	local CQH3kOCu1UG = sq_GetSkillLevel(CQRIZA5EQ5y49, SKILL_LAEVATEINN);

	CQRIZA5EQ5y49.sq_StopMove();
	CQRIZA5EQ5y49.sq_PlaySound("SW_LAEVATEINN");
	CQRIZA5EQ5y49.sq_SetCurrentAnimation(ATSWORDMAN_ANI_ATLAEVATEINN);
	CQRIZA5EQ5y49.getVar("LaevateinnSpeed").setFloat(0, 0.0);
	changQingSetAnimationATSwordman(CQRIZA5EQ5y49, "LaevateinnSpeed");
}

function onEndCurrentAni_Laevateinn(CQjLHVsRWFvc6)
{
	if(!CQjLHVsRWFvc6) return;
	if(!CQjLHVsRWFvc6.isMyControlObject()) return;
	CQjLHVsRWFvc6.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_Laevateinn(CQEOURmNLf, CQLtHmRAhvw4)
{
	if (!CQEOURmNLf) return false;
	local CQlbUaVYAS3 = sq_GetSkillLevel(CQEOURmNLf, SKILL_LAEVATEINN);
	local CQIhMXr969oDV = CQEOURmNLf.getSkillSubState();
	local CQ7kudTCmr = CQEOURmNLf.getVar("aniSpeedRate").getFloat(0);
	
	switch(CQLtHmRAhvw4)
	{
	case 400:
		if(!CQEOURmNLf.isMyControlObject()) break;
		sq_SetMyShake(CQEOURmNLf, 2, 150);
		break;
	case 401:	
		sq_CreateDrawOnlyObject(CQEOURmNLf, "character/swordman/effect/animation/atlaevateinn/bottomcircle.ani", 2, true);
		if(!CQEOURmNLf.isMyControlObject()) break;
		CQEOURmNLf.sq_StartWrite();
		CQEOURmNLf.sq_WriteDword(SKILL_LAEVATEINN);
		CQEOURmNLf.sq_WriteDword(CQEOURmNLf.sq_GetBonusRateWithPassive(SKILL_LAEVATEINN, STATE_LAEVATEINN, 0,1.0));	
		CQEOURmNLf.sq_WriteDword(CQEOURmNLf.sq_GetIntData(SKILL_LAEVATEINN, 1));										
		CQEOURmNLf.sq_WriteFloat(CQ7kudTCmr);
		CQEOURmNLf.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		break;
	case 405:
		if(!CQEOURmNLf.isMyControlObject())	break;
		sq_SetMyShake(CQEOURmNLf, 2, 1500);
		
		local CQr6fb3rBOPa = getObjectATSwordmanChangQing(CQEOURmNLf, 24381, "skill", SKILL_LAEVATEINN, 10);
		if(CQr6fb3rBOPa)
		{
			destroyObjectByVar(CQr6fb3rBOPa, "laevateinnBack");
			local CQCCSpFzz7lWLh = sq_CreateDrawOnlyObject(CQr6fb3rBOPa, "character/swordman/effect/animation/atlaevateinn/back_02.ani", 2, true);
			CQCCSpFzz7lWLh.getCurrentAnimation().setSpeedRate(CQ7kudTCmr);
			CQr6fb3rBOPa.getVar("laevateinnBack").push_obj_vector(CQCCSpFzz7lWLh);
		}
		break;
	case 410:
		if(CQEOURmNLf.isMyControlObject())	sq_flashScreen(CQEOURmNLf,0, 80, 0, 127, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 418:
		if(CQEOURmNLf.isMyControlObject())	sq_SetMyShake(CQEOURmNLf, 10, 100);
		break;
	case 1:	
		CQEOURmNLf.sq_PlaySound("R_SW_LAEVATEINN_FIN");
		if(CQEOURmNLf.isMyControlObject())
		{
			sq_flashScreen(CQEOURmNLf,0, 100, 0, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQEOURmNLf, 10, 350);
			
			local CQr6fb3rBOPa = getObjectATSwordmanChangQing(CQEOURmNLf, 24381, "skill", SKILL_LAEVATEINN, 10);
			if(CQr6fb3rBOPa)
				CQr6fb3rBOPa.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
		}
		break;
	}
	return true;
}


function ChangQingATSwordmanFun1Laevateinn(CQAiC7zsfKUjZ, CQdmcYLQe4)
{
	local CQyTCup52qWB = sq_GetCustomAttackInfo(CQAiC7zsfKUjZ, 77);
	sq_SetCurrentAttackBonusRate(CQyTCup52qWB, CQdmcYLQe4.readDword());
	sq_SetCurrentAttackInfo(CQAiC7zsfKUjZ, CQyTCup52qWB);
	
	local CQN7rHbJvH6GH1 = CQAiC7zsfKUjZ.getObjectManager();
	CQAiC7zsfKUjZ.getVar("damager").clear_obj_vector();
	local CQbV759pOga = CQdmcYLQe4.readDword();
	for(local CQFDszZjjnhWa = 0; CQFDszZjjnhWa < CQN7rHbJvH6GH1.getCollisionObjectNumber(); CQFDszZjjnhWa+=1)
	{
		local CQgoTtE2uF = CQN7rHbJvH6GH1.getCollisionObject(CQFDszZjjnhWa);
		if(CQgoTtE2uF && CQgoTtE2uF.isObjectType(OBJECTTYPE_ACTIVE))
		{
			CQgoTtE2uF = sq_GetCNRDObjectToActiveObject(CQgoTtE2uF);
			if(!CQgoTtE2uF || CQAiC7zsfKUjZ.getTeam() == CQgoTtE2uF.getTeam() || sq_GetDistanceObject(CQAiC7zsfKUjZ, CQgoTtE2uF, true) > CQbV759pOga) continue;
			local CQoqKFjFCfck = CNSquirrelAppendage.sq_AppendAppendage(CQgoTtE2uF, CQAiC7zsfKUjZ,SKILL_LAEVATEINN, false, "character/atswordman/1_swordmaster/laevateinn/ap_laevateinn.nut", true);
			if(sq_IsHoldable(CQAiC7zsfKUjZ, CQgoTtE2uF))
				sq_HoldAndDelayDie(CQgoTtE2uF, CQAiC7zsfKUjZ, true, true, true, 100, 100, ENUM_DIRECTION_NEUTRAL, CQoqKFjFCfck);
			CQAiC7zsfKUjZ.getVar("damager").push_obj_vector(CQgoTtE2uF);
		}
	}
	
	CQAiC7zsfKUjZ.getVar("speed").setFloat(0, CQdmcYLQe4.readFloat());
	
	if(CQAiC7zsfKUjZ.isMyControlObject())
	{
		local CQ2lq2MnqvX7iM = CQAiC7zsfKUjZ.getVar("flash");
		local CQm8KTARFAQ = sq_flashScreen(CQAiC7zsfKUjZ,150, 101500, 300, 250, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		CQ2lq2MnqvX7iM.setObject(0,CQm8KTARFAQ);
		
		CQAiC7zsfKUjZ.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
}


function ChangQingATSwordmanFun2Laevateinn(CQJNmeeBx92Ho, CQjG2Akyar, CQEEoM1YMOd)
{
	switch(CQjG2Akyar)
	{
	case 11:
		setCurrentAnimationFromCutomIndex(CQJNmeeBx92Ho, 153);
		CQJNmeeBx92Ho.getCurrentAnimation().setSpeedRate(CQJNmeeBx92Ho.getVar("speed").getFloat(0));
	
		break;
	}
}


function ChangQingATSwordmanFun3Laevateinn(CQLwghu8r6)
{
	local CQleDQcPKwTm = CQLwghu8r6.getState();
	switch(CQleDQcPKwTm)
	{
	case 11:
		if(CQLwghu8r6.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQLwghu8r6);
		break;
	default:
		if(CQLwghu8r6.isMyControlObject())
			CQLwghu8r6.addSetStatePacket(CQleDQcPKwTm + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}


function ChangQingATSwordmanFun5Laevateinn(CQIcvO6rgKHlu1, CQ7fBVJ7P4b)
{
	switch(CQ7fBVJ7P4b)
	{
	case 419:	
		if(!CQIcvO6rgKHlu1.isMyControlObject()) break;
		local CQr1vRoZ5qB1U = CQIcvO6rgKHlu1.getVar("speed").getFloat(0)/100.0;
		sq_flashScreen(CQIcvO6rgKHlu1, (700/CQr1vRoZ5qB1U).tointeger(), (100/CQr1vRoZ5qB1U).tointeger(), (800/CQr1vRoZ5qB1U).tointeger(), 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
		
		break;
	case 1:
		for(local CQCJBUvsiH = 0; CQCJBUvsiH < CQIcvO6rgKHlu1.getVar("damager").get_obj_vector_size(); ++CQCJBUvsiH)
		{
			local CQcsWaVlVg5O = CQIcvO6rgKHlu1.getVar("damager").get_obj_vector(CQCJBUvsiH);
			CQcsWaVlVg5O = sq_GetCNRDObjectToCollisionObject(CQcsWaVlVg5O);
			if(!CQcsWaVlVg5O) continue;
			if(CNSquirrelAppendage.sq_IsAppendAppendage(CQcsWaVlVg5O, "character/atswordman/1_swordmaster/laevateinn/ap_laevateinn.nut"))
				CNSquirrelAppendage.sq_RemoveAppendage(CQcsWaVlVg5O, "character/atswordman/1_swordmaster/laevateinn/ap_laevateinn.nut");
			if(CQcsWaVlVg5O.isInDamagableState(CQIcvO6rgKHlu1))
				sq_SendHitObjectPacketWithNoStuck(CQIcvO6rgKHlu1, CQcsWaVlVg5O, 0, 0, CQcsWaVlVg5O.getCurrentAnimation() ? sq_GetObjectHeight(CQcsWaVlVg5O)/2:20);
		}
		
		if(!CQIcvO6rgKHlu1.isMyControlObject()) break;
		sq_SetMyShake(CQIcvO6rgKHlu1, 12, 350);
		
		destroyObjectByVar(CQIcvO6rgKHlu1, "laevateinnBack");
		local CQAr8XI4lnpuYF = CQIcvO6rgKHlu1.getVar("flash").getObject(0);
		if(CQAr8XI4lnpuYF)
		{
			local CQdYO9qJGFg = sq_GetCNRDObjectToFlashScreen(CQAr8XI4lnpuYF);
			if(CQdYO9qJGFg)
				CQdYO9qJGFg.fadeOut();
		}
		break;
	}
	return true;
}
