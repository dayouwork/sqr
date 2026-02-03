
function checkExecutableSkill_SpearOfVictory(CQjF9GM8cXoi)
{
	if (!CQjF9GM8cXoi) return false;
	if(CQjF9GM8cXoi.getVar("SpearOfVictoryObject").get_obj_vector_size() > 0)
	{
		local CQEEO3AZK = CQjF9GM8cXoi.getVar("SpearOfVictoryObject").get_obj_vector(0);
		CQEEO3AZK = sq_GetCNRDObjectToCollisionObject(CQEEO3AZK);
		if(CQEEO3AZK)
		{
			CQEEO3AZK.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
			return false;
		}
	}
	
	local CQ3wzlxegsP = CQjF9GM8cXoi.sq_IsUseSkill(SKILL_SPEAROFVICTORY);
	if (CQ3wzlxegsP)
	{
		CQjF9GM8cXoi.sq_IsEnterSkillLastKeyUnits(SKILL_SPEAROFVICTORY);
		CQjF9GM8cXoi.sq_IntVectClear();
		CQjF9GM8cXoi.sq_IntVectPush(0);
		CQjF9GM8cXoi.sq_AddSetStatePacket(STATE_SPEAROFVICTORY, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SpearOfVictory(CQqxZW5lWLzf)
{
	if (!CQqxZW5lWLzf) return false;
	return true;
}

function onSetState_SpearOfVictory(CQusiMBTlRF5, CQ8qXy5Eld, CQeHQkcqA2, CQXa4w6hThWD)
{
	if(!CQusiMBTlRF5) return;
	local CQxeEPsHo = CQusiMBTlRF5.sq_GetVectorData(CQeHQkcqA2, 0);
	CQusiMBTlRF5.setSkillSubState(CQxeEPsHo);
	local CQPcj9moBMa = sq_GetSkillLevel(CQusiMBTlRF5, SKILL_SPEAROFVICTORY);

	switch(CQxeEPsHo)
	{
	case 0:
	CQusiMBTlRF5.getVar("BlessOfAngelSkill").setBool(SKILL_SPEAROFVICTORY , false);	
	CQusiMBTlRF5.getVar("ZealOfFaithSkills").setBool(SKILL_SPEAROFVICTORY , false);	
		CQusiMBTlRF5.sq_StopMove();
		CQusiMBTlRF5.sq_SetCurrentAnimation(ANI_6_SPEAROFVICTORY_BODY_READY);
		destroyObjectByVar(CQusiMBTlRF5, "SpearOfVictoryEff");
		local CQ9fGbRn = sq_AddDrawOnlyAniFromParent(CQusiMBTlRF5, "character/priest/effect/animation/atspearofvictory/spearstart_01.ani", 0 ,0 , 76);
		CQusiMBTlRF5.getVar("SpearOfVictoryEff").push_obj_vector(CQ9fGbRn);
		
		CQusiMBTlRF5.getVar("SpearOfVictoryObject").clear_obj_vector();
		break;
	case 1:
		CQusiMBTlRF5.sq_SetCurrentAnimation(ANI_6_SPEAROFVICTORY_BODY_CHARGELOOP);
		sq_AddDrawOnlyAniFromParent(CQusiMBTlRF5, "character/priest/effect/animation/atspearofvictory/speartchargeeff_01.ani", 0 ,0 , 76);
		
		destroyObjectByVar(CQusiMBTlRF5, "SpearOfVictoryEff");
		local CQ9fGbRn = sq_AddDrawOnlyAniFromParent(CQusiMBTlRF5, "character/priest/effect/animation/atspearofvictory/spearnochargeloop_01.ani", 0 ,0 , 76);
		CQusiMBTlRF5.getVar("SpearOfVictoryEff").push_obj_vector(CQ9fGbRn);
		break;
	case 2:
		destroyObjectByVar(CQusiMBTlRF5, "SpearOfVictoryEff");
		CQusiMBTlRF5.sq_SetCurrentAnimation(ANI_6_SPEAROFVICTORY_BODYSHOT_02);
		local CQBJMKIDYBY5 = CQusiMBTlRF5.sq_GetVectorData(CQeHQkcqA2, 1);			
		local CQvsn7qbI = CQusiMBTlRF5.sq_GetIntData(SKILL_SPEAROFVICTORY, 0);	
		CQusiMBTlRF5.getVar("SpearOfVictoryInfo").setBool(0, CQBJMKIDYBY5 >= CQvsn7qbI ? true:false);		
		
		sq_AddDrawOnlyAniFromParent(CQusiMBTlRF5, "character/priest/effect/animation/atspearofvictory/shot_charge.ani", 0 ,0 , 76);
		break;
	}
	CQusiMBTlRF5.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndState_SpearOfVictory(CQDrMY2d3OQ, CQRtyuDV)
{
	if(!CQDrMY2d3OQ) return;
	destroyObjectByVar(CQDrMY2d3OQ, "SpearOfVictoryEff");
}

function onProc_SpearOfVictory(CQibdHWtZz)
{
	if(!CQibdHWtZz) return;
	local CQ1hA5zxjsdv = CQibdHWtZz.getSkillSubState();
	if(CQ1hA5zxjsdv == 0)
	{
		local CQU4cz47S = CQibdHWtZz.getVar("SpearOfVictoryEff").get_obj_vector(0);
		if(!CQU4cz47S) return;
		local CQHZCtGO7kT = CQU4cz47S.getCurrentAnimation();
		if(!CQHZCtGO7kT) return;
		if(!CQHZCtGO7kT.isLoop() && sq_IsEnd(CQHZCtGO7kT))
		{
			destroyObjectByVar(CQibdHWtZz, "SpearOfVictoryEff");
			local CQjPeDbw = sq_AddDrawOnlyAniFromParent(CQibdHWtZz, "character/priest/effect/animation/atspearofvictory/spearnochargeloop_01.ani", 0 ,0 , 76);
			CQibdHWtZz.getVar("SpearOfVictoryEff").push_obj_vector(CQjPeDbw);
		}
	}
}

function onEndCurrentAni_SpearOfVictory(CQEyX29TN2)
{
	if(!CQEyX29TN2) return;
	if(!CQEyX29TN2.isMyControlObject()) return;
	local CQ4neTZLxnBH = CQEyX29TN2.getSkillSubState();
	switch(CQ4neTZLxnBH)
	{
	case 2:
		CQEyX29TN2.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQEyX29TN2.sq_IntVectClear();
		CQEyX29TN2.sq_IntVectPush(CQ4neTZLxnBH + 1);
		CQEyX29TN2.sq_AddSetStatePacket(STATE_SPEAROFVICTORY, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_SpearOfVictory(CQQj6eEaJ, CQL5aAnmRM5, CQ7XkMd3)
{
	if(!CQQj6eEaJ) return;
	if(CQL5aAnmRM5 != SKILL_SPEAROFVICTORY) return;
	local CQrAJhPH4ygT = CQ7XkMd3.readDword();
	
}

function onKeyFrameFlag_SpearOfVictory(CQCumQeib, CQcUJOkgPcx)
{
	if (!CQCumQeib) return false;
	local CQATUV1M = sq_GetSkillLevel(CQCumQeib, SKILL_SPEAROFVICTORY);
	switch(CQcUJOkgPcx)
	{
	case 404:
		if(CQCumQeib.isMyControlObject())
		{
			local CQd71RSuiX = CQCumQeib.sq_GetPowerWithPassive(SKILL_SPEAROFVICTORY, STATE_SPEAROFVICTORY, 0,-1, 1.0);
			local CQyViUrv8l1t = CQCumQeib.sq_GetPowerWithPassive(SKILL_SPEAROFVICTORY, STATE_SPEAROFVICTORY, 2,-1, 1.0);
			local CQNDRa6dQ = CQCumQeib.sq_GetIntData(SKILL_SPEAROFVICTORY, CQCumQeib.getVar("SpearOfVictoryInfo").getBool(0) ? 3:2);
			local CQbFDXJSG48 = CQCumQeib.sq_GetIntData(SKILL_SPEAROFVICTORY, 4);		
			
			CQCumQeib.sq_StartWrite();
			CQCumQeib.sq_WriteDword(SKILL_SPEAROFVICTORY);
			CQCumQeib.sq_WriteDword(CQd71RSuiX);
			CQCumQeib.sq_WriteDword(CQyViUrv8l1t);
			CQCumQeib.sq_WriteDword(CQbFDXJSG48);
			CQCumQeib.sq_WriteDword(CQNDRa6dQ);
			CQCumQeib.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 130);
		}
		return true;
	}
	return true;
}

function onProcCon_SpearOfVictory(CQFpY9iW)
{
	if(!CQFpY9iW) return;
	local CQgQVbYxsp = CQFpY9iW.getSkillSubState();
	switch(CQgQVbYxsp)
	{
	case 1:
		local CQozYp7C22G2 = CQFpY9iW.sq_GetStateTimer();
		local CQ29VKLIt = CQFpY9iW.sq_GetIntData(SKILL_SPEAROFVICTORY, 0);
		
		local CQmNW7qwLiC = CQFpY9iW.isDownSkillLastKey();
		if(!CQmNW7qwLiC || CQozYp7C22G2 > CQ29VKLIt)	
		{
			CQFpY9iW.sq_IntVectClear();
			CQFpY9iW.sq_IntVectPush(2);
			CQFpY9iW.sq_IntVectPush(CQozYp7C22G2);	
			CQFpY9iW.sq_AddSetStatePacket(STATE_SPEAROFVICTORY, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		
		break;
	}
	
}


function po_setCustomData_SpearOfVictory(CQJG7cg6, CQkEIuBKAv)
{
    CQJG7cg6.getVar().push_vector(CQkEIuBKAv.readDword());	
    CQJG7cg6.getVar().push_vector(CQkEIuBKAv.readDword());	
    CQJG7cg6.getVar().push_vector(CQkEIuBKAv.readDword());	
    CQJG7cg6.getVar().push_vector(CQkEIuBKAv.readDword());	

    local CQawlHOE6Aoz = sq_GetCustomAttackInfo(CQJG7cg6, 5);
    sq_SetCurrentAttackPower(CQawlHOE6Aoz, CQJG7cg6.getVar().get_vector(0));
    sq_SetCurrentAttackInfo(CQJG7cg6, CQawlHOE6Aoz);

    if(CQJG7cg6.isMyControlObject())
        CQJG7cg6.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SPEAROFVICTORY, po_setCustomData_SpearOfVictory);


function po_setState_SpearOfVictory(CQ5xL4Qko, CQwdqzh2BcA, CQZ1KtFp)
{
    switch(CQwdqzh2BcA)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQ5xL4Qko, 8);
        CQ5xL4Qko.sq_SetMoveParticle( "particle/atspearofvictory.ptl", 0.0, -20.0);
        break;
    case 11:
        setCurrentAnimationFromCutomIndex(CQ5xL4Qko, 7);
        CQ5xL4Qko.setTimeEvent(0, CQ5xL4Qko.getVar().get_vector(3), 1, false);
		sq_AddDrawOnlyAniFromParent(CQ5xL4Qko, "passiveobject/changqing_751675335_new/atpriest/animation/atspearofvictory/landeffect.ani", 0 ,0 , 0);
		HoldAndMoveToForceEx(CQ5xL4Qko, "character/atpriest/_1crusader/spearofvictory/ap_spearofvictory.nut", [-80, -1, -CQ5xL4Qko.getZPos()], "damager", SKILL_SPEAROFVICTORY);
        
        local CQ7JqDtUH6K = CQ5xL4Qko.getTopCharacter();
        if(CQ7JqDtUH6K)
            CQ7JqDtUH6K.getVar("SpearOfVictoryObject").push_obj_vector(CQ5xL4Qko);
        break;
    case 12:
	CQ5xL4Qko.stopTimeEvent(0);
        local CQ7JqDtUH6K = CQ5xL4Qko.getTopCharacter();
        if(CQ7JqDtUH6K)
            CQ7JqDtUH6K.getVar("SpearOfVictoryObject").clear_obj_vector();

        local CQCrpT5Frs = CQ5xL4Qko.getCustomAnimation(5);
        local CQcYgeHu34tx = CQ5xL4Qko.getVar().get_vector(2) / 100.0;
        CQCrpT5Frs.setImageRateFromOriginal(CQcYgeHu34tx, CQcYgeHu34tx);
        CQCrpT5Frs.setAutoLayerWorkAnimationAddSizeRate(CQcYgeHu34tx);
        sq_SetAttackBoundingBoxSizeRate(CQCrpT5Frs, CQcYgeHu34tx, CQcYgeHu34tx, CQcYgeHu34tx);
        CQ5xL4Qko.setCurrentAnimation(CQCrpT5Frs);

        local CQARFAuvb = sq_GetCustomAttackInfo(CQ5xL4Qko, 4);
        sq_SetCurrentAttackPower(CQARFAuvb, CQ5xL4Qko.getVar().get_vector(1));
        sq_SetCurrentAttackInfo(CQ5xL4Qko, CQARFAuvb);

        for(local CQd2bNdBZpa = 0; CQd2bNdBZpa < CQ5xL4Qko.getVar("damager").get_obj_vector_size(); CQd2bNdBZpa++)
        {
            local CQy3NhXA = CQ5xL4Qko.getVar("damager").get_obj_vector(CQd2bNdBZpa);
            CQy3NhXA = sq_GetCNRDObjectToActiveObject(CQy3NhXA);
			if(!CQy3NhXA) continue;
            CNSquirrelAppendage.sq_RemoveAppendage(CQy3NhXA, "character/atpriest/_1crusader/spearofvictory/ap_spearofvictory.nut");
        }
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SPEAROFVICTORY, po_setState_SpearOfVictory);


function po_onTimeEvent_SpearOfVictory(CQNLbQaWun, CQbOBIU87iYD, CQFttVfXq)
{
    switch(CQbOBIU87iYD)
    {
    case 0:
        if(CQNLbQaWun.isMyControlObject())
            CQNLbQaWun.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SPEAROFVICTORY, po_onTimeEvent_SpearOfVictory);


function po_onEndCurrentAni_SpearOfVictory(CQgb9RCIFvQ)
{
    local CQohPUez = CQgb9RCIFvQ.getState();
    switch(CQohPUez)
    {
    case 12:
        if(CQgb9RCIFvQ.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQgb9RCIFvQ);
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SPEAROFVICTORY, po_onEndCurrentAni_SpearOfVictory);


function po_procAppend_SpearOfVictory(CQ24xaT5aV)
{
    local CQmXZZ2KRxc5 = CQ24xaT5aV.getState();
    switch(CQmXZZ2KRxc5)
    {
    case 10:
        if(CQ24xaT5aV.getZPos() == 0 && CQ24xaT5aV.isMyControlObject())
			CQ24xaT5aV.addSetStatePacket(CQmXZZ2KRxc5 + 1, null, STATE_PRIORITY_AUTO, false, "");
        HoldAndMoveToForceEx(CQ24xaT5aV, "character/atpriest/_1crusader/spearofvictory/ap_spearofvictory.nut", [0, -1, -CQ24xaT5aV.getZPos()], "damager", SKILL_SPEAROFVICTORY);
        break;
    }
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SPEAROFVICTORY, po_procAppend_SpearOfVictory);


function po_onAttack_SpearOfVictory(CQJAw9DQW, CQkuZbWjL6q, CQaUwolJ, CQ5k4KKpPa)
{
    local CQw6E7on549Y = CQJAw9DQW.getState();
    switch(CQw6E7on549Y)
    {
    case 10:
    case 11:
		if(CQJAw9DQW.getVar("damager").is_obj_vector(CQkuZbWjL6q) || !CQkuZbWjL6q.isObjectType(17)) return 0;
		if(sq_IsHoldable(CQJAw9DQW,CQkuZbWjL6q) && sq_IsGrabable(CQJAw9DQW,CQkuZbWjL6q) && !sq_IsFixture(CQkuZbWjL6q))
		{
			local CQZCjcv1i = CNSquirrelAppendage.sq_AppendAppendage(CQkuZbWjL6q, CQJAw9DQW, SKILL_SPEAROFVICTORY, false, "character/atpriest/_1crusader/spearofvictory/ap_spearofvictory.nut", true);				 
			if(CQZCjcv1i) 
			{
				sq_HoldAndDelayDie(CQkuZbWjL6q, CQJAw9DQW, true, true, true, 100, 100, ENUM_DIRECTION_NEUTRAL , CQZCjcv1i);
				CQkuZbWjL6q.setCurrentDirection(sq_GetOppositeDirection(CQJAw9DQW.getDirection()));
				
			}
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SPEAROFVICTORY, po_onAttack_SpearOfVictory);







































