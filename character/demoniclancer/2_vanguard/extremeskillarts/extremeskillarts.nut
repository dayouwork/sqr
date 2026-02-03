
function checkExecutableSkill_ExtremeSkillArts(CQ9loAg)
{
	if (!CQ9loAg) return false;
	local CQt8gMBbu = CQ9loAg.sq_IsUseSkill(SKILL_EXTREMESKILLARTS);
	
	if (CQt8gMBbu)
	{
		CQ9loAg.sq_IntVectClear();
		CQ9loAg.sq_IntVectPush(0);
		CQ9loAg.sq_AddSetStatePacket(STATE_EXTREMESKILLARTS, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ExtremeSkillArts(CQBBojWfC9Q)
{
	if (!CQBBojWfC9Q) return false;
	return true;
}

function onSetState_ExtremeSkillArts(CQvFRQlD, CQDpDO3tFZ, CQREvBF, CQiwBRtVa)
{
	if(!CQvFRQlD) return;
	local CQ1xWmzP1KT = CQvFRQlD.sq_GetVectorData(CQREvBF, 0);
	CQvFRQlD.setSkillSubState(CQ1xWmzP1KT);
	local CQUf8sZe = sq_GetSkillLevel(CQvFRQlD, SKILL_EXTREMESKILLARTS);
	CQvFRQlD.getVar("MirageSub").setBool(0, true);

	CQvFRQlD.sq_StopMove();
	switch(CQ1xWmzP1KT)
	{
	case 0:
		CQvFRQlD.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_EXTREMESKILLARTS][0]);
		CQvFRQlD.sq_SetCurrentAttackInfo(ATK_9_EXTREMEKILLARTSPIERCE);
		CQvFRQlD.sq_SetCurrentAttackBonusRate(CQvFRQlD.sq_GetBonusRateWithPassive(SKILL_EXTREMESKILLARTS, STATE_EXTREMESKILLARTS, 1,1.0));
		break;
	case 1:
		CQvFRQlD.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_EXTREMESKILLARTS][1]);
		CQvFRQlD.sq_SetCurrentAttackInfo(ATK_9_EXTREMEKILLARTSGRAB);
		CQvFRQlD.sq_SetCurrentAttackBonusRate(CQvFRQlD.sq_GetBonusRateWithPassive(SKILL_EXTREMESKILLARTS, STATE_EXTREMESKILLARTS, 3,1.0));
		sq_CreateDrawOnlyObject(CQvFRQlD, "character/demoniclancer/effect/animation/extremekillarts/attackb/extremekillarts_attack_b_dust01.ani", ENUM_DRAWLAYER_NORMAL, true);
		
		CQvFRQlD.getVar("pos").clear_vector();
		CQvFRQlD.getVar("pos").push_vector(CQvFRQlD.getXPos());
		CQvFRQlD.getVar("pos").push_vector(sq_GetDistancePos(CQvFRQlD.getXPos(), CQvFRQlD.getDirection(), 200));
		break;
	case 2:
		CQvFRQlD.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_EXTREMESKILLARTS][2]);
		CQvFRQlD.sq_SetCurrentAttackInfo(ATK_9_EXTREMEKILLARTSDANCESLASH);
		CQvFRQlD.sq_SetCurrentAttackBonusRate(CQvFRQlD.sq_GetBonusRateWithPassive(SKILL_EXTREMESKILLARTS, STATE_EXTREMESKILLARTS, 3,1.0));
		
		sq_CreateDrawOnlyObject(CQvFRQlD, "character/demoniclancer/effect/animation/extremekillarts/attackc/extremekillarts_bgleaf_c01.ani", ENUM_DRAWLAYER_NORMAL, true);
		break;
	case 3:
		CQvFRQlD.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_EXTREMESKILLARTS][3]);
		CQvFRQlD.sq_SetCurrentAttackInfo(ATK_9_EXTREMEKILLARTSFINISH);
		CQvFRQlD.sq_SetCurrentAttackBonusRate(CQvFRQlD.sq_GetBonusRateWithPassive(SKILL_EXTREMESKILLARTS, STATE_EXTREMESKILLARTS, 5,1.0));
		CQvFRQlD.getVar("pos").clear_vector();
		if(CQvFRQlD.sq_GetInputDirection(0) == CQvFRQlD.getDirection())
		{
			CQvFRQlD.getVar("pos").push_vector(CQvFRQlD.getXPos());
			CQvFRQlD.getVar("pos").push_vector(sq_GetDistancePos(CQvFRQlD.getXPos(), CQvFRQlD.getDirection(), 100));
		}
		break;
	}
	CQvFRQlD.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_ExtremeSkillArts(CQG1OXE7Lq)
{
	if(!CQG1OXE7Lq) return;
	if(!CQG1OXE7Lq.isMyControlObject()) return;
	local CQhJ8dnZhHB = CQG1OXE7Lq.getSkillSubState();
	switch(CQhJ8dnZhHB)
	{
	case 3:
		CQG1OXE7Lq.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQG1OXE7Lq.sq_IntVectClear();
		CQG1OXE7Lq.sq_IntVectPush(CQhJ8dnZhHB + 1);
		CQG1OXE7Lq.sq_AddSetStatePacket(STATE_EXTREMESKILLARTS, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_ExtremeSkillArts(CQpsObda)
{
	if(!CQpsObda) return;
	local CQ3rlpXT5n = CQpsObda.getSkillSubState();
	switch(CQ3rlpXT5n)
	{
	case 1:
	case 3:
		if(CQpsObda.getVar("pos").size_vector() == 0) break;
		local CQqYLLa = CQpsObda.getVar("pos").get_vector(0);
		local CQKRQ7jHV = CQpsObda.getVar("pos").get_vector(1);
		local CQT24YMmltS = sq_GetCurrentAnimation(CQpsObda).getDelaySum(false);
		if(CQ3rlpXT5n == 3) CQT24YMmltS = sq_GetCurrentAnimation(CQpsObda).getDelaySum(0, 1);
		local CQsKEiAh = CQpsObda.sq_GetStateTimer();
		local CQ6IhHeMd9 = sq_GetUniformVelocity(CQqYLLa, CQKRQ7jHV, CQsKEiAh, CQT24YMmltS);
		if(CQpsObda.isMovablePos(CQ6IhHeMd9, CQpsObda.getYPos()))
			sq_setCurrentAxisPos(CQpsObda, 0, CQ6IhHeMd9);
		break;
	}
}

function onEndState_ExtremeSkillArts(CQxWp5T, CQPvhz2b2Z1)
{
	if(!CQxWp5T) return;
	
	if(CQPvhz2b2Z1 != STATE_EXTREMESKILLARTS)
	{
		destroyObjectByVar(CQxWp5T, "ExtremeSkillArtsPool");
		
		if(!CQxWp5T.isMyControlObject()) return;
		local CQ9gGtiM = CQxWp5T.getVar("flashobj").getObject(0);
		if(CQ9gGtiM)
		{
			local CQt3nFYSOw = sq_GetCNRDObjectToFlashScreen(CQ9gGtiM);
			if(CQt3nFYSOw)
				CQt3nFYSOw.fadeOut();
		}
	}
}

function onKeyFrameFlag_ExtremeSkillArts(CQBZN27, CQvXyTKdu)
{
	if (!CQBZN27) return false;
	local CQDAdroC6mG = sq_GetSkillLevel(CQBZN27, SKILL_EXTREMESKILLARTS);
	local CQRuyAvO = CQBZN27.getSkillSubState();
	switch(CQRuyAvO)
	{
	case 0:
		switch(CQvXyTKdu)
		{
		case 0:
			sq_AddDrawOnlyAniFromParent(CQBZN27, "character/demoniclancer/effect/animation/extremekillarts/attacka/extremekillarts_attack_a_lunge02.ani", 0 ,0 ,0);
			sq_CreateDrawOnlyObject(CQBZN27, "character/demoniclancer/effect/animation/extremekillarts/attacka/extremekillarts_bgleaf_a01.ani", 2, true);
			sq_CreateDrawOnlyObject(CQBZN27, "character/demoniclancer/effect/animation/extremekillarts/attacka/extremekillarts_frontleaf_01.ani", 1, true);
			CQBZN27.sq_PlaySound("DL_EXTREME_KILLARTS_01");
			if(CQBZN27.isMyControlObject()) sq_SetMyShake(CQBZN27, 10, 100);
			break;
		case 400:
			if(!CQBZN27.isMyControlObject()) break;
			sq_SetMyShake(CQBZN27, 10, 100);
			local CQiU9MVxDg = CQBZN27.getVar("flashobj");
			local CQ1kPjI = sq_flashScreen(CQBZN27,80,100000,240,220, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			CQiU9MVxDg.setObject(0,CQ1kPjI);
			break;
		}
		break;
	case 1:
		switch(CQvXyTKdu)
		{
		case 0:
			if(CQBZN27.isMyControlObject())
			{
				
			}
			break;
		}
		break;
	case 2:		
		switch(CQvXyTKdu)
		{
		case 405:
		case 408:
		case 411:
		case 414:
		case 416:
		case 418:
		case 424:
		case 427:
		case 430:
		case 433:
		case 436:
		case 441:
		case 443:
		case 445:
		case 447:
		case 449:
		case 451:
		case 453:
		case 455:
		case 457:
		case 459:
			CQBZN27.resetHitObjectList();
			break;
		case 439:	
			CQBZN27.resetHitObjectList();
			break;
		case 420:	
			CQBZN27.sq_SetCurrentAttackInfo(ATK_9_EXTREMEKILLARTSDANCEPIERCE);
			CQBZN27.sq_SetCurrentAttackBonusRate(CQBZN27.sq_GetBonusRateWithPassive(SKILL_EXTREMESKILLARTS, STATE_EXTREMESKILLARTS, 4,1.0));
			CQBZN27.sq_PlaySound("EXTREME_KILLARTS_DANCE_STAB");
			break;
		case 439:	
			CQBZN27.resetHitObjectList();
			break;
		case 440:	
			destroyObjectByVar(CQBZN27, "ExtremeSkillArtsPool");
			local CQU6xQQLE = sq_CreateDrawOnlyObject(CQBZN27, "character/demoniclancer/effect/animation/extremekillarts/attackc/extremekillarts_frontleaf_c01.ani", ENUM_DRAWLAYER_NORMAL, true);
			CQBZN27.getVar("ExtremeSkillArtsPool").push_obj_vector(CQU6xQQLE);
			CQU6xQQLE = sq_CreateDrawOnlyObject(CQBZN27, "character/demoniclancer/effect/animation/extremekillarts/attackc/extremekillarts_bgleafloop_c01.ani", ENUM_DRAWLAYER_NORMAL, true);
			CQBZN27.getVar("ExtremeSkillArtsPool").push_obj_vector(CQU6xQQLE);
			break;
		}
		break;
	case 3:
		switch(CQvXyTKdu)
		{
		case 0:
			sq_AddDrawOnlyAniFromParent(CQBZN27, "character/demoniclancer/effect/animation/extremekillarts/attackd/extremekillarts_attack_d_bgeffect.ani", 0 ,0 ,0);
			sq_CreateDrawOnlyObject(CQBZN27, "character/demoniclancer/effect/animation/extremekillarts/attackd/extremekillarts_attack_d_bgleaf01.ani", ENUM_DRAWLAYER_NORMAL, true);
			
			if(!CQBZN27.isMyControlObject()) break;
			sq_SetMyShake(CQBZN27, 9, 200);
			break;
		case 402:
			CQBZN27.sq_PlaySound("DL_EXTREME_KILLARTS_FIN");
			break;
		}
		break;
	}
	return true;
}

function getScrollBasisPos_ExtremeSkillArts(CQHCXOhwMfo)
{
	if (!CQHCXOhwMfo) return;
	local CQjSeVNT = CQHCXOhwMfo.getSkillSubState();
	if (CQjSeVNT == 1)
	{
		local CQEi5RP3KA = sq_GetDistancePos(CQHCXOhwMfo.getXPos(), CQHCXOhwMfo.getDirection(), 300);
		local CQ4mamz = CQHCXOhwMfo.getXPos();
		
		local CQQT5a4mP = CQHCXOhwMfo.sq_GetStateTimer();
		CQ4mamz = sq_GetUniformVelocity(CQ4mamz, CQEi5RP3KA, CQQT5a4mP, 300);

		CQHCXOhwMfo.sq_SetCameraScrollPosition(CQ4mamz, CQHCXOhwMfo.getYPos(), 0);
		return true;
	}
	else if (CQjSeVNT == 2)
	{
		local CQEi5RP3KA = sq_GetDistancePos(CQHCXOhwMfo.getXPos(), CQHCXOhwMfo.getDirection(), 300);
		CQHCXOhwMfo.sq_SetCameraScrollPosition(CQEi5RP3KA, CQHCXOhwMfo.getYPos(), 0);
		return true;
	}
	else if (CQjSeVNT == 3)
	{
		local CQEi5RP3KA = sq_GetDistancePos(CQHCXOhwMfo.getXPos(), CQHCXOhwMfo.getDirection(), 300);
		local CQIFHbxiCQ = sq_GetCurrentFrameIndex(CQHCXOhwMfo);
		if(CQIFHbxiCQ < 4)
		{
			CQHCXOhwMfo.sq_SetCameraScrollPosition(CQEi5RP3KA, CQHCXOhwMfo.getYPos(), 0);
			return true;
		}
		else if(CQIFHbxiCQ >= 4 && CQIFHbxiCQ < 6)
		{
			local CQEi5RP3KA = sq_GetDistancePos(CQHCXOhwMfo.getXPos(), CQHCXOhwMfo.getDirection(), 300);
			local CQcQ1LaNF = CQHCXOhwMfo.getCurrentAnimation();
			local CQAzi7US = CQHCXOhwMfo.sq_GetStateTimer() - CQcQ1LaNF.getDelaySum(0, 3);
			local CQd9RYfYwG = CQcQ1LaNF.getDelaySum(4, 5);
			local CQ4mamz = sq_GetUniformVelocity(CQEi5RP3KA, CQHCXOhwMfo.getXPos(), CQAzi7US, CQd9RYfYwG);
			CQHCXOhwMfo.sq_SetCameraScrollPosition(CQ4mamz, CQHCXOhwMfo.getYPos(), 0);
			return true;
		}
	}
	return false;
}

function onAttack_ExtremeSkillArts(CQNMfHsCY, CQbHS5mWIDQ, CQFaYz1z, CQgeCtS6yt)
{
	if(!CQNMfHsCY || CQgeCtS6yt)	return false;
	if(!CQbHS5mWIDQ.isObjectType(17)) 	return false;
	local CQocrFr = CQNMfHsCY.getSkillSubState();
	
	local CQ2f72lQU = CQbHS5mWIDQ.getCurrentAnimation() ? sq_GetHeightObject(CQbHS5mWIDQ)/2:20;
	switch(CQocrFr)
	{
	case 0:
		sq_AddDrawOnlyAniFromParent(CQbHS5mWIDQ, "character/demoniclancer/effect/animation/extremekillarts/attacka/extremekillarts_hit_a.ani", 0 ,0 ,CQ2f72lQU);
		break;
	case 1:
		CQNMfHsCY.getVar("pos").clear_vector();
		break;
	case 3:
		CNSquirrelAppendage.sq_RemoveAppendage(CQbHS5mWIDQ, "character/demoniclancer/2_vanguard/extremeskillarts/ap_extremeskillarts.nut");
		break;
	}
	
	if(CQocrFr < 3 && !CNSquirrelAppendage.sq_IsAppendAppendage(CQbHS5mWIDQ, "character/demoniclancer/2_vanguard/extremeskillarts/ap_extremeskillarts.nut"))
	{
		local CQm1IT3kSrT = CNSquirrelAppendage.sq_AppendAppendage(CQbHS5mWIDQ, CQNMfHsCY, SKILL_EXTREMESKILLARTS, false, "character/demoniclancer/2_vanguard/extremeskillarts/ap_extremeskillarts.nut", true);
		sq_HoldAndDelayDie(CQbHS5mWIDQ, CQNMfHsCY, true, true, true, 120, 220, ENUM_DIRECTION_NEUTRAL, CQm1IT3kSrT);
		
	}
	return true;
}
