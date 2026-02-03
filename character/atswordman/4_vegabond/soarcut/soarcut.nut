
function checkExecutableSkill_SoarCut(CQCkrWBqyq)
{
	if (!CQCkrWBqyq) return false;
	local CQc67DOjXESN9r = CQCkrWBqyq.sq_IsUseSkill(SKILL_SOARCUT);
	
	if (CQc67DOjXESN9r)
	{
		CQCkrWBqyq.sq_IntVectClear();
		CQCkrWBqyq.sq_IntVectPush(0);
		CQCkrWBqyq.sq_AddSetStatePacket(STATE_SOARCUT, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SoarCut(CQACs1lHm3x)
{
	if (!CQACs1lHm3x) return false;
	return true;
}

function onSetState_SoarCut(CQdSTk4oDUZIN, CQyiKwGn8F, CQNmTPy1EM1n, CQbTKNxDMbyqXw)
{
	if(!CQdSTk4oDUZIN) return;
	local CQF8mg5brS9 = CQdSTk4oDUZIN.sq_GetVectorData(CQNmTPy1EM1n, 0);
	CQdSTk4oDUZIN.setSkillSubState(CQF8mg5brS9);
	local CQgB2qEfK9IdC = sq_GetSkillLevel(CQdSTk4oDUZIN, SKILL_SOARCUT);

	CQdSTk4oDUZIN.sq_StopMove();
	CQdSTk4oDUZIN.sq_ZStop();
	switch(CQF8mg5brS9)
	{
	case 0:
		CQdSTk4oDUZIN.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SOARCUTUPPERSLASH);
		CQdSTk4oDUZIN.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SOARCUTLIFTUP);
		CQdSTk4oDUZIN.sq_SetCurrentAttackBonusRate(CQdSTk4oDUZIN.sq_GetBonusRateWithPassive(SKILL_SOARCUT, STATE_SOARCUT, 0,1.0));
		CQdSTk4oDUZIN.getVar("SoarCutDamager").clear_obj_vector();
		CQdSTk4oDUZIN.getVar("pos").clear_vector();
		CQdSTk4oDUZIN.getVar("pos").push_vector(160);
		CQdSTk4oDUZIN.getVar("pos").push_vector(0);
		CQdSTk4oDUZIN.getVar("pos").push_vector(0);
		CQdSTk4oDUZIN.getVar("SoarCut").clear_vector();
		CQdSTk4oDUZIN.getVar("SoarCut").push_vector(CQdSTk4oDUZIN.sq_GetIntData(SKILL_SOARCUT, 5));
		if(CQdSTk4oDUZIN.isMyControlObject())
			sq_SetMyShake(CQdSTk4oDUZIN, 2, 100);
		break;
	case 1:
		CQdSTk4oDUZIN.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SOARCUTJUMP);
		if(CQdSTk4oDUZIN.getVar("pos").get_vector(2) == 0 && CQdSTk4oDUZIN.getVar("pos").get_vector(1) != 0)
			CQdSTk4oDUZIN.getVar("pos").set_vector(0, CQdSTk4oDUZIN.getVar("pos").get_vector(1));
		break;
	case 2:
		CQdSTk4oDUZIN.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SOARCUTAERIALSLASHEX);
		break;
	case 3:	
		CQdSTk4oDUZIN.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SOARCUTFALLINGEX);
		CQdSTk4oDUZIN.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SOARCUTAERIAL);
		CQdSTk4oDUZIN.sq_SetCurrentAttackBonusRate(CQdSTk4oDUZIN.sq_GetBonusRateWithPassive(SKILL_SOARCUT, STATE_SOARCUT, 1,1.0));
		break;
	case 4:	
		CQdSTk4oDUZIN.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SOARCUTFALLINGEX);
		CQdSTk4oDUZIN.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SOARCUTAERIAL);
		CQdSTk4oDUZIN.sq_SetCurrentAttackBonusRate(CQdSTk4oDUZIN.sq_GetBonusRateWithPassive(SKILL_SOARCUT, STATE_SOARCUT, 2,1.0));
		break;
	case 5:
		CQdSTk4oDUZIN.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SOARCUTFINISHEFFECTEX);
		CQdSTk4oDUZIN.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SOARCUTFINISH);
		CQdSTk4oDUZIN.sq_SetCurrentAttackBonusRate(CQdSTk4oDUZIN.sq_GetBonusRateWithPassive(SKILL_SOARCUT, STATE_SOARCUT, 3,1.0));
		for(local CQoFoInVRc = 0; CQoFoInVRc < CQdSTk4oDUZIN.getVar("SoarCutDamager").get_obj_vector_size(); CQoFoInVRc++)
		{
			local CQ2pgCdtOPGL = CQdSTk4oDUZIN.getVar("SoarCutDamager").get_obj_vector(CQoFoInVRc);
			CQ2pgCdtOPGL = sq_GetCNRDObjectToCollisionObject(CQ2pgCdtOPGL);
			if(!CQ2pgCdtOPGL) continue;
			CNSquirrelAppendage.sq_RemoveAppendage(CQ2pgCdtOPGL, "character/atswordman/4_vegabond/soarcut/ap_soarcut.nut");
		}
		if(CQdSTk4oDUZIN.isMyControlObject())
		{
			sq_SetMyShake(CQdSTk4oDUZIN, 6, 150);
			sq_flashScreen(CQdSTk4oDUZIN,0, 50, 0, 152, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM);
		}
		break;
	}
	CQdSTk4oDUZIN.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_SoarCut(CQmEDfXc47bPLT)
{
	if(!CQmEDfXc47bPLT) return;
	if(!CQmEDfXc47bPLT.isMyControlObject()) return;
	local CQJwvUa7nwV = CQmEDfXc47bPLT.getSkillSubState();
	switch(CQJwvUa7nwV)
	{
	case 0:
		if(CQmEDfXc47bPLT.getVar("SoarCutDamager").get_obj_vector_size() > 0)
		{
			CQmEDfXc47bPLT.sq_IntVectClear();
			CQmEDfXc47bPLT.sq_IntVectPush(1);
			CQmEDfXc47bPLT.sq_AddSetStatePacket(STATE_SOARCUT, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
			CQmEDfXc47bPLT.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 5:
		CQmEDfXc47bPLT.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQmEDfXc47bPLT.sq_IntVectClear();
		CQmEDfXc47bPLT.sq_IntVectPush(CQJwvUa7nwV + 1);
		CQmEDfXc47bPLT.sq_AddSetStatePacket(STATE_SOARCUT, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onAttack_SoarCut(CQNJ6ItXdo, CQronqwwdyoSqq, CQ5MB8Sloqod, CQwHWvrL9HR2Ek)
{
	if(!CQNJ6ItXdo || CQwHWvrL9HR2Ek)	return false;
	local CQZa8oTaw2A = CQNJ6ItXdo.getSkillSubState();
	switch(CQZa8oTaw2A)
	{
	case 0:
		CQNJ6ItXdo.getVar("SoarCutDamager").push_obj_vector(CQronqwwdyoSqq);
		if(sq_IsFixture(CQronqwwdyoSqq))
			CQNJ6ItXdo.getVar("pos").set_vector(1, CQronqwwdyoSqq.getCurrentAnimation() ? sq_GetObjectHeight(CQronqwwdyoSqq):0);
		else
			CQNJ6ItXdo.getVar("pos").set_vector(2, 180);
		if(!sq_IsHoldable(CQNJ6ItXdo,CQronqwwdyoSqq)) break;
		local CQzeOJ2q1UzPa = CNSquirrelAppendage.sq_AppendAppendage(CQronqwwdyoSqq, CQNJ6ItXdo, SKILL_SOARCUT, false, "character/atswordman/4_vegabond/soarcut/ap_soarcut.nut", true);
		if(CQzeOJ2q1UzPa)
		{
			sq_HoldAndDelayDie(CQronqwwdyoSqq, CQNJ6ItXdo, true, false, true, 150, 150, sq_GetOppositeDirection(CQNJ6ItXdo.getDirection()), CQzeOJ2q1UzPa);
			sq_MoveToAppendageForce(CQronqwwdyoSqq, CQNJ6ItXdo, CQNJ6ItXdo, 100, 0, 180, 160, true, CQzeOJ2q1UzPa,true);
		}
		break;
	}
}

function onProc_SoarCut(CQOcz6D3YF)
{
	if(!CQOcz6D3YF) return;
	local CQVfZcYHsMmqsr = CQOcz6D3YF.getSkillSubState();
	switch(CQVfZcYHsMmqsr)
	{
	case 1:
		local CQY2ly7mgvM = CQOcz6D3YF.getVar("pos").get_vector(0);
		sq_setCurrentAxisPos(CQOcz6D3YF, 2, sq_GetUniformVelocity(0, CQY2ly7mgvM, CQOcz6D3YF.sq_GetStateTimer(), sq_GetCurrentAnimation(CQOcz6D3YF).getDelaySum(0, 2)));
		break;
	case 4:
		local CQY2ly7mgvM = CQOcz6D3YF.getVar("pos").get_vector(0);
		sq_setCurrentAxisPos(CQOcz6D3YF, 2, sq_GetUniformVelocity(CQY2ly7mgvM, 0, CQOcz6D3YF.sq_GetStateTimer(), sq_GetCurrentAnimation(CQOcz6D3YF).getDelaySum(0, 2)));
		if(sq_GetCurrentFrameIndex(CQOcz6D3YF) > 2 && CQOcz6D3YF.isMyControlObject())
		{
			CQOcz6D3YF.sq_IntVectClear();
			CQOcz6D3YF.sq_IntVectPush(5);
			CQOcz6D3YF.sq_AddSetStatePacket(STATE_SOARCUT, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	}
}

function onKeyFrameFlag_SoarCut(CQfIQ4pMZ9, CQuW4lbiUca4)
{
	if (!CQfIQ4pMZ9) return false;
	local CQMvEW9vSOjCqe = sq_GetSkillLevel(CQfIQ4pMZ9, SKILL_SOARCUT);
	local CQnghSOdl7F = CQfIQ4pMZ9.getSkillSubState();
	switch(CQnghSOdl7F)
	{
	case 3:
		CQfIQ4pMZ9.getVar("SoarCut").set_vector(0, CQfIQ4pMZ9.getVar("SoarCut").get_vector(0) - 1);
		if(CQfIQ4pMZ9.getVar("SoarCut").get_vector(0) <= 0)
		{
			CQfIQ4pMZ9.sq_IntVectClear();
			CQfIQ4pMZ9.sq_IntVectPush(4);
			CQfIQ4pMZ9.sq_AddSetStatePacket(STATE_SOARCUT, STATE_PRIORITY_IGNORE_FORCE, true);
			break;
		}
		CQfIQ4pMZ9.resetHitObjectList();
		break;
	case 4:
		for(local CQG3G1QSpwYpQ = 0; CQG3G1QSpwYpQ < CQfIQ4pMZ9.getVar("SoarCutDamager").get_obj_vector_size(); CQG3G1QSpwYpQ++)
		{
			local CQh4hkhtNs = CQfIQ4pMZ9.getVar("SoarCutDamager").get_obj_vector(CQG3G1QSpwYpQ);
			CQh4hkhtNs = sq_GetCNRDObjectToCollisionObject(CQh4hkhtNs);
			if(!CQh4hkhtNs) continue;
			local CQpZGwNxe5wY = CNSquirrelAppendage.sq_GetAppendage(CQh4hkhtNs, "character/atswordman/4_vegabond/soarcut/ap_soarcut.nut");
			if(CQpZGwNxe5wY)
				sq_MoveToAppendageForce(CQh4hkhtNs, CQfIQ4pMZ9, CQfIQ4pMZ9, 100, 0, 0, 0, true, CQpZGwNxe5wY,true);
		}
		break;
	}
	return true;
}
