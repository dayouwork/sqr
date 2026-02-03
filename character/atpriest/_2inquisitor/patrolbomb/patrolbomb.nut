
function checkExecutableSkill_PatrolBomb(CQzIXlRp8)
{
	if (!CQzIXlRp8) return false;
	local CQOWeWVUQb = CQzIXlRp8.sq_IsUseSkill(SKILL_PATROLBOMB);
	
	if (CQOWeWVUQb)
	{
		CQzIXlRp8.sq_IntVectClear();
		CQzIXlRp8.sq_IntVectPush((sq_GetSkillLevel(CQzIXlRp8, SKILL_POURESSENCE) > 0 && CQzIXlRp8.sq_GetInputDirection(0) == CQzIXlRp8.getDirection()) ? 1:0);
		CQzIXlRp8.sq_AddSetStatePacket(STATE_PATROLBOMB, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}


function checkCommandEnable_PatrolBomb(CQ8v6Sr1MSrt)
{
	if (!CQ8v6Sr1MSrt) return false;
	return true;
}

function onEndState_PatrolBomb(CQWgs1lFc, CQV3kj3uscE)
{
	if(!CQWgs1lFc) return;
	if(CQV3kj3uscE != STATE_PATROLBOMB)
		HolyFlameEnergyUse(CQWgs1lFc);
	if(CQWgs1lFc.getSkillSubState() == 1)
		CQWgs1lFc.setShowEquipmentLayer(10, true);
}

function onEndCurrentAni_PatrolBomb(CQYLJwFR)
{
	if(!CQYLJwFR) return;
	if(!CQYLJwFR.isMyControlObject()) return;
	CQYLJwFR.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_PatrolBomb(CQSOkPtBtC, CQftJBzAZzc1, CQubUgLYU)
{
	if(!CQSOkPtBtC) return;
	if(CQftJBzAZzc1 != SKILL_PATROLBOMB) return;
	local CQMh1qp8S5q = CQubUgLYU.readDword();
	
}

function onSetState_PatrolBomb(CQn4isbX, CQGZRC9roE, CQhPDfXlB39z, CQpufna5w)
{
	if(!CQn4isbX) return;
	local CQ3USEjsHok = CQn4isbX.sq_GetVectorData(CQhPDfXlB39z, 0);
	CQn4isbX.setSkillSubState(CQ3USEjsHok);
	local CQTmYLMq = sq_GetSkillLevel(CQn4isbX, SKILL_PATROLBOMB);
	
	switch(CQ3USEjsHok)
	{
	case 0:
		if(CQn4isbX.getZPos() == 0) CQn4isbX.sq_StopMove();
		CQn4isbX.sq_PlaySound("PW_PETROL_BOMB");
		if(CQn4isbX.getZPos() == 0)
			CQn4isbX.setCurrentAnimation(CQn4isbX.sq_GetThrowShootAni(0));
		else
			CQn4isbX.sq_SetCurrentAnimation(ANI_6_ESSENCEOFPHLEGEAIR_BODY);
		if(IsOnHolyFlame(CQn4isbX))
		{
			CQn4isbX.sq_SetCurrentAnimation(ANI_6_THROW2HOLYFLAME);
			if(CQn4isbX.getZPos() == 0)
				CQn4isbX.sq_AddStateLayerAnimation(4,CQn4isbX.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/throw2_weaponflame.ani"), 0, 0);
		}
		if(CQn4isbX.isMyControlObject())
			CQn4isbX.getVar("ThrowPatrolBomb").setBool(0, false);
		CQn4isbX.getVar("ThrowPatrolBomb").setBool(1, CQn4isbX.getZPos() == 0 ? false:true);
		break;
	case 1:
		CQn4isbX.sq_StopMove();
		CQn4isbX.sq_SetCurrentAnimation(ANI_6_MALLEUSMALEFICARUM);
		CQn4isbX.setShowEquipmentLayer(10, false);
		break;
	}
	CQn4isbX.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}


function onProcCon_PatrolBomb(CQsTV8A4IbbP)
{
	if(!CQsTV8A4IbbP) return;
	local CQ67WveJ3 = CQsTV8A4IbbP.sq_GetCurrentFrameIndex(sq_GetCurrentAnimation(CQsTV8A4IbbP));
	if(CQ67WveJ3 == 3 && !CQsTV8A4IbbP.getVar("ThrowPatrolBomb").getBool(0))
	{
		local CQeV7ikpbBe = CQsTV8A4IbbP.sq_GetBonusRateWithPassive(SKILL_PATROLBOMB, STATE_PATROLBOMB, 0,1.0);
		local CQXDIJ1h = CQsTV8A4IbbP.sq_GetIntData(SKILL_PATROLBOMB, 5);		
		CQsTV8A4IbbP.getVar("ThrowPatrolBomb").setBool(0, true);
			
		CQsTV8A4IbbP.sq_StartWrite();
		CQsTV8A4IbbP.sq_WriteDword(SKILL_PATROLBOMB);
		CQsTV8A4IbbP.sq_WriteDword(0);		
		CQsTV8A4IbbP.sq_WriteDword(CQeV7ikpbBe);
		CQsTV8A4IbbP.sq_WriteDword(CQXDIJ1h);
		CQsTV8A4IbbP.sq_SendCreatePassiveObjectPacket(24382, 0, 100, 0, 85);
	}
}

function onKeyFrameFlag_PatrolBomb(CQxol6u1kP, CQPqIxcFD7Rg)
{
	if (!CQxol6u1kP) return false;
	local CQ9lly7b8 = sq_GetSkillLevel(CQxol6u1kP, SKILL_PATROLBOMB);
	switch(CQPqIxcFD7Rg)
	{
	case 403:
		if(CQxol6u1kP.isMyControlObject() && !CQxol6u1kP.getVar("ThrowPatrolBomb").getBool(1))
		{
			local CQt8KFKfqsz = CQxol6u1kP.sq_GetBonusRateWithPassive(SKILL_PATROLBOMB, STATE_PATROLBOMB, 0,1.0);
			local CQBBq3oB = CQxol6u1kP.sq_GetIntData(SKILL_PATROLBOMB, 4)*0.01;
			if(IsOnHolyFlame(CQxol6u1kP))
				CQt8KFKfqsz += (CQt8KFKfqsz*CQBBq3oB).tointeger();
			
			CQxol6u1kP.sq_StartWrite();
			CQxol6u1kP.sq_WriteDword(SKILL_PATROLBOMB);
			CQxol6u1kP.sq_WriteDword(1);		
			CQxol6u1kP.sq_WriteDword(CQt8KFKfqsz);
			CQxol6u1kP.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
		}
		return true;
	}
	return true;
}




function po_setCustomData_PatrolBomb(CQvF3lvtxq, CQDpprVcaEMw)
{
	local CQRwgSI8R = CQDpprVcaEMw.readDword();
	if(CQRwgSI8R == 0)
	{
		CQvF3lvtxq.getVar().push_vector(CQDpprVcaEMw.readDword());	
		CQvF3lvtxq.getVar().push_vector(CQDpprVcaEMw.readDword());	
		sq_SetCurrentAttackInfoFromCustomIndex(CQvF3lvtxq, 34);
		if(CQvF3lvtxq.isMyControlObject())
			CQvF3lvtxq.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQRwgSI8R == 1)
	{
		local CQixF1qPWU7 = CQDpprVcaEMw.readDword();
		CQvF3lvtxq.getVar().push_vector(CQixF1qPWU7);	
		setCurrentAnimationFromCutomIndex(CQvF3lvtxq, 64);
		local CQ1dgjge = sq_GetCustomAttackInfo(CQvF3lvtxq, 48);
		sq_SetCurrentAttackBonusRate(CQ1dgjge, CQixF1qPWU7);
		sq_SetCurrentAttackInfo(CQvF3lvtxq, CQ1dgjge);
	}

}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PATROLBOMB, po_setCustomData_PatrolBomb);


function po_setState_PatrolBomb(CQUMFwB7nM, CQHHbPOZAvFD, CQjaBBzaT)
{
    switch(CQHHbPOZAvFD)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQUMFwB7nM, 45);
        CQUMFwB7nM.sq_SetMoveParticle( "particle/throw.ptl", 0.0, 0.0);
        break;
    case 11:
		CQUMFwB7nM.sq_RemoveMoveParticle();
		local CQEstg4ToBX = sq_GetCustomAttackInfo(CQUMFwB7nM, 33);
		sq_SetCurrentAttackBonusRate(CQEstg4ToBX, CQUMFwB7nM.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQUMFwB7nM, CQEstg4ToBX);
		
        local CQ4r9mG4 = CQUMFwB7nM.getCustomAnimation(43);
        local CQlYPsyHQO3g = CQUMFwB7nM.getVar().get_vector(1) / 100.0;
        CQ4r9mG4.setImageRateFromOriginal(CQlYPsyHQO3g, CQlYPsyHQO3g);
        CQ4r9mG4.setAutoLayerWorkAnimationAddSizeRate(CQlYPsyHQO3g);
        sq_SetAttackBoundingBoxSizeRate(CQ4r9mG4, CQlYPsyHQO3g, CQlYPsyHQO3g, CQlYPsyHQO3g);
        CQUMFwB7nM.setCurrentAnimation(CQ4r9mG4);
        break;
    case 12:	
		CQUMFwB7nM.sq_RemoveMoveParticle();
		sq_setCurrentAxisPos(CQUMFwB7nM, 2, 0);
		local CQEstg4ToBX = sq_GetCustomAttackInfo(CQUMFwB7nM, 33);
		sq_SetCurrentAttackBonusRate(CQEstg4ToBX, CQUMFwB7nM.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQUMFwB7nM, CQEstg4ToBX);
		
        local CQ4r9mG4 = CQUMFwB7nM.getCustomAnimation(44);
        local CQlYPsyHQO3g = CQUMFwB7nM.getVar().get_vector(1) / 100.0;
        CQ4r9mG4.setImageRateFromOriginal(CQlYPsyHQO3g, CQlYPsyHQO3g);
        CQ4r9mG4.setAutoLayerWorkAnimationAddSizeRate(CQlYPsyHQO3g);
        sq_SetAttackBoundingBoxSizeRate(CQ4r9mG4, CQlYPsyHQO3g, CQlYPsyHQO3g, CQlYPsyHQO3g);
        CQUMFwB7nM.setCurrentAnimation(CQ4r9mG4);
        break;
    case 13:	
		CQUMFwB7nM.sq_RemoveMoveParticle();
		sq_setCurrentAxisPos(CQUMFwB7nM, 2, 0);
		local CQEstg4ToBX = sq_GetCustomAttackInfo(CQUMFwB7nM, 41);
		sq_SetCurrentAttackBonusRate(CQEstg4ToBX, CQUMFwB7nM.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQUMFwB7nM, CQEstg4ToBX);
		CQUMFwB7nM.sq_PlaySound("ESSENCE_PHLEGE_EXP");
		
        local CQ4r9mG4 = CQUMFwB7nM.getCustomAnimation(48);
        local CQlYPsyHQO3g = CQUMFwB7nM.getVar().get_vector(1) / 100.0;
        CQ4r9mG4.setImageRateFromOriginal(CQlYPsyHQO3g, CQlYPsyHQO3g);
        CQ4r9mG4.setAutoLayerWorkAnimationAddSizeRate(CQlYPsyHQO3g);
        sq_SetAttackBoundingBoxSizeRate(CQ4r9mG4, CQlYPsyHQO3g, CQlYPsyHQO3g, CQlYPsyHQO3g);
        CQUMFwB7nM.setCurrentAnimation(CQ4r9mG4);
		if(CQUMFwB7nM.isMyControlObject())
			sq_SetMyShake(CQUMFwB7nM, 5, 200);
		local CQdhEvsSj2B = "passiveobject/changqing_751675335_new/atpriest/animation/atessenceofphlege/bottom/largeboom2bottom_06.ani";
		sq_CreateDrawOnlyObject(CQUMFwB7nM, CQdhEvsSj2B, 2, true);
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PATROLBOMB, po_setState_PatrolBomb);


function po_onEndCurrentAni_PatrolBomb(CQt4jimt)
{
    if(CQt4jimt.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQt4jimt);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PATROLBOMB, po_onEndCurrentAni_PatrolBomb);


function po_procAppend_PatrolBomb(CQBZHJ1d7)
{
    local CQvPj5SCqME = CQBZHJ1d7.getState();
    switch(CQvPj5SCqME)
    {
    case 10:
        if(CQBZHJ1d7.getZPos() == 0 && CQBZHJ1d7.isMyControlObject())
			CQBZHJ1d7.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PATROLBOMB, po_procAppend_PatrolBomb);


function po_onAttack_PatrolBomb(CQDyGxrO, CQRnnyTxzS, CQijMF26EBcW, CQ15u3DLf)
{
	if(!CQRnnyTxzS || CQ15u3DLf) return 0;
    local CQUXflYwrOq = CQDyGxrO.getState();
	local CQHCAr7k = CQDyGxrO.getTopCharacter();
	if(CQHCAr7k && CQUXflYwrOq != 10)
		Attack_HolyFlameAdd(CQHCAr7k, CQRnnyTxzS, null, CQ15u3DLf, CQDyGxrO.getVar().get_vector(0));		
	
	CQRnnyTxzS = sq_GetCNRDObjectToCollisionObject(CQRnnyTxzS);
	if(CQRnnyTxzS && CQRnnyTxzS.isObjectType(33) && CQRnnyTxzS.getCollisionObjectIndex() == 26414)	
	{
		CQRnnyTxzS.sendDestroyPacket(true);
		if(CQUXflYwrOq == 10)
		{
			sq_setCurrentAxisPos(CQRnnyTxzS, 2, 2);
			if(CQDyGxrO.isMyControlObject())
				sq_SendDestroyPacketPassiveObject(CQDyGxrO);
			
			
				
			return 0;
		}
	}
	
    switch(CQUXflYwrOq)
    {
    case 10:
		if(CQDyGxrO.isMyControlObject())
			CQDyGxrO.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 13:	
		
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PATROLBOMB, po_onAttack_PatrolBomb);























