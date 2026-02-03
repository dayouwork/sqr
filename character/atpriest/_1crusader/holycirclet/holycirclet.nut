
function checkExecutableSkill_HolyCirclet(CQJ8yLDXtXQC)
{
	if (!CQJ8yLDXtXQC) return false;
	local CQkBN7WIL = 0;
    for(local CQaFtYllheu = 0; CQaFtYllheu < CQJ8yLDXtXQC.getMyPassiveObjectCount(24382); CQaFtYllheu++)
    {
        local CQ5p9iK5 = CQJ8yLDXtXQC.getMyPassiveObject(24382, CQaFtYllheu);
        if(!CQ5p9iK5) continue;
        if(CQ5p9iK5.getVar("skill").get_vector(0) == SKILL_HOLYCIRCLET && CQ5p9iK5.getState() < 12)
		{
            CQ5p9iK5.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
			CQkBN7WIL++;
		}
    }
	if(CQkBN7WIL > 0) return false;
	
	local CQwEPHoK6k = CQJ8yLDXtXQC.sq_IsUseSkill(SKILL_HOLYCIRCLET);
	
	if (CQwEPHoK6k)
	{
		CQJ8yLDXtXQC.sq_IntVectClear();
		CQJ8yLDXtXQC.sq_IntVectPush(0);
		CQJ8yLDXtXQC.sq_AddSetStatePacket(STATE_HOLYCIRCLET, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_HolyCirclet(CQZwx5vqoqTb)
{
	if (!CQZwx5vqoqTb) return false;
	
	
	return true;
}

function onSetState_HolyCirclet(CQzxXx9jB, CQOdwtZ2zhn, CQ8M5FEp, CQWHw2hnfF)
{
	if(!CQzxXx9jB) return;
	local CQVa5TNRrR5s = CQzxXx9jB.sq_GetVectorData(CQ8M5FEp, 0);
	CQzxXx9jB.setSkillSubState(CQVa5TNRrR5s);
	local CQYearPF3 = sq_GetSkillLevel(CQzxXx9jB, SKILL_HOLYCIRCLET);

	switch(CQVa5TNRrR5s)
	{
	case 0:
	CQzxXx9jB.getVar("BlessOfAngelSkill").setBool(SKILL_HOLYCIRCLET , false);	
	CQzxXx9jB.getVar("ZealOfFaithSkills").setBool(SKILL_HOLYCIRCLET , false);	
		CQzxXx9jB.sq_StopMove();
		CQzxXx9jB.sq_SetCurrentAnimation(ANI_6_HOLYCIRCLET_A_BODY);
		break;
	case 1:
		CQzxXx9jB.sq_SetCurrentAnimation(ANI_6_HOLYCIRCLET_B_BODY);
		break;
	}
	CQzxXx9jB.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_HolyCirclet(CQSYjAwybVb)
{
	if(!CQSYjAwybVb) return;
	if(!CQSYjAwybVb.isMyControlObject()) return;
	local CQdRHMjY = CQSYjAwybVb.getSkillSubState();
	switch(CQdRHMjY)
	{
	case 1:
		CQSYjAwybVb.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQSYjAwybVb.sq_IntVectClear();
		CQSYjAwybVb.sq_IntVectPush(CQdRHMjY + 1);
		CQSYjAwybVb.sq_AddSetStatePacket(STATE_HOLYCIRCLET, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_HolyCirclet(CQy2UjMBj, CQNK1QyPuX4, CQbIiOcc)
{
	if(!CQy2UjMBj) return;
	if(CQNK1QyPuX4 != SKILL_HOLYCIRCLET) return;
	local CQoWMV68qw = CQbIiOcc.readDword();
	local CQ2vuRJXF = CQbIiOcc.readDword();

	
}

function onKeyFrameFlag_HolyCirclet(CQmgfmiexkz, CQJ3SaYl)
{
	if (!CQmgfmiexkz) return false;
	local CQkLcXC51H = sq_GetSkillLevel(CQmgfmiexkz, SKILL_HOLYCIRCLET);
	switch(CQJ3SaYl)
	{
	case 400:
		if(CQmgfmiexkz.isMyControlObject())
			sq_SetMyShake(CQmgfmiexkz, 2, 40);
		return true;
	case 401:	
		if(CQmgfmiexkz.isMyControlObject())
		{
			local CQaZCdsaWhMd = CQmgfmiexkz.sq_GetPowerWithPassive(SKILL_HOLYCIRCLET, STATE_HOLYCIRCLET, 0,-1, 1.0);
			local CQ5PrbmqL = CQmgfmiexkz.sq_GetPowerWithPassive(SKILL_HOLYCIRCLET, STATE_HOLYCIRCLET, 1,-1, 1.0);
			local CQwy7pRjbF7 = CQmgfmiexkz.sq_GetIntData(SKILL_HOLYCIRCLET, 10);		
			local CQZnrLBH = CQmgfmiexkz.sq_GetIntData(SKILL_HOLYCIRCLET, 6);		
			local CQzk67Oo5y = CQmgfmiexkz.sq_GetIntData(SKILL_HOLYCIRCLET, 1);			
			
			CQmgfmiexkz.sq_StartWrite();
			CQmgfmiexkz.sq_WriteDword(SKILL_HOLYCIRCLET);
			CQmgfmiexkz.sq_WriteDword(CQaZCdsaWhMd);
			CQmgfmiexkz.sq_WriteDword(CQ5PrbmqL);
			CQmgfmiexkz.sq_WriteDword(CQwy7pRjbF7);
			CQmgfmiexkz.sq_WriteDword(CQZnrLBH);
			CQmgfmiexkz.sq_WriteDword(CQzk67Oo5y);
			CQmgfmiexkz.sq_SendCreatePassiveObjectPacket(24382, 0, 300, 0, 70);
		}
		return true;
	case 404:
		if(CQmgfmiexkz.isMyControlObject())
			sq_SetMyShake(CQmgfmiexkz, 2, 80);
		return true;
	}
	return true;
}


function po_setState_HolyCirclet(CQO6sYlniVFm, CQ8CTu3MV, CQWSKHFDlWC)
{
    switch(CQ8CTu3MV)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQO6sYlniVFm, 16);
        break;
    case 11:
        setCurrentAnimationFromCutomIndex(CQO6sYlniVFm, 15);
		CQO6sYlniVFm.setTimeEvent(0, CQO6sYlniVFm.getVar().get_vector(4), 1, false);		
		
		destroyObjectByVar(CQO6sYlniVFm, "HolyCirclet");
		local CQViq5ty = "passiveobject/changqing_751675335_new/atpriest/animation/atholycirclet/holycirclet_b_back_ring01.ani";
		local CQYm2zzfdl = sq_CreateDrawOnlyObject(CQO6sYlniVFm, CQViq5ty, 2, true);
		CQO6sYlniVFm.getVar("HolyCirclet").push_obj_vector(CQYm2zzfdl);
		
        for(local CQSTot4VewiP = 0; CQSTot4VewiP < CQO6sYlniVFm.getVar("damager").get_obj_vector_size(); CQSTot4VewiP++)
        {
            local CQf72Fpt2 = CQO6sYlniVFm.getVar("damager").get_obj_vector(CQSTot4VewiP);
            CQf72Fpt2 = sq_GetCNRDObjectToActiveObject(CQf72Fpt2);
			if(!CQf72Fpt2) continue;
            local CQViq5ty = "character/atpriest/_1crusader/holycirclet/ap_holycirclet.nut";
			local CQMDgTd7 = CNSquirrelAppendage.sq_AppendAppendage(CQf72Fpt2, CQO6sYlniVFm, SKILL_HOLYCIRCLET, false, CQViq5ty, true);				 
			if(CQMDgTd7) 
			{
				sq_HoldAndDelayDie(CQf72Fpt2, CQO6sYlniVFm, true, false, true, 0, 300, ENUM_DIRECTION_NEUTRAL, CQMDgTd7);
				sq_MoveToAppendageForce(CQf72Fpt2, CQO6sYlniVFm, CQO6sYlniVFm, 0, -1, -70 + CQf72Fpt2.getZPos(), 30, true, CQMDgTd7,true);
			}
        }
        break;
    case 12:
		destroyObjectByVar(CQO6sYlniVFm, "HolyCirclet");
		CQO6sYlniVFm.stopTimeEvent(0);
        local CQnoDeXOhH = CQO6sYlniVFm.getCustomAnimation(17);
        local CQpqvAaey = CQO6sYlniVFm.getVar().get_vector(2) / 100.0;
        CQnoDeXOhH.setImageRateFromOriginal(CQpqvAaey, CQpqvAaey);
        CQnoDeXOhH.setAutoLayerWorkAnimationAddSizeRate(CQpqvAaey);
        sq_SetAttackBoundingBoxSizeRate(CQnoDeXOhH, CQpqvAaey, CQpqvAaey, CQpqvAaey);
        CQO6sYlniVFm.setCurrentAnimation(CQnoDeXOhH);

        local CQ3lBMUT6iN = sq_GetCustomAttackInfo(CQO6sYlniVFm, 13);
        sq_SetCurrentAttackPower(CQ3lBMUT6iN, CQO6sYlniVFm.getVar().get_vector(1));
        sq_SetCurrentAttackInfo(CQO6sYlniVFm, CQ3lBMUT6iN);

        for(local CQSTot4VewiP = 0; CQSTot4VewiP < CQO6sYlniVFm.getVar("damager").get_obj_vector_size(); CQSTot4VewiP++)
        {
            local CQf72Fpt2 = CQO6sYlniVFm.getVar("damager").get_obj_vector(CQSTot4VewiP);
            CQf72Fpt2 = sq_GetCNRDObjectToActiveObject(CQf72Fpt2);
			if(!CQf72Fpt2) continue;
            CNSquirrelAppendage.sq_RemoveAppendage(CQf72Fpt2, "character/atpriest/_1crusader/holycirclet/ap_holycirclet.nut");
        }
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYCIRCLET, po_setState_HolyCirclet);


function po_onTimeEvent_HolyCirclet(CQ8qyTMkR4g, CQsH8Vk3E, CQ6aOR1HfxD)
{
    switch(CQsH8Vk3E)
    {
    case 0:
        if(CQ8qyTMkR4g.isMyControlObject())
            CQ8qyTMkR4g.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        return true;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYCIRCLET, po_onTimeEvent_HolyCirclet);


function po_onEndCurrentAni_HolyCirclet(CQeezmSo)
{
    local CQXcLaYgKX = CQeezmSo.getState();
    switch(CQXcLaYgKX)
    {
    case 10:
        if(CQeezmSo.isMyControlObject())
            CQeezmSo.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 12:
        if(CQeezmSo.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQeezmSo);
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYCIRCLET, po_onEndCurrentAni_HolyCirclet);


function po_procAppend_HolyCirclet(CQxfQX7MblqC)
{
    local CQP149KiP = CQxfQX7MblqC.getState();
    switch(CQP149KiP)
    {
    case 11:
		if(IsInterval(CQxfQX7MblqC, CQxfQX7MblqC.getVar().get_vector(3)))
			CQxfQX7MblqC.resetHitObjectList();
        break;
    }
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYCIRCLET, po_procAppend_HolyCirclet);


function po_onKeyFrameFlag_HolyCirclet(CQ9JQbov4Ku, CQts4pvd)
{
	switch(CQts4pvd)
	{
	case 400:
		if(CQ9JQbov4Ku.isMyControlObject())
			sq_SetMyShake(CQ9JQbov4Ku, 2, 40);
		return true;
	case 404:
		if(CQ9JQbov4Ku.isMyControlObject())
			sq_SetMyShake(CQ9JQbov4Ku, 4, 100);
		return true;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYCIRCLET,po_onKeyFrameFlag_HolyCirclet);


function po_onAttack_HolyCirclet(CQBrpK8SCp, CQvYh7LWTHTb, CQDRGYqxF, CQR2nugC9ib)
{
    local CQiKNHBO = CQBrpK8SCp.getState();
    switch(CQiKNHBO)
    {
    case 10:
    case 11:
		if(CQBrpK8SCp.getVar("damager").is_obj_vector(CQvYh7LWTHTb) || !CQvYh7LWTHTb.isObjectType(17)) return 0;
		if(sq_IsHoldable(CQBrpK8SCp,CQvYh7LWTHTb) && sq_IsGrabable(CQBrpK8SCp,CQvYh7LWTHTb) && !sq_IsFixture(CQvYh7LWTHTb))
		{
			local CQ1Oy5Pw1f = "character/atpriest/_1crusader/holycirclet/ap_holycirclet.nut";
			if(CNSquirrelAppendage.sq_IsAppendAppendage(CQvYh7LWTHTb, CQ1Oy5Pw1f))
				break;
			local CQhtNzw6Yy5s = CNSquirrelAppendage.sq_AppendAppendage(CQvYh7LWTHTb, CQBrpK8SCp, SKILL_HOLYCIRCLET, false, CQ1Oy5Pw1f, true);				 
			if(CQhtNzw6Yy5s) 
			{
				sq_HoldAndDelayDie(CQvYh7LWTHTb, CQBrpK8SCp, true, false, true, 0, 300, ENUM_DIRECTION_NEUTRAL, CQhtNzw6Yy5s);
				CQBrpK8SCp.getVar("damager").push_obj_vector(CQvYh7LWTHTb);
			}
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYCIRCLET, po_onAttack_HolyCirclet);







