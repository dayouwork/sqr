
function checkExecutableSkill_Nightfall(CQZ8kyTivjBhz)
{
	if (!CQZ8kyTivjBhz) return false;
	if(CQZ8kyTivjBhz.sq_GetIntData(SKILL_NIGHTFALL, 11) < 1 && (CQZ8kyTivjBhz.getState() == 3 || CQZ8kyTivjBhz.getState() == 4))
		return false;
	
	local CQzBaG2bZo = CQZ8kyTivjBhz.sq_IsUseSkill(SKILL_NIGHTFALL);
	if (CQzBaG2bZo)
	{
		CQZ8kyTivjBhz.getVar("deepDuskUse").setBool(0, false);
		CQZ8kyTivjBhz.sq_IntVectClear();
		CQZ8kyTivjBhz.sq_IntVectPush(CQZ8kyTivjBhz.getZPos() > 0 ? 0:10);
		CQZ8kyTivjBhz.sq_AddSetStatePacket(STATE_NIGHTFALL, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Nightfall(CQOFk4DMhM57)
{
	if (!CQOFk4DMhM57) return false;
	if(CQOFk4DMhM57.sq_GetIntData(SKILL_NIGHTFALL, 11) < 1 && (CQOFk4DMhM57.getState() == 3 || CQOFk4DMhM57.getState() == 4))
		return false;
	
	return true;
}

function onSetState_Nightfall(CQ8EHlvSybpNjA, CQWwUW8t6ug, CQCx1SLdmBSs, CQcdi1pCDcxtfw)
{
	if(!CQ8EHlvSybpNjA) return;
	local CQAMRkbWztL = CQ8EHlvSybpNjA.sq_GetVectorData(CQCx1SLdmBSs, 0);
	CQ8EHlvSybpNjA.setSkillSubState(CQAMRkbWztL);
	local CQdHuw9xECmk1 = sq_GetSkillLevel(CQ8EHlvSybpNjA, SKILL_NIGHTFALL);

	CQ8EHlvSybpNjA.sq_StopMove();
	CQ8EHlvSybpNjA.sq_ZStop();
	switch(CQAMRkbWztL)
	{
	case 0:
		CQ8EHlvSybpNjA.sq_PlaySound("RG_SW_NIGHTFALL_01");
		CQ8EHlvSybpNjA.sq_PlaySound("SW_NIGHTFALL_01_A");
		CQ8EHlvSybpNjA.sq_SetCurrentAnimation(ATSWORDMAN_ANI_NIGHTFALLAIRBACKJUMP_BODY);
		Body5Blade(CQ8EHlvSybpNjA, "NIGHTFALLAIRBACKJUMP_BODY");
		CQ8EHlvSybpNjA.setShowEquipmentLayer(10, false);
		CQ8EHlvSybpNjA.getVar("licenseInfo").clear_vector();
		CQ8EHlvSybpNjA.getVar("licenseInfo").push_vector(CQ8EHlvSybpNjA.sq_GetBonusRateWithPassive(SKILL_NIGHTFALL, STATE_NIGHTFALL, 0,1.0)*CQ8EHlvSybpNjA.sq_GetIntData(SKILL_NIGHTFALL, 13));
		local CQyafPO7fz = CNSquirrelAppendage.sq_AppendAppendage(CQ8EHlvSybpNjA, CQ8EHlvSybpNjA, SKILL_NIGHTFALL, false, "character/atswordman/5_blade/nightfall/ap_nightfall.nut", true);
		if(CQyafPO7fz)
		{
			local CQNeSNQIrsyN = CQyafPO7fz.sq_GetOcularSpectrum("ocularSpectrum");
			if(!CQNeSNQIrsyN)
				CQNeSNQIrsyN = CQyafPO7fz.sq_AddOcularSpectrum("ocularSpectrum", CQ8EHlvSybpNjA, CQ8EHlvSybpNjA, 100);
			sq_SetParameterOcularSpectrum(CQNeSNQIrsyN, 500, 100, true, sq_RGBA(78, 47, 150, 255), sq_RGBA(78, 47, 150, 44), 2, 2, 2);
			sq_SetParameterOcularSpectrum(CQNeSNQIrsyN, 500, 100, true, sq_RGBA(78, 47, 150, 255), sq_RGBA(78, 47, 150, 44), 2, 0, 1);
		}
		
		CQ8EHlvSybpNjA.getVar("pos").clear_vector();
		CQ8EHlvSybpNjA.getVar("pos").push_vector(CQ8EHlvSybpNjA.getXPos());
		CQ8EHlvSybpNjA.getVar("pos").push_vector(sq_GetDistancePos(CQ8EHlvSybpNjA.getXPos(), CQ8EHlvSybpNjA.getDirection(), -CQ8EHlvSybpNjA.sq_GetIntData(SKILL_NIGHTFALL, 12)/2));
		CQ8EHlvSybpNjA.getVar("pos").push_vector(sq_GetDistancePos(CQ8EHlvSybpNjA.getXPos(), CQ8EHlvSybpNjA.getDirection(), -CQ8EHlvSybpNjA.sq_GetIntData(SKILL_NIGHTFALL, 12)));
		CQ8EHlvSybpNjA.getVar("pos").push_vector(CQ8EHlvSybpNjA.getZPos());
		if(CQ8EHlvSybpNjA.sq_GetIntData(SKILL_NIGHTFALL, 11) > 0)
			sq_SendMessage(CQ8EHlvSybpNjA, 3, 1, 0);
		break;
	case 1:
		CQ8EHlvSybpNjA.sq_SetCurrentAnimation(ATSWORDMAN_ANI_NIGHTFALLAIRREADYBODY_BODY);
		Body5Blade(CQ8EHlvSybpNjA, "NIGHTFALLAIRREADYBODY_BODY");
		break;
	case 2:
		CQ8EHlvSybpNjA.sq_PlaySound("SW_NIGHTFALL_02_A");
		CQ8EHlvSybpNjA.sq_PlaySound("RG_SW_NIGHTFALL_02");
		CQ8EHlvSybpNjA.sq_SetCurrentAnimation(ATSWORDMAN_ANI_NIGHTFALLSKIPAIRREADYATTACK_BODY);
		Body5Blade(CQ8EHlvSybpNjA, "NIGHTFALLSKIPAIRREADYATTACK_BODY");
		CQ8EHlvSybpNjA.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_NIGHTFALL_MULTIHIT);
		CQ8EHlvSybpNjA.sq_SetCurrentAttackBonusRate(CQ8EHlvSybpNjA.sq_GetBonusRateWithPassive(SKILL_NIGHTFALL, STATE_NIGHTFALL, 0,1.0));
		CQ8EHlvSybpNjA.getVar("licenseInfo").clear_vector();
		if(!CQ8EHlvSybpNjA.isMyControlObject()) break;
		sq_SetMyShake(CQ8EHlvSybpNjA, 4, 300);	
		sq_flashScreen(CQ8EHlvSybpNjA,0, 200, 150, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		CQ8EHlvSybpNjA.sq_StartWrite();
		CQ8EHlvSybpNjA.sq_WriteDword(SKILL_NIGHTFALL);
		CQ8EHlvSybpNjA.sq_WriteDword(CQ8EHlvSybpNjA.sq_GetBonusRateWithPassive(SKILL_NIGHTFALL, STATE_NIGHTFALL, 0,1.0));	
		CQ8EHlvSybpNjA.sq_WriteDword(CQ8EHlvSybpNjA.sq_GetIntData(SKILL_NIGHTFALL, 8));							
		CQ8EHlvSybpNjA.sq_WriteDword(CQ8EHlvSybpNjA.sq_GetIntData(SKILL_NIGHTFALL, 13));							
		CQ8EHlvSybpNjA.sq_SendCreatePassiveObjectPacket(24381, 0, 60, 0, 0);
		break;
	case 10:
		CQ8EHlvSybpNjA.getVar("licenseInfo").clear_vector();
		CQ8EHlvSybpNjA.getVar("licenseInfo").push_vector(CQ8EHlvSybpNjA.sq_GetBonusRateWithPassive(SKILL_NIGHTFALL, STATE_NIGHTFALL, 0,1.0)*CQ8EHlvSybpNjA.sq_GetIntData(SKILL_NIGHTFALL, 13));
		CQ8EHlvSybpNjA.sq_SetCurrentAnimation(ATSWORDMAN_ANI_NIGHTFALLREADYBODY_BODY);
		Body5Blade(CQ8EHlvSybpNjA, "NIGHTFALLREADYBODY_BODY");
		CQ8EHlvSybpNjA.setShowEquipmentLayer(10, false);
		local CQyafPO7fz = CNSquirrelAppendage.sq_AppendAppendage(CQ8EHlvSybpNjA, CQ8EHlvSybpNjA, SKILL_NIGHTFALL, false, "character/atswordman/5_blade/nightfall/ap_nightfall.nut", true);
		if(CQyafPO7fz)
		{
			local CQNeSNQIrsyN = CQyafPO7fz.sq_GetOcularSpectrum("ocularSpectrum");
			if(!CQNeSNQIrsyN)
				CQNeSNQIrsyN = CQyafPO7fz.sq_AddOcularSpectrum("ocularSpectrum", CQ8EHlvSybpNjA, CQ8EHlvSybpNjA, 100);
			sq_SetParameterOcularSpectrum(CQNeSNQIrsyN, 500, 100, true, sq_RGBA(78, 47, 150, 255), sq_RGBA(78, 47, 150, 44), 2, 2, 2);
			sq_SetParameterOcularSpectrum(CQNeSNQIrsyN, 500, 100, true, sq_RGBA(78, 47, 150, 255), sq_RGBA(78, 47, 150, 44), 2, 0, 1);
		}
		
		CQ8EHlvSybpNjA.getVar("pos").clear_vector();
		CQ8EHlvSybpNjA.getVar("pos").push_vector(CQ8EHlvSybpNjA.getXPos());
		CQ8EHlvSybpNjA.getVar("pos").push_vector(sq_GetDistancePos(CQ8EHlvSybpNjA.getXPos(), CQ8EHlvSybpNjA.getDirection(), -CQ8EHlvSybpNjA.sq_GetIntData(SKILL_NIGHTFALL, 12)));
		CQ8EHlvSybpNjA.getVar("pos").push_vector(CQ8EHlvSybpNjA.getZPos());
		break;
	case 11:
		CQ8EHlvSybpNjA.sq_PlaySound("SW_NIGHTFALL_02_A");
		CQ8EHlvSybpNjA.sq_SetCurrentAnimation(ATSWORDMAN_ANI_NIGHTFALLATTACK_BODY);
		Body5Blade(CQ8EHlvSybpNjA, "NIGHTFALLATTACK_BODY");
		CQ8EHlvSybpNjA.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_NIGHTFALL_MULTIHIT);
		CQ8EHlvSybpNjA.sq_SetCurrentAttackBonusRate(CQ8EHlvSybpNjA.sq_GetBonusRateWithPassive(SKILL_NIGHTFALL, STATE_NIGHTFALL, 0,1.0));
		CQ8EHlvSybpNjA.getVar("licenseInfo").clear_vector();
		if(!CQ8EHlvSybpNjA.isMyControlObject()) break;
		sq_SetMyShake(CQ8EHlvSybpNjA, 4, 300);
		sq_flashScreen(CQ8EHlvSybpNjA,0, 200, 150, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		CQ8EHlvSybpNjA.sq_StartWrite();
		CQ8EHlvSybpNjA.sq_WriteDword(SKILL_NIGHTFALL);
		CQ8EHlvSybpNjA.sq_WriteDword(CQ8EHlvSybpNjA.sq_GetBonusRateWithPassive(SKILL_NIGHTFALL, STATE_NIGHTFALL, 0,1.0));	
		CQ8EHlvSybpNjA.sq_WriteDword(CQ8EHlvSybpNjA.sq_GetIntData(SKILL_NIGHTFALL, 8));							
		CQ8EHlvSybpNjA.sq_WriteDword(CQ8EHlvSybpNjA.sq_GetIntData(SKILL_NIGHTFALL, 13));							
		CQ8EHlvSybpNjA.sq_SendCreatePassiveObjectPacket(24381, 0, 60, 0, 0);
		break;
	}
	CQ8EHlvSybpNjA.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndState_Nightfall(CQg1rIAKOEktB, CQoJ7CeE42)
{
	if(!CQg1rIAKOEktB) return;
	if(CQoJ7CeE42 != STATE_NIGHTFALL)
	{
		if(CQg1rIAKOEktB.sq_GetIntData(SKILL_NIGHTFALL, 11) > 0)
			sq_SendMessage(CQg1rIAKOEktB, 3, 0, 0);
		CQg1rIAKOEktB.setShowEquipmentLayer(10, true);
		if(!FORCEUSESKILLINFO_LICENSESTATE.rawin(CQoJ7CeE42))
			CQg1rIAKOEktB.getVar("licenseInfo").clear_vector();
	}
	
}

function onEndCurrentAni_Nightfall(CQ2sIf5mujvT)
{
	if(!CQ2sIf5mujvT) return;
	if(!CQ2sIf5mujvT.isMyControlObject()) return;
	local CQkI7nH2CoC8Zk = CQ2sIf5mujvT.getSkillSubState();
	switch(CQkI7nH2CoC8Zk)
	{
	case 2:
	case 11:
		CQ2sIf5mujvT.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ2sIf5mujvT.sq_IntVectClear();
		CQ2sIf5mujvT.sq_IntVectPush(CQkI7nH2CoC8Zk + 1);
		CQ2sIf5mujvT.sq_AddSetStatePacket(STATE_NIGHTFALL, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_Nightfall(CQatsEuGqMwdG)
{
	if(!CQatsEuGqMwdG) return;
	local CQ5bTZciFv = CQatsEuGqMwdG.getSkillSubState();
	switch(CQ5bTZciFv)
	{
	case 0:
		local CQwhK86g9uoL = sq_GetCurrentFrameIndex(CQatsEuGqMwdG); 
		local CQZ4qvJNaBfPAO = sq_GetCurrentAnimation(CQatsEuGqMwdG);
		local CQzZ3oiu1cP = CQatsEuGqMwdG.sq_GetStateTimer();
		if(CQwhK86g9uoL < 6)
		{
			local CQOPoJfvYPzqD = sq_GetUniformVelocity(CQatsEuGqMwdG.getVar("pos").get_vector(0), CQatsEuGqMwdG.getVar("pos").get_vector(1), CQzZ3oiu1cP, CQZ4qvJNaBfPAO.getDelaySum(0, 5));
			if(CQatsEuGqMwdG.isMovablePos(CQOPoJfvYPzqD, CQatsEuGqMwdG.getYPos()))
				sq_setCurrentAxisPos(CQatsEuGqMwdG, 0, CQOPoJfvYPzqD);
		}
		else
		{
			local CQ8yg6V9LC = CQZ4qvJNaBfPAO.getDelaySum(6, 6);
			if(CQ8yg6V9LC > 100) CQ8yg6V9LC = 100;
			local CQOPoJfvYPzqD = sq_GetUniformVelocity(CQatsEuGqMwdG.getVar("pos").get_vector(1), CQatsEuGqMwdG.getVar("pos").get_vector(2), CQzZ3oiu1cP - CQZ4qvJNaBfPAO.getDelaySum(0, 5), CQ8yg6V9LC);
			if(CQatsEuGqMwdG.isMovablePos(CQOPoJfvYPzqD, CQatsEuGqMwdG.getYPos()))
				sq_setCurrentAxisPos(CQatsEuGqMwdG, 0, CQOPoJfvYPzqD);
			local CQVjgyqWtsN2We = sq_GetUniformVelocity(CQatsEuGqMwdG.getVar("pos").get_vector(3), 0, CQzZ3oiu1cP - CQZ4qvJNaBfPAO.getDelaySum(0, 5), CQ8yg6V9LC);
			sq_setCurrentAxisPos(CQatsEuGqMwdG, 2, CQVjgyqWtsN2We);
			if(CQatsEuGqMwdG.isMyControlObject() && CQzZ3oiu1cP - CQZ4qvJNaBfPAO.getDelaySum(0, 5) > CQ8yg6V9LC)
			{
				CQatsEuGqMwdG.sq_IntVectClear();
				CQatsEuGqMwdG.sq_IntVectPush(CQ5bTZciFv + 1);
				CQatsEuGqMwdG.sq_AddSetStatePacket(STATE_NIGHTFALL, STATE_PRIORITY_IGNORE_FORCE, true);
			}
		}
		break;
	case 10:
		local CQZ4qvJNaBfPAO = sq_GetCurrentAnimation(CQatsEuGqMwdG);
		local CQzZ3oiu1cP = CQatsEuGqMwdG.sq_GetStateTimer();
		if(sq_GetCurrentFrameIndex(CQatsEuGqMwdG) > 1)
		{
			local CQOPoJfvYPzqD = sq_GetUniformVelocity(CQatsEuGqMwdG.getVar("pos").get_vector(0), CQatsEuGqMwdG.getVar("pos").get_vector(1), CQzZ3oiu1cP - CQZ4qvJNaBfPAO.getDelaySum(0, 1), CQZ4qvJNaBfPAO.getDelaySum(2, 8));
			if(CQatsEuGqMwdG.isMovablePos(CQOPoJfvYPzqD, CQatsEuGqMwdG.getYPos()))
				sq_setCurrentAxisPos(CQatsEuGqMwdG, 0, CQOPoJfvYPzqD);
			local CQVjgyqWtsN2We = sq_GetUniformVelocity(CQatsEuGqMwdG.getVar("pos").get_vector(2), 0, CQzZ3oiu1cP - CQZ4qvJNaBfPAO.getDelaySum(0, 1), CQZ4qvJNaBfPAO.getDelaySum(2, 8));
			sq_setCurrentAxisPos(CQatsEuGqMwdG, 2, CQVjgyqWtsN2We);
		}
		break;
	}
}

function onKeyFrameFlag_Nightfall(CQMU9S35pjDzwQ, CQnkO1FKdoY)
{
	if (!CQMU9S35pjDzwQ) return false;
	local CQG78ktEeMX2e = sq_GetSkillLevel(CQMU9S35pjDzwQ, SKILL_NIGHTFALL);
	local CQh8OwxjJv = CQMU9S35pjDzwQ.getSkillSubState();
	switch(CQh8OwxjJv)
	{
	case 11:
		if(CQnkO1FKdoY == 401)
		{
			local CQpBzPZ2vu2C = CNSquirrelAppendage.sq_GetAppendage(CQMU9S35pjDzwQ, "character/atswordman/5_blade/nightfall/ap_nightfall.nut").sq_GetOcularSpectrum("ocularSpectrum");
			if(CQpBzPZ2vu2C)
				CQpBzPZ2vu2C.endCreateSpectrum();
		}
		break;
	case 2:
		if(CQnkO1FKdoY == 401)
		{
			local CQpBzPZ2vu2C = CNSquirrelAppendage.sq_GetAppendage(CQMU9S35pjDzwQ, "character/atswordman/5_blade/nightfall/ap_nightfall.nut").sq_GetOcularSpectrum("ocularSpectrum");
			if(CQpBzPZ2vu2C)
				CQpBzPZ2vu2C.endCreateSpectrum();
		}
		break;
	case 10:
		if(CQnkO1FKdoY == 400)
			CQMU9S35pjDzwQ.sq_PlaySound("RG_SW_NIGHTFALL_01");
		break;
	}
	return true;
}

function onProcCon_Nightfall(CQTpQgnnjcdpY)
{
	if(!CQTpQgnnjcdpY) return;
	local CQsQ4qdRyO = CQTpQgnnjcdpY.getSkillSubState();
	onProcConLicense(CQTpQgnnjcdpY);
	
}



function ChangQingATSwordmanFun1Nightfall(CQ6zEsXFXCqY, CQe9jCaymz1glO)
{
	local CQXNEYjYDsu = sq_GetCustomAttackInfo(CQ6zEsXFXCqY, 202);
	sq_SetCurrentAttackBonusRate(CQXNEYjYDsu, CQe9jCaymz1glO.readDword());
	sq_SetCurrentAttackInfo(CQ6zEsXFXCqY, CQXNEYjYDsu);
	
	CQ6zEsXFXCqY.getVar().push_vector(CQe9jCaymz1glO.readDword());
	CQ6zEsXFXCqY.sq_SetMaxHitCounterPerObject(CQe9jCaymz1glO.readDword());
	
	if(CQ6zEsXFXCqY.isMyControlObject())
		CQ6zEsXFXCqY.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
		
	setCurrentAnimationFromCutomIndex(CQ6zEsXFXCqY, 8);
}


function ChangQingATSwordmanFun2Nightfall(CQxGhuMB849C8, CQPEGHAAET, CQ9wn5rrMEkE)
{
	switch(CQPEGHAAET)
	{
	case 10:
		local CQtxMzT8c2He4r = CQxGhuMB849C8.getVar().GetAnimationMap("10", "passiveobject/changqing_751675335_new/atswordman/animation/atnightfall/slashstart_01.ani");
		local CQBdut2XKnb = CQxGhuMB849C8.getVar().get_vector(0) / 100.0;
		CQtxMzT8c2He4r.setImageRateFromOriginal(CQBdut2XKnb, CQBdut2XKnb);
		CQtxMzT8c2He4r.setAutoLayerWorkAnimationAddSizeRate(CQBdut2XKnb);
		sq_SetAttackBoundingBoxSizeRate(CQtxMzT8c2He4r, CQBdut2XKnb, CQBdut2XKnb, CQBdut2XKnb);
		CQxGhuMB849C8.setCurrentAnimation(CQtxMzT8c2He4r);
		break;
	case 11:
		setCurrentAnimationFromCutomIndex(CQxGhuMB849C8, 372);
		changQingATSwordmanMyAnimationS(CQxGhuMB849C8, CQxGhuMB849C8.getVar().get_vector(0) / 100.0);
		CQxGhuMB849C8.sq_SetMoveParticle( "particle/siryun.ptl", 0.0, 0.0);
		sq_SetSpeedToMoveParticle(CQxGhuMB849C8, 0, 1500);
		CQxGhuMB849C8.setTimeEvent(0, 100, 0, false);
		break;
	case 12:
		CQxGhuMB849C8.stopTimeEvent(0);
		local CQtxMzT8c2He4r = CQxGhuMB849C8.getVar().GetAnimationMap("12", "passiveobject/changqing_751675335_new/atswordman/animation/atnightfall/slashstart_01.ani");
		local CQBdut2XKnb = CQxGhuMB849C8.getVar().get_vector(0) / 100.0;
		CQtxMzT8c2He4r.setImageRateFromOriginal(CQBdut2XKnb, CQBdut2XKnb);
		CQtxMzT8c2He4r.setAutoLayerWorkAnimationAddSizeRate(CQBdut2XKnb);
		sq_SetAttackBoundingBoxSizeRate(CQtxMzT8c2He4r, CQBdut2XKnb, CQBdut2XKnb, CQBdut2XKnb);
		CQxGhuMB849C8.setCurrentAnimation(CQtxMzT8c2He4r);
		break;
	}
}


function ChangQingATSwordmanFun7Nightfall(CQfsdT754v5)
{
	if(CQfsdT754v5.getState() == 11 && CQfsdT754v5.isMyControlObject() && sq_GetObjectTime(CQfsdT754v5) > 1000)
		CQfsdT754v5.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
	else if(CQfsdT754v5.getState() == 10 && CQfsdT754v5.isMyControlObject())
		CQfsdT754v5.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
}


function ChangQingATSwordmanFun4Nightfall(CQurAeKJnApN2, CQMYxAoqCB, CQnvXMvjTcAs)
{
	CQurAeKJnApN2.resetHitObjectList();
	sq_CreateDrawOnlyObject(CQurAeKJnApN2, "passiveobject/changqing_751675335_new/atswordman/animation/atnightfall/cracka_00.ani", 2, true);
	return false;	
}


function ChangQingATSwordmanFun3Nightfall(CQGgehVHoOzWBj)
{
	local CQh36QOo9CL = CQGgehVHoOzWBj.getState();
	switch(CQh36QOo9CL)
	{
	case 12:
		if(CQGgehVHoOzWBj.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQGgehVHoOzWBj);
		break;
	default:
		if(CQGgehVHoOzWBj.isMyControlObject())
			CQGgehVHoOzWBj.addSetStatePacket(CQh36QOo9CL + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}
