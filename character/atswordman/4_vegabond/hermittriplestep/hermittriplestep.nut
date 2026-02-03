

function checkExecutableSkill_HermitTripleStep(CQ2AxU3lwWC2)
{
	if (!CQ2AxU3lwWC2) return false;
	local CQmuXEF4HXwLlT = CQ2AxU3lwWC2.sq_IsUseSkill(SKILL_HERMITTRIPLESTEP);
	
	if (CQmuXEF4HXwLlT)
	{
		CQ2AxU3lwWC2.sq_IntVectClear();
		CQ2AxU3lwWC2.sq_IntVectPush(0);
		CQ2AxU3lwWC2.sq_AddSetStatePacket(STATE_HERMITTRIPLESTEP, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_HermitTripleStep(CQJUeZyJYz4)
{
	if (!CQJUeZyJYz4) return false;
	return true;
}

function onSetState_HermitTripleStep(CQkk68xqIsoD8, CQa6avZjhL, CQ5CkoE1ykPe, CQwSJJnoXEzY44)
{
	if(!CQkk68xqIsoD8) return;
	local CQZim6dnm2K = CQkk68xqIsoD8.sq_GetVectorData(CQ5CkoE1ykPe, 0);
	CQkk68xqIsoD8.setSkillSubState(CQZim6dnm2K);
	local CQzmJcXfDhU55 = sq_GetSkillLevel(CQkk68xqIsoD8, SKILL_HERMITTRIPLESTEP);
	local CQOlUyaD7i = CQkk68xqIsoD8.sq_GetIntData(SKILL_HERMITTRIPLESTEP, 2);
	local CQ881GjypMWD = CQkk68xqIsoD8.getVar("aniSpeedRate").getFloat(0);
	
	CQkk68xqIsoD8.sq_StopMove();
	switch(CQZim6dnm2K)
	{
	case 0:
		CQkk68xqIsoD8.sq_PlaySound("R_SW_FLOWER_BLADE_SLASH_01");
		CQkk68xqIsoD8.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HERMITTRIPLESTEPCAST);
		CQkk68xqIsoD8.getVar("hermitTripleStepDamager").clear_obj_vector();
		CQkk68xqIsoD8.getVar("hermitTripleStep").setBool(0, false);
		CQkk68xqIsoD8.getVar("extraRate").setFloat(0, 0.0);
		CQkk68xqIsoD8.getVar("hermitTripleStepSX").setInt(0, CQkk68xqIsoD8.getXPos());
		break;
	case 1:
		CQkk68xqIsoD8.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HERMITTRIPLESTEPATTACK1);
		CQkk68xqIsoD8.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_HERMITTRIPLESTEPPROVOCATIONED);
		CQkk68xqIsoD8.getVar("pos").clear_vector();
		CQkk68xqIsoD8.getVar("pos").push_vector(CQkk68xqIsoD8.getXPos());
		CQkk68xqIsoD8.getVar("pos").push_vector(sq_GetDistancePos(CQkk68xqIsoD8.getXPos(), CQkk68xqIsoD8.getDirection(), CQOlUyaD7i/2));
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQkk68xqIsoD8, "character/swordman/effect/animation/athermittriplestep/attacka_back_leef02.ani", 0, 0, 0), CQ881GjypMWD);
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQkk68xqIsoD8, "character/swordman/effect/animation/athermittriplestep/attacka_front_leef03.ani", 0, 0, 0), CQ881GjypMWD);
		break;
	case 2:
		CQkk68xqIsoD8.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HERMITTRIPLESTEPATTACK2);
		CQkk68xqIsoD8.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_HERMITTRIPLESTEPPROVOCATIONED);
		CQkk68xqIsoD8.getVar("pos").clear_vector();
		CQkk68xqIsoD8.getVar("pos").push_vector(CQkk68xqIsoD8.getXPos());
		CQkk68xqIsoD8.getVar("pos").push_vector(sq_GetDistancePos(CQkk68xqIsoD8.getXPos(), CQkk68xqIsoD8.getDirection(), CQOlUyaD7i/4));
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQkk68xqIsoD8, "character/swordman/effect/animation/athermittriplestep/attackb_back_leef02.ani", 0, 0, 0), CQ881GjypMWD);
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQkk68xqIsoD8, "character/swordman/effect/animation/athermittriplestep/attackb_front_leef03.ani", 0, 0, 0), CQ881GjypMWD);
		break;
	case 3:
		CQkk68xqIsoD8.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HERMITTRIPLESTEPATTACK3);
		CQkk68xqIsoD8.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_HERMITTRIPLESTEPPROVOCATIONED);
		CQkk68xqIsoD8.getVar("pos").clear_vector();
		CQkk68xqIsoD8.getVar("pos").push_vector(CQkk68xqIsoD8.getXPos());
		CQkk68xqIsoD8.getVar("pos").push_vector(sq_GetDistancePos(CQkk68xqIsoD8.getXPos(), CQkk68xqIsoD8.getDirection(), CQOlUyaD7i/4));
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQkk68xqIsoD8, "character/swordman/effect/animation/athermittriplestep/attackc_back_leef02.ani", 0, 0, 0), CQ881GjypMWD);
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQkk68xqIsoD8, "character/swordman/effect/animation/athermittriplestep/attackc_front_leef01.ani", 0, 0, 0), CQ881GjypMWD);
		break;
	case 4:	
		CQkk68xqIsoD8.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HERMITTRIPLESTEPLAST1);
		CQkk68xqIsoD8.getVar("pos").clear_vector();
		CQkk68xqIsoD8.getVar("pos").push_vector(CQkk68xqIsoD8.getXPos());
		CQkk68xqIsoD8.getVar("pos").push_vector(sq_GetDistancePos(CQkk68xqIsoD8.getXPos(), CQkk68xqIsoD8.getDirection(), -CQOlUyaD7i));
		break;
	case 5:	
		CQkk68xqIsoD8.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HERMITTRIPLESTEPLAST1FRONT);
		CQkk68xqIsoD8.setDirection(sq_GetOppositeDirection(CQkk68xqIsoD8.getDirection()));
		break;
	case 6:
		CQkk68xqIsoD8.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HERMITTRIPLESTEPLAST2);
		CQkk68xqIsoD8.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_HERMITTRIPLESTEPFINISH);
		CQkk68xqIsoD8.sq_SetCurrentAttackBonusRate(CQkk68xqIsoD8.sq_GetBonusRateWithPassive(SKILL_HERMITTRIPLESTEP, STATE_HERMITTRIPLESTEP, 0,1.0));
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQkk68xqIsoD8, "character/swordman/effect/animation/athermittriplestep/lastb_effect02.ani", 0, 0, 0), CQ881GjypMWD);
		
		local CQYBi41cNv7 = null;
		for(local CQSFRlSVxyaeC = 0; CQSFRlSVxyaeC < CQkk68xqIsoD8.getVar("hermitTripleStepDamager").get_obj_vector_size(); CQSFRlSVxyaeC++)
		{
			local CQfpDWrPJV = CQkk68xqIsoD8.getVar("hermitTripleStepDamager").get_obj_vector(CQSFRlSVxyaeC);
			CQfpDWrPJV = sq_GetCNRDObjectToCollisionObject(CQfpDWrPJV);
			if(!CQfpDWrPJV) continue;
			CNSquirrelAppendage.sq_RemoveAppendage(CQfpDWrPJV, "character/atswordman/4_vegabond/hermittriplestep/ap_hermittriplestep.nut");
			if(CQfpDWrPJV.isInDamagableState(CQkk68xqIsoD8))
			{
				local CQuQYSTxRcDh = CQfpDWrPJV.getCurrentAnimation() ? sq_GetObjectHeight(CQfpDWrPJV)/2:20;
				sq_SendHitObjectPacket(CQkk68xqIsoD8, CQfpDWrPJV, 0, 0, CQuQYSTxRcDh);
				sq_AddDrawOnlyAniFromParent(CQfpDWrPJV, "character/swordman/effect/animation/athermittriplestep/hit_effect02.ani", 0, 0, CQuQYSTxRcDh);
			}
			CQfpDWrPJV = sq_GetCNRDObjectToActiveObject(CQfpDWrPJV);
			if(!CQfpDWrPJV) continue;
			if(CQfpDWrPJV.isBoss())
				CQYBi41cNv7 = CQfpDWrPJV;
			else
			{
				if(sq_IsHellMonster(CQfpDWrPJV))
					CQYBi41cNv7 = CQfpDWrPJV;
				else
				{
					if(sq_IsNamed(CQfpDWrPJV))
						CQYBi41cNv7 = CQfpDWrPJV;
					else
						CQYBi41cNv7 = CQfpDWrPJV;
				}
			}
		}
		if(!CQYBi41cNv7 || sq_GetIntData(CQkk68xqIsoD8, SKILL_HERMITTRIPLESTEP, 0) == 0) break;
		local CQMzV127OOY5Kz = sq_GetDistancePos(CQYBi41cNv7.getXPos(), CQkk68xqIsoD8.getDirection(), -100);
		CQkk68xqIsoD8.sq_SetfindNearLinearMovablePos(CQMzV127OOY5Kz, CQYBi41cNv7.getYPos(), CQkk68xqIsoD8.getXPos(), CQkk68xqIsoD8.getYPos(), 10);
		break;
	}
	changQingSetAnimationATSwordman(CQkk68xqIsoD8, "extraRate");
}

function onEndState_HermitTripleStep(CQnxYkiZ4X6, CQGdVwYenlEFL)
{
	if(!CQnxYkiZ4X6) return;
	
	if(CQGdVwYenlEFL != STATE_HERMITTRIPLESTEP)
		sq_MoveToNearMovablePos(CQnxYkiZ4X6, CQnxYkiZ4X6.getXPos(), CQnxYkiZ4X6.getYPos(), 0, CQnxYkiZ4X6.getXPos(), CQnxYkiZ4X6.getYPos(), CQnxYkiZ4X6.getZPos(), 800, -1, 3);
}

function onAttack_HermitTripleStep(CQhMrP7TCs, CQpH7NK4T4Ds, CQ3aIgoaokctGl, CQqelqbm8pZ)
{
	if(!CQhMrP7TCs || CQqelqbm8pZ)	return false;
	local CQKcLIBhQ2qka = CQhMrP7TCs.getSkillSubState();
	if(CQKcLIBhQ2qka < 4)
	{
		CQhMrP7TCs.getVar("hermitTripleStepDamager").push_obj_vector(CQpH7NK4T4Ds);
		
		if(sq_IsHoldable(CQhMrP7TCs, CQpH7NK4T4Ds) && CQpH7NK4T4Ds.isObjectType(17))
		{
			local CQTRTCOHMh = CNSquirrelAppendage.sq_AppendAppendage(CQpH7NK4T4Ds, CQhMrP7TCs, SKILL_HERMITTRIPLESTEP, false, "character/atswordman/4_vegabond/hermittriplestep/ap_hermittriplestep.nut", true);
			if(CQTRTCOHMh)
				sq_HoldAndDelayDie(CQpH7NK4T4Ds, CQhMrP7TCs, true, true, true, 0, 0, ENUM_DIRECTION_NEUTRAL, CQTRTCOHMh);
		}
	}
	return true;
}

function onEndCurrentAni_HermitTripleStep(CQs2KfQiciuN)
{
	if(!CQs2KfQiciuN) return;
	if(!CQs2KfQiciuN.isMyControlObject()) return;
	local CQ6KqnhbsN9Hi5 = CQs2KfQiciuN.getSkillSubState();
	switch(CQ6KqnhbsN9Hi5)
	{
	case 6:
		CQs2KfQiciuN.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 3:
		CQs2KfQiciuN.sq_IntVectClear();
		CQs2KfQiciuN.sq_IntVectPush(CQs2KfQiciuN.getVar("hermitTripleStep").getBool(0) ? 5:4);
		CQs2KfQiciuN.sq_AddSetStatePacket(STATE_HERMITTRIPLESTEP, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 4:
		CQs2KfQiciuN.sq_IntVectClear();
		CQs2KfQiciuN.sq_IntVectPush(6);
		CQs2KfQiciuN.sq_AddSetStatePacket(STATE_HERMITTRIPLESTEP, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQs2KfQiciuN.sq_IntVectClear();
		CQs2KfQiciuN.sq_IntVectPush(CQ6KqnhbsN9Hi5 + 1);
		CQs2KfQiciuN.sq_AddSetStatePacket(STATE_HERMITTRIPLESTEP, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_HermitTripleStep(CQeI3ENMgvI)
{
	if(!CQeI3ENMgvI) return;
	local CQXWpZPDtykto = CQeI3ENMgvI.getSkillSubState();
	switch(CQXWpZPDtykto)
	{
	case 1:
	case 2:
	case 3:
	case 4:
		local CQxvg8zvZV = CQeI3ENMgvI.getVar("pos").get_vector(0);
		local CQPgFv4dUxbk = CQXWpZPDtykto == 4 ? CQeI3ENMgvI.getVar("hermitTripleStepSX").getInt(0):CQeI3ENMgvI.getVar("pos").get_vector(1);
		local CQB3boGVSOV8t4 = sq_GetUniformVelocity(CQxvg8zvZV, CQPgFv4dUxbk, CQeI3ENMgvI.sq_GetStateTimer(), sq_GetCurrentAnimation(CQeI3ENMgvI).getDelaySum(0, 0));
		if(CQeI3ENMgvI.isMovablePos(CQB3boGVSOV8t4, CQeI3ENMgvI.getYPos()))
		sq_setCurrentAxisPos(CQeI3ENMgvI, 0, CQB3boGVSOV8t4);
		if(CQeI3ENMgvI.sq_GetInputDirection(0) == CQeI3ENMgvI.getDirection())
			CQeI3ENMgvI.getVar("hermitTripleStep").setBool(0, true);
		break;
	}
}

function onKeyFrameFlag_HermitTripleStep(CQNYyzrfqG5U, CQg6lLqrxIL)
{
	if (!CQNYyzrfqG5U) return false;
	local CQQ2JTBZAAIH5I = sq_GetSkillLevel(CQNYyzrfqG5U, SKILL_HERMITTRIPLESTEP);
	local CQA7I1YZov = CQNYyzrfqG5U.getSkillSubState();
	local CQzwmsps54 = CQNYyzrfqG5U.getVar("aniSpeedRate").getFloat(0);
	switch(CQA7I1YZov)
	{
	case 0:
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQNYyzrfqG5U, "character/swordman/effect/animation/athermittriplestep/cast_dust.ani", 0, 0, 0), CQzwmsps54);
		if(!CQNYyzrfqG5U.isMyControlObject()) break;
		sq_flashScreen(CQNYyzrfqG5U,60, 420, 0, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 1:
		if(!CQNYyzrfqG5U.isMyControlObject() || CQg6lLqrxIL != 400) break;
		sq_flashScreen(CQNYyzrfqG5U,0, 120, 0, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 2:
		if(!CQNYyzrfqG5U.isMyControlObject()) break;
		sq_flashScreen(CQNYyzrfqG5U,0, 120, 0, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		break;
	case 3:
		if(!CQNYyzrfqG5U.isMyControlObject() || CQg6lLqrxIL != 400) break;
		sq_flashScreen(CQNYyzrfqG5U,0, 120, 360, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 4:
		if(!CQNYyzrfqG5U.isMyControlObject()) break;
		sq_flashScreen(CQNYyzrfqG5U,720, 120, 0, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 5:
		if(!CQNYyzrfqG5U.isMyControlObject()) break;
		sq_flashScreen(CQNYyzrfqG5U,720, 120, 0, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		break;
	case 6:
		if(!CQNYyzrfqG5U.isMyControlObject()) break;
		if(CQg6lLqrxIL == 400)
			sq_flashScreen(CQNYyzrfqG5U,0, 0, 600, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM);
		else if(CQg6lLqrxIL == 0)
			sq_SetMyShake(CQNYyzrfqG5U, 6, 250);
		break;
	}
	return true;
}


