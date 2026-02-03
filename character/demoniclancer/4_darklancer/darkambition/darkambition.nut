
function checkExecutableSkill_DarkAmbition(CQ9QzCx)
{
	if (!CQ9QzCx) return false;
	local CQvzZfZjtB5 = CQ9QzCx.sq_IsUseSkill(SKILL_DARKAMBITION);
	
	if (CQvzZfZjtB5)
	{
		CQ9QzCx.sq_IntVectClear();
		CQ9QzCx.sq_IntVectPush(CQ9QzCx.getState() == 6 ? 2:0);
		CQ9QzCx.sq_AddSetStatePacket(STATE_DARKAMBITION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DarkAmbition(CQbm4KS)
{
	if (!CQbm4KS) return false;
	return true;
}

function onSetState_DarkAmbition(CQiYFqrG792, CQLlca32t, CQdRgymRnF, CQOySkIMLe)
{
	if(!CQiYFqrG792) return;
	local CQ8Ucwq = CQiYFqrG792.sq_GetVectorData(CQdRgymRnF, 0);
	CQiYFqrG792.setSkillSubState(CQ8Ucwq);
	local CQrmCPgvP = sq_GetSkillLevel(CQiYFqrG792, SKILL_DARKAMBITION);

	CQiYFqrG792.sq_StopMove();
	switch(CQ8Ucwq)
	{
	case 0:
		CQiYFqrG792.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DARKAMBITION][0]);
		break;
	case 1:
		CQiYFqrG792.sq_ZStop();
		CQiYFqrG792.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DARKAMBITION][1]);
		CQiYFqrG792.getVar("pos").clear_vector();
		CQiYFqrG792.getVar("pos").push_vector(CQiYFqrG792.getXPos());
		CQiYFqrG792.getVar("pos").push_vector(sq_GetDistancePos(CQiYFqrG792.getXPos(), CQiYFqrG792.getDirection(), CQiYFqrG792.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQiYFqrG792.getDirection()) ? -280:-200));
		break;
	case 2:
		CQiYFqrG792.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DARKAMBITION][2]);
		break;
	}
	CQiYFqrG792.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DarkAmbition(CQCTrNBN5E)
{
	if(!CQCTrNBN5E) return;
	if(!CQCTrNBN5E.isMyControlObject()) return;
	if(CQCTrNBN5E.getSkillSubState() != 2)
		CQCTrNBN5E.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
	else
	{
		CQCTrNBN5E.sq_IntVectClear();
		CQCTrNBN5E.sq_IntVectPush(1);
		CQCTrNBN5E.sq_IntVectPush(0);
		CQCTrNBN5E.sq_IntVectPush(0);
		CQCTrNBN5E.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
	}
}

function onProc_DarkAmbition(CQc77gW)
{
	if(!CQc77gW) return;
	local CQAVIqzWV = CQc77gW.getSkillSubState();
	switch(CQAVIqzWV)
	{
	case 1:
		local CQdDTs49liN = sq_GetCurrentFrameIndex(CQc77gW);
		local CQyoKCGC = CQc77gW.getVar("pos").get_vector(0);
		local CQNqTfyIdR = CQc77gW.getVar("pos").get_vector(1);
		local CQblKnx = sq_GetCurrentAnimation(CQc77gW);
		local CQF8mEZ62 = CQblKnx.getDelaySum(false);
		local CQgB2ZEKvdD = CQc77gW.sq_GetStateTimer();
		
		local CQoFo8nQ = sq_GetUniformVelocity(CQyoKCGC, CQNqTfyIdR, CQgB2ZEKvdD, CQF8mEZ62);
		if(CQc77gW.isMovablePos(CQoFo8nQ, CQc77gW.getYPos()))
			sq_setCurrentAxisPos(CQc77gW, 0, CQoFo8nQ);
		local CQ2pgvdkhX = (50*sq_SinTable(sq_GetUniformVelocity(0, 90, CQgB2ZEKvdD, CQblKnx.getDelaySum(0, 2)))).tointeger();
		if(CQdDTs49liN > 2)
			CQ2pgvdkhX = (50*sq_SinTable(sq_GetUniformVelocity(90, 180, CQgB2ZEKvdD - CQblKnx.getDelaySum(0, 2), CQblKnx.getDelaySum(3, 5)))).tointeger();
		sq_setCurrentAxisPos(CQc77gW, 2, CQ2pgvdkhX);
		break;
	}
}

function onKeyFrameFlag_DarkAmbition(CQmQFoC, CQaxvJsp6e2)
{
	if (!CQmQFoC) return false;
	local CQ5dD6kU = sq_GetSkillLevel(CQmQFoC, SKILL_DARKAMBITION);
	local CQwMvx11Dk = CQmQFoC.getSkillSubState();
	local CQZHByS = CQmQFoC.sq_GetIntData(SKILL_DARKAMBITION, 0);		
	if(sq_GetSkillLevel(CQmQFoC, SKILL_DARKNESSONTHEABYSS) > 0)
		CQZHByS += (CQZHByS*sq_GetLevelData(CQmQFoC, SKILL_DARKNESSONTHEABYSS, 1, sq_GetSkillLevel(CQmQFoC, SKILL_DARKNESSONTHEABYSS))*0.001).tointeger();
	switch(CQaxvJsp6e2)
	{
	case 405:
		CQmQFoC.sq_PlaySound("DARK_AMBITION_THROW");
		if(CQmQFoC.isMyControlObject())
		{
			CQmQFoC.sq_StartWrite();
			CQmQFoC.sq_WriteDword(SKILL_DARKAMBITION);
			CQmQFoC.sq_WriteDword(0);
			CQmQFoC.sq_WriteDword(CQmQFoC.sq_GetBonusRateWithPassive(SKILL_DARKAMBITION, STATE_DARKAMBITION, 0,1.0));
			CQmQFoC.sq_WriteDword(CQZHByS);
			CQmQFoC.sq_WriteFloat(-14.0);		
			CQmQFoC.sq_SendCreatePassiveObjectPacket(24384, 0, 65, 0, 74);
		}
		break;
	case 403:
		if(CQmQFoC.isMyControlObject())
		{
			CQmQFoC.sq_StartWrite();
			CQmQFoC.sq_WriteDword(SKILL_DARKAMBITION);
			CQmQFoC.sq_WriteDword(0);
			CQmQFoC.sq_WriteDword(CQmQFoC.sq_GetBonusRateWithPassive(SKILL_DARKAMBITION, STATE_DARKAMBITION, 0,1.0));
			CQmQFoC.sq_WriteDword(CQZHByS);
			CQmQFoC.sq_WriteFloat(CQwMvx11Dk == 2 ? -45.0:-25.0);		
			CQmQFoC.sq_SendCreatePassiveObjectPacket(24384, 0, 52, 0, 92);
		}
		break;
	case 402:
		CQmQFoC.sq_PlaySound("R_DL_DARK_AMBITION");
		break;
	}
	return true;
}


function po_setState_DarkAmbition(CQzatGruE, CQOs83TRMhH, CQ8rOl2B)
{
	switch(CQOs83TRMhH)
	{
	case 10:
		 setCurrentAnimationFromCutomIndex(CQzatGruE, 147);
		CQzatGruE.sq_SetMoveParticle("particle/stright.ptl", 0.0, CQzatGruE.getVar().getFloat(0));
		sq_SetSpeedToMoveParticle(CQzatGruE, 0, 1500);
		break;
	case 11:
		CQzatGruE.sq_RemoveMoveParticle();
		sq_SetCurrentAttackInfoFromCustomIndex(CQzatGruE, 100);
		local CQWYzWiAKM = CQzatGruE.getCustomAnimation(146);
		local CQVRZSY = CQzatGruE.getVar().get_vector(0) / 100.0;
		CQWYzWiAKM.setImageRateFromOriginal(CQVRZSY, CQVRZSY);
		CQWYzWiAKM.setAutoLayerWorkAnimationAddSizeRate(CQVRZSY);
		sq_SetAttackBoundingBoxSizeRate(CQWYzWiAKM, CQVRZSY, CQVRZSY, CQVRZSY);
		CQzatGruE.setCurrentAnimation(CQWYzWiAKM);
		
		if(!CQzatGruE.isMyControlObject()) break;
		local CQY2z188P = CQzatGruE.getTopCharacter();
		CQY2z188P = sq_GetCNRDObjectToCharacter(CQY2z188P);
		if(!CQY2z188P) 
		{
			if(CQzatGruE.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQzatGruE);
			return;
		}
		if(sq_GetSkillLevel(CQY2z188P, SKILL_DARKNESSONTHEABYSS) > 0) 
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_DARKNESSONTHEABYSS);
			sq_BinaryWriteDword(sq_GetLevelData(CQY2z188P, SKILL_DARKNESSONTHEABYSS, 7, sq_GetSkillLevel(CQY2z188P, SKILL_DARKNESSONTHEABYSS)));
			sq_SendCreatePassiveObjectPacketPos(CQY2z188P, 24384, 0, CQzatGruE.getXPos(), CQzatGruE.getYPos(), 0);
		}
		break;
    case 12:
		CQzatGruE.sq_RemoveMoveParticle();
		sq_SetCurrentAttackInfoFromCustomIndex(CQzatGruE, 100);
		local CQWYzWiAKM = CQzatGruE.getCustomAnimation(145);
		local CQVRZSY = CQzatGruE.getVar().get_vector(0) / 100.0;
		CQWYzWiAKM.setImageRateFromOriginal(CQVRZSY, CQVRZSY);
		CQWYzWiAKM.setAutoLayerWorkAnimationAddSizeRate(CQVRZSY);
		sq_SetAttackBoundingBoxSizeRate(CQWYzWiAKM, CQVRZSY, CQVRZSY, CQVRZSY);
		CQzatGruE.setCurrentAnimation(CQWYzWiAKM);
		break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKAMBITION, po_setState_DarkAmbition);


function po_onEndCurrentAni_DarkAmbition(CQuW4PblCW)
{
    local CQMvEBB = CQuW4PblCW.getState();
    switch(CQMvEBB)
    {
    case 11:
    case 12:
		if(CQuW4PblCW.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQuW4PblCW);
        break;
    default:
        if(CQuW4PblCW.isMyControlObject())
            CQuW4PblCW.addSetStatePacket(CQMvEBB + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKAMBITION, po_onEndCurrentAni_DarkAmbition);


function po_onAttack_DarkAmbition(CQnhhgOsF, CQG4GqQQ9em, CQhZhshj, CQpPGCNJ1k)
{
	local CQ3ynfP = CQnhhgOsF.getState();
	onAttack_AddEncroach_1(CQnhhgOsF, CQG4GqQQ9em, CQhZhshj, CQpPGCNJ1k, 100);	
    switch(CQ3ynfP)
    {
    case 10:
		if(CQnhhgOsF.isMyControlObject() && CQnhhgOsF.getZPos() > 0)
			CQnhhgOsF.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKAMBITION, po_onAttack_DarkAmbition);
