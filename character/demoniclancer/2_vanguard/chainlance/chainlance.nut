
function checkExecutableSkill_ChainLance(CQKQWpKY)
{
	if (!CQKQWpKY) return false;
	local CQ6gkgo = CQKQWpKY.sq_IsUseSkill(SKILL_CHAINLANCE);
	
	if (CQ6gkgo)
	{
		CQKQWpKY.sq_IntVectClear();
		CQKQWpKY.sq_IntVectPush(0);
		CQKQWpKY.sq_AddSetStatePacket(STATE_CHAINLANCE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ChainLance(CQv9pU85jfu)
{
	if (!CQv9pU85jfu) return false;
	return true;
}

function onSetState_ChainLance(CQphacr5XNY, CQRih1FKtav, CQimGktE, CQ1TnezUjk)
{
	if(!CQphacr5XNY) return;
	local CQU7NP4 = CQphacr5XNY.sq_GetVectorData(CQimGktE, 0);
	CQphacr5XNY.setSkillSubState(CQU7NP4);
	local CQHVyNGG7 = sq_GetSkillLevel(CQphacr5XNY, SKILL_CHAINLANCE);
	CQphacr5XNY.getVar("MirageSub").setBool(0, true);

	CQphacr5XNY.sq_StopMove();
	switch(CQU7NP4)
	{
	case 0:
		CQphacr5XNY.sq_PlaySound("DL_CHAINLANCE_01");
		
		CQphacr5XNY.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_CHAINLANCE][0]);
		CQphacr5XNY.sq_SetCurrentAttackInfo(ATK_9_CHAINLANCEFIRST);
		CQphacr5XNY.sq_SetCurrentAttackBonusRate(CQphacr5XNY.sq_GetBonusRateWithPassive(SKILL_CHAINLANCE, STATE_CHAINLANCE, 1,1.0));
		sq_AddDrawOnlyAniFromParent(CQphacr5XNY, "character/demoniclancer/effect/animation/chainlance/chainlance_03.ani", -100,0 ,0);
		
		local CQjDdhbUqnf =  CQphacr5XNY.sq_GetIntData(SKILL_CHAINLANCE, 1) + (CQphacr5XNY.sq_GetInputDirection(0) == CQphacr5XNY.getDirection() ? 100:0);
		CQphacr5XNY.getVar("ChainLancePos").clear_vector();
		CQphacr5XNY.getVar("ChainLancePos").push_vector(CQphacr5XNY.getXPos());
		CQphacr5XNY.getVar("ChainLancePos").push_vector(sq_GetDistancePos(CQphacr5XNY.getXPos(), CQphacr5XNY.getDirection(), CQjDdhbUqnf));
		
		CQphacr5XNY.getVar("DemonicLancerDamagers").clear_obj_vector();
		CQphacr5XNY.getVar("MirageInfo").clear_vector();
		CQphacr5XNY.getVar("MirageInfo").push_vector(CQphacr5XNY.sq_GetBonusRateWithPassive(SKILL_CHAINLANCE, STATE_CHAINLANCE, 1,1.0));	
		CQphacr5XNY.getVar("MirageInfo").push_vector(CQphacr5XNY.sq_GetBonusRateWithPassive(SKILL_CHAINLANCE, STATE_CHAINLANCE, 3,1.0));	
		CQphacr5XNY.getVar("MirageInfo").push_vector(CQphacr5XNY.sq_GetPowerWithPassive(SKILL_CHAINLANCE, STATE_CHAINLANCE, 4,-1, 1.0));	
		CQphacr5XNY.getVar("MirageInfo").push_vector(CQphacr5XNY.getVar("ChainLancePos").get_vector(0));			
		CQphacr5XNY.getVar("MirageInfo").push_vector(CQphacr5XNY.getVar("ChainLancePos").get_vector(1));			
		break;
	case 1:
		CQphacr5XNY.sq_PlaySound("DL_CHAINLANCE_02");
		CQphacr5XNY.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_CHAINLANCE][1]);
		CQphacr5XNY.sq_SetCurrentAttackInfo(ATK_9_CHAINLANCEFINISH);
		CQphacr5XNY.sq_SetCurrentAttackBonusRate(CQphacr5XNY.sq_GetBonusRateWithPassive(SKILL_CHAINLANCE, STATE_CHAINLANCE, 3,1.0));
		break;
	}
	DemonicLancerSetStaticSpeed(CQphacr5XNY);
}

function onEndCurrentAni_ChainLance(CQEoAqdR)
{
	if(!CQEoAqdR) return;
	if(!CQEoAqdR.isMyControlObject()) return;
	local CQLqdIXNxN = CQEoAqdR.getSkillSubState();
	switch(CQLqdIXNxN)
	{
	case 1:
		CQEoAqdR.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQEoAqdR.sq_IntVectClear();
		CQEoAqdR.sq_IntVectPush(CQLqdIXNxN + 1);
		CQEoAqdR.sq_AddSetStatePacket(STATE_CHAINLANCE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_ChainLance(CQlzPCauJ)
{
	if(!CQlzPCauJ) return;
	local CQI9xfUYRAU = CQlzPCauJ.getSkillSubState();
	switch(CQI9xfUYRAU)
	{
	case 0:
		local CQ7NXUf9 = CQlzPCauJ.getVar("ChainLancePos").get_vector(0);
		local CQrGeEAA3x = CQlzPCauJ.getVar("ChainLancePos").get_vector(1);
		local CQCH5Ze = sq_GetCurrentAnimation(CQlzPCauJ);
		local CQcaa9kzP = CQCH5Ze.getDelaySum(0, 4);
		local CQAekv1Xklh = CQlzPCauJ.sq_GetStateTimer();
		local CQdcaoSs = sq_GetUniformVelocity(CQ7NXUf9, CQrGeEAA3x, CQAekv1Xklh, CQcaa9kzP);
		if(CQlzPCauJ.isMovablePos(CQdcaoSs, CQlzPCauJ.getYPos()))
			sq_setCurrentAxisPos(CQlzPCauJ, 0, CQdcaoSs);
		CQlzPCauJ.getVar("MirageInfo").set_vector(3, CQlzPCauJ.getXPos());
		break;
	}
}

function onAttack_ChainLance(CQyfkKWQV4, CQN1H67, CQbJUcKKG, CQFs1yopc12)
{
	if(!CQyfkKWQV4 || CQFs1yopc12)	return false;
	if(!CQN1H67.isObjectType(17)) 	return false;
	local CQgriGvj = CQyfkKWQV4.getSkillSubState();
	CQyfkKWQV4.getVar("DemonicLancerDamagers").push_obj_vector(CQN1H67);
	
	local CQoYR4822i = sq_GetCurrentFrameIndex(CQyfkKWQV4);
	switch(CQgriGvj)
	{
	case 0:
		if(sq_IsHoldable(CQyfkKWQV4,CQN1H67) && sq_IsGrabable(CQyfkKWQV4,CQN1H67) && !sq_IsFixture(CQN1H67))
		{
			local CQ2gulL = CNSquirrelAppendage.sq_AppendAppendage(CQN1H67, CQyfkKWQV4, SKILL_CHAINLANCE, false, "character/demoniclancer/2_vanguard/chainlance/ap_chainlance.nut", true);
			if(!CQ2gulL) break;
			CQ2gulL.getVar("info").setBool(0, false);
			sq_HoldAndDelayDie(CQN1H67, CQyfkKWQV4, true, true, true, 240, 240, ENUM_DIRECTION_NEUTRAL, CQ2gulL);
			CQN1H67.setCurrentDirection(sq_GetOppositeDirection(CQyfkKWQV4.getDirection()));
			sq_MoveToAppendageForce(CQN1H67, CQyfkKWQV4, CQyfkKWQV4, 200, 0, 20, 40, true, CQ2gulL);
		}
		break;
	case 1:
		if(!sq_IsHoldable(CQyfkKWQV4,CQN1H67) || !sq_IsGrabable(CQyfkKWQV4,CQN1H67) || sq_IsFixture(CQN1H67) || CQN1H67.getZPos() < 1) break;
		local CQ2gulL = CNSquirrelAppendage.sq_AppendAppendage(CQN1H67, CQyfkKWQV4, SKILL_CHAINLANCE, false, "character/demoniclancer/2_vanguard/chainlance/ap_chainlance.nut", true);
		if(!CQ2gulL) break;
		CQ2gulL.getVar("info").setBool(0, true);
		CQ2gulL.getVar("infos").clear_vector();
		CQ2gulL.getVar("infos").push_vector(CQyfkKWQV4.sq_GetPowerWithPassive(SKILL_CHAINLANCE, STATE_CHAINLANCE, 4,-1, 1.0));
		break;
	}

	return true;
}

function onKeyFrameFlag_ChainLance(CQHLSDgRhA, CQjOY1B)
{
	if (!CQHLSDgRhA) return false;
	local CQEtVkPy6 = sq_GetSkillLevel(CQHLSDgRhA, SKILL_CHAINLANCE);
	switch(CQjOY1B)
	{
	case 400:
		if(CQHLSDgRhA.isMyControlObject()) sq_SetMyShake(CQHLSDgRhA, 3, 80);
		break;
	case 0:
		if(sq_GetCurrentFrameIndex(CQHLSDgRhA) != 1) break;
		if(CQHLSDgRhA.isMyControlObject()) sq_SetMyShake(CQHLSDgRhA, 5, 80);
		break;
	}
	return true;
}

function onProcCon_ChainLance(CQLbrwwYoIr)
{
	if(!CQLbrwwYoIr) return;
	ForceUse_DemonicLancerMirage(CQLbrwwYoIr);	
}



function po_setCustomData_ChainLance(CQlh7PjBB6, CQI4ING)
{
	local CQ757gyrH = CQI4ING.readDword();			
	local CQrXsqx8f3S = CQI4ING.readDword();		
	local CQCATI5Z = CQI4ING.readDword();			
	
    CQlh7PjBB6.getVar().push_vector(CQI4ING.readDword());	
    CQlh7PjBB6.getVar().push_vector(CQI4ING.readDword());	
    CQlh7PjBB6.getVar().push_vector(CQI4ING.readDword());	
    CQlh7PjBB6.getVar().push_vector(CQI4ING.readDword());	
    CQlh7PjBB6.getVar().push_vector(CQI4ING.readDword());	

	local CQcuKCHs3p = CQI4ING.readFloat();			
	CQlh7PjBB6.getVar().setFloat(0, CQcuKCHs3p);				
	if(CQlh7PjBB6.isMyControlObject())
	{
		local CQAUqfu = sq_GetGlobalIntVector();
		sq_IntVectorClear(CQAUqfu);
		sq_IntVectorPush(CQAUqfu, CQCATI5Z);
		CQlh7PjBB6.addSetStatePacket(10 + CQrXsqx8f3S, CQAUqfu, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_CHAINLANCE, po_setCustomData_ChainLance);


function po_setState_ChainLance(CQdk3Uf4O, CQy7oECajiy, CQNVgZsq)
{
	local CQbDo8mh7Y = CQdk3Uf4O.getTopCharacter();
	if(!CQbDo8mh7Y) 
	{
		if(CQdk3Uf4O.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQdk3Uf4O);
		return;
	}
	
    switch(CQy7oECajiy)
    {
    case 10:
		DemonicLancerPassiveObjectSetAlpha(CQdk3Uf4O, CQNVgZsq, CQbDo8mh7Y, ANI_9_CHAINLANCE_DASH + 75);
		
		local CQFogvR = sq_GetCustomAttackInfo(CQdk3Uf4O, 32);
		sq_SetCurrentAttackBonusRate(CQFogvR, CQdk3Uf4O.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQdk3Uf4O, CQFogvR);
        break;
    case 11:
		DemonicLancerPassiveObjectSetAlpha(CQdk3Uf4O, CQNVgZsq, CQbDo8mh7Y, ANI_9_CHAINLANCE_FINISH + 75);
		
		local CQFogvR = sq_GetCustomAttackInfo(CQdk3Uf4O, 31);
		sq_SetCurrentAttackBonusRate(CQFogvR, CQdk3Uf4O.getVar().get_vector(1));
		sq_SetCurrentAttackInfo(CQdk3Uf4O, CQFogvR);
        break;
    }
	for(local CQolvJrnxxv = 0; CQolvJrnxxv < CQbDo8mh7Y.getVar("DemonicLancerDamagers").get_obj_vector_size(); CQolvJrnxxv++)
	{
		local CQ28B6TM = CQbDo8mh7Y.getVar("DemonicLancerDamagers").get_obj_vector(CQolvJrnxxv);
		CQ28B6TM = sq_GetCNRDObjectToCollisionObject(CQ28B6TM);
		if(!CQ28B6TM) continue;
		sq_AddHitObject(CQdk3Uf4O, CQ28B6TM);
		CQbDo8mh7Y.getVar("DemonicLancerDamagers").remove_obj_vector(CQ28B6TM);
	}
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_CHAINLANCE, po_setState_ChainLance);


function po_onKeyFrameFlag_ChainLance(CQmBtc2D16, CQJF9yD)
{
	local CQkpPGtdL = CQmBtc2D16.getState();
	switch(CQJF9yD)
	{
	case 400:
		if(CQmBtc2D16.isMyControlObject()) sq_SetMyShake(CQmBtc2D16, 3, 80);
		break;
	case 0:
		if(CQkpPGtdL != 11) break;
		sq_AddDrawOnlyAniFromParent(CQmBtc2D16, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 40);
		if(CQmBtc2D16.isMyControlObject()) sq_SetMyShake(CQmBtc2D16, 5, 80);
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_CHAINLANCE,po_onKeyFrameFlag_ChainLance);


function po_onEndCurrentAni_ChainLance(CQaQ83zVb3f)
{
    local CQZzOQ4PPm = CQaQ83zVb3f.getState();
    switch(CQZzOQ4PPm)
    {
    case 11:
        if(CQaQ83zVb3f.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQaQ83zVb3f);
        break;
    default:
        if(CQaQ83zVb3f.isMyControlObject())
            CQaQ83zVb3f.addSetStatePacket(CQZzOQ4PPm + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_CHAINLANCE, po_onEndCurrentAni_ChainLance);


function po_procAppend_ChainLance(CQzxzOp)
{
    local CQOdZVb7i = CQzxzOp.getState();
    switch(CQOdZVb7i)
    {
    case 10:
		local CQ81QR9ZVbU = CQzxzOp.getVar().get_vector(3);
		local CQWJ4mZe = CQzxzOp.getVar().get_vector(4);
		local CQVsEaETGN = CQzxzOp.getCurrentAnimation();
		local CQYrjXn = CQVsEaETGN.getDelaySum(0, 4);
		local CQSYEdNae = sq_GetCurrentTime(CQVsEaETGN);
		local CQfRhbAm28h = sq_GetUniformVelocity(CQ81QR9ZVbU, CQWJ4mZe, CQSYEdNae, CQYrjXn);
		sq_setCurrentAxisPos(CQzxzOp, 0, CQfRhbAm28h);
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_CHAINLANCE, po_procAppend_ChainLance);


function po_onAttack_ChainLance(CQu2Gpe3, CQMKnKkHZI, CQnIM71, CQGWuYSgy)
{
	local CQhvducM6a2 = CQu2Gpe3.getState();
    switch(CQhvducM6a2)
    {
	case 10:
		if(sq_IsHoldable(CQu2Gpe3,CQMKnKkHZI) && sq_IsGrabable(CQu2Gpe3,CQMKnKkHZI) && !sq_IsFixture(CQMKnKkHZI))
		{
			local CQpgAH6S = CNSquirrelAppendage.sq_AppendAppendage(CQMKnKkHZI, CQu2Gpe3, SKILL_CHAINLANCE, false, "character/demoniclancer/2_vanguard/chainlance/ap_chainlance.nut", true);
			if(!CQpgAH6S) break;
			CQpgAH6S.getVar("info").setBool(0, false);
			sq_HoldAndDelayDie(CQMKnKkHZI, CQu2Gpe3, true, true, true, 240, 240, ENUM_DIRECTION_NEUTRAL, CQpgAH6S);
			CQMKnKkHZI.setCurrentDirection(sq_GetOppositeDirection(CQu2Gpe3.getDirection()));
			sq_MoveToAppendageForce(CQMKnKkHZI, CQu2Gpe3, CQu2Gpe3, 200, 0, 20, 40, true, CQpgAH6S);
		}
		break;
	case 11:
		if(!sq_IsHoldable(CQu2Gpe3,CQMKnKkHZI) || !sq_IsGrabable(CQu2Gpe3,CQMKnKkHZI) || sq_IsFixture(CQMKnKkHZI) || CQMKnKkHZI.getZPos() < 1) break;
		local CQpgAH6S = CNSquirrelAppendage.sq_AppendAppendage(CQMKnKkHZI, CQu2Gpe3, SKILL_CHAINLANCE, false, "character/demoniclancer/2_vanguard/chainlance/ap_chainlance.nut", true);
		if(!CQpgAH6S) break;
		CQpgAH6S.getVar("info").setBool(0, true);
		CQpgAH6S.getVar("infos").clear_vector();
		CQpgAH6S.getVar("infos").push_vector(CQu2Gpe3.getVar().get_vector(2));
		break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(STATE_CHAINLANCE, po_onAttack_ChainLance);
