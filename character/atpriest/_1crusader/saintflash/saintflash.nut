
function checkExecutableSkill_SaintFlash(CQh2hvsjvV)
{
	if (!CQh2hvsjvV) return false;
	local CQSFW8ppt = CQh2hvsjvV.sq_IsUseSkill(SKILL_SAINTFLASH);
	
	if (CQSFW8ppt)
	{
		CQh2hvsjvV.sq_IntVectClear();
		CQh2hvsjvV.sq_IntVectPush(0);
		CQh2hvsjvV.sq_AddSetStatePacket(STATE_SAINTFLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SaintFlash(CQxf6G5U1izH)
{
	if (!CQxf6G5U1izH) return false;
	return true;
}

function onSetState_SaintFlash(CQP1s3EgW, CQBJklnGLvm, CQvsJWduhA, CQDrmSCvAVtk)
{
	if(!CQP1s3EgW) return;
	local CQRY21sN6 = CQP1s3EgW.sq_GetVectorData(CQvsJWduhA, 0);
	CQP1s3EgW.setSkillSubState(CQRY21sN6);
	local CQiRmjmSmOa = sq_GetSkillLevel(CQP1s3EgW, SKILL_SAINTFLASH);
	local CQ121w1W = CQP1s3EgW.sq_GetIntData(SKILL_SAINTFLASH, 0);	
	local CQUKiPS9zl = CQP1s3EgW.sq_GetIntData(SKILL_SAINTFLASH, 5);	
	CQP1s3EgW.getVar("SaintFlash").clear_vector();
	CQP1s3EgW.getVar("SaintFlash").push_vector(CQ121w1W);			
	CQP1s3EgW.getVar("SaintFlash").push_vector(CQUKiPS9zl);			
	
	switch(CQRY21sN6)
	{
	case 0:
	CQP1s3EgW.getVar("BlessOfAngelSkill").setBool(SKILL_SAINTFLASH , false);	
	CQP1s3EgW.getVar("ZealOfFaithSkills").setBool(SKILL_SAINTFLASH , false);	
		CQP1s3EgW.sq_StopMove();
		CQP1s3EgW.sq_SetCurrentAnimation(ANI_6_SAINTWALL_READY_BODY);
		break;
	case 1:
		CQP1s3EgW.sq_SetCurrentAnimation(ANI_6_SAINTWALL_ATTACK_BODY);
		CQP1s3EgW.sq_SetCurrentAttackInfo(ATK_SAINTWALLCAST);
		local CQHLRBrCHsYW = CQP1s3EgW.sq_GetPowerWithPassive(SKILL_SAINTFLASH, STATE_SAINTFLASH, 4,-1, 1.0);
		CQP1s3EgW.sq_SetCurrentAttackPower(CQHLRBrCHsYW);
		break;
	}
	local CQjODgTIf = CQP1s3EgW.sq_GetDelaySum();
	CQP1s3EgW.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
	local CQEtvq2zemw = CQP1s3EgW.sq_GetDelaySum();
	local CQ4nVsD6 = CQjODgTIf.tofloat()/CQEtvq2zemw.tofloat()*100.0;
	CQP1s3EgW.getVar("SaintFlashSpeedRate").setFloat(0, CQ4nVsD6);
	
}

function onEndCurrentAni_SaintFlash(CQQjWCvKv2)
{
	if(!CQQjWCvKv2) return;
	if(!CQQjWCvKv2.isMyControlObject()) return;
	local CQL5Vf8QOndH = CQQjWCvKv2.getSkillSubState();
	switch(CQL5Vf8QOndH)
	{
	case 1:
		CQQjWCvKv2.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQQjWCvKv2.sq_IntVectClear();
		CQQjWCvKv2.sq_IntVectPush(CQL5Vf8QOndH + 1);
		CQQjWCvKv2.sq_AddSetStatePacket(STATE_SAINTFLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_SaintFlash(CQlXWnLkj, CQIA8EpJuNl, CQ7uILbp)
{
	if(!CQlXWnLkj) return;
	if(CQIA8EpJuNl != SKILL_SAINTFLASH) return;
	local CQrUl89UqA = CQ7uILbp.readDword();
	
}

function onKeyFrameFlag_SaintFlash(CQCkLvO2FVBz, CQc6QiQFx)
{
	if (!CQCkLvO2FVBz) return false;
	local CQACKJhuaO6 = sq_GetSkillLevel(CQCkLvO2FVBz, SKILL_SAINTFLASH);
	switch(CQc6QiQFx)
	{
	case 400:	
		if(CQCkLvO2FVBz.isMyControlObject())
		{
			local CQNSq6NR = CQCkLvO2FVBz.sq_GetPowerWithPassive(SKILL_SAINTFLASH, STATE_SAINTFLASH, 4,-1, 1.0);
			local CQbi3xABrlgP = CQCkLvO2FVBz.sq_GetPowerWithPassive(SKILL_SAINTFLASH, STATE_SAINTFLASH, 0,-1, 1.0);
			
			CQCkLvO2FVBz.sq_StartWrite();
			CQCkLvO2FVBz.sq_WriteDword(SKILL_SAINTFLASH);
			CQCkLvO2FVBz.sq_WriteDword(CQNSq6NR);
			CQCkLvO2FVBz.sq_WriteDword(CQbi3xABrlgP);
			CQCkLvO2FVBz.sq_WriteDword(CQCkLvO2FVBz.getVar("SaintFlash").get_vector(0));
			CQCkLvO2FVBz.sq_WriteDword(CQCkLvO2FVBz.getVar("SaintFlash").get_vector(1));
			CQCkLvO2FVBz.sq_SendCreatePassiveObjectPacket(24382, 0, 95, 20, 0);
		}
		return true;
	case 405:	
		if(CQCkLvO2FVBz.isMyControlObject())
			sq_SetMyShake(CQCkLvO2FVBz, 5, 200);
		local CQFmpyeAK = CQCkLvO2FVBz.getVar("SaintFlash").get_vector(0)*0.01;
		local CQgThF5Yg4c = "character/priest/effect/animation/atsaintwall/saintwall_ready_creatshield.ani";
		local CQozF3H8 = sq_GetDistancePos(CQCkLvO2FVBz.getXPos(), CQCkLvO2FVBz.getDirection(), 60);
		CreatePooledObjectAni_ATPriest(CQCkLvO2FVBz, CQgThF5Yg4c, 1, CQozF3H8, CQCkLvO2FVBz.getYPos(), 
		CQCkLvO2FVBz.getZPos(), CQCkLvO2FVBz.getDirection(), false, CQFmpyeAK, CQFmpyeAK, CQCkLvO2FVBz.getVar("SaintFlashSpeedRate").getFloat(0));
		return true;
	}
	return true;
}

function onAttack_SaintFlash(CQ29bluX5p, CQUNNrcri21, CQHGbS6z, CQjEN1JZlD)
{
    if(!CQ29bluX5p || CQjEN1JZlD)	return false;
    if(!CQUNNrcri21.isObjectType(17)) 	return false;
	if(isInFrontObject(CQ29bluX5p, CQUNNrcri21) && CQ29bluX5p.getXDistance(CQUNNrcri21) > 90)
		return true;
	
	local CQEwtjUsGNIu = sq_GetDistancePos(CQ29bluX5p.getXPos(), CQ29bluX5p.getDirection(), 90);
    if(!sq_IsFixture(CQUNNrcri21))
        sq_SetCurrentPos(CQUNNrcri21, CQEwtjUsGNIu, CQUNNrcri21.getYPos(), CQUNNrcri21.getZPos());
    return true;
}



function po_setCustomData_SaintFlash(CQ4x9wfQd, CQQdPPV4eAH)
{
    CQ4x9wfQd.getVar().push_vector(CQQdPPV4eAH.readDword());	
    CQ4x9wfQd.getVar().push_vector(CQQdPPV4eAH.readDword());	
    CQ4x9wfQd.getVar().push_vector(CQQdPPV4eAH.readDword());	
    CQ4x9wfQd.getVar().push_vector(CQQdPPV4eAH.readDword());	

    local CQLMxBIJ = sq_GetCustomAttackInfo(CQ4x9wfQd, 11);
    sq_SetCurrentAttackPower(CQLMxBIJ, CQ4x9wfQd.getVar().get_vector(0));
    sq_SetCurrentAttackInfo(CQ4x9wfQd, CQLMxBIJ);

    if(CQ4x9wfQd.isMyControlObject())
        CQ4x9wfQd.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SAINTFLASH, po_setCustomData_SaintFlash);


function po_setState_SaintFlash(CQlHXgqpYx, CQIawmghIOe4, CQ7eZsD1h)
{
    switch(CQIawmghIOe4)
    {
    case 10:
        local CQrcwCWFylp = CQlHXgqpYx.getCustomAnimation(13);
        local CQCf5dlb = CQlHXgqpYx.getVar().get_vector(2) / 100.0;
        CQrcwCWFylp.setImageRateFromOriginal(CQCf5dlb, CQCf5dlb);
        CQrcwCWFylp.setAutoLayerWorkAnimationAddSizeRate(CQCf5dlb);
        sq_SetAttackBoundingBoxSizeRate(CQrcwCWFylp, CQCf5dlb, CQCf5dlb, CQCf5dlb);
        CQlHXgqpYx.setCurrentAnimation(CQrcwCWFylp);
        CQlHXgqpYx.sq_SetMoveParticle( "particle/saintflash.ptl", 0.0, 0.0);
		CQlHXgqpYx.setTimeEvent(0, 300, 1, false);
        break;
    case 11:
		CQlHXgqpYx.stopTimeEvent(1);
		CQlHXgqpYx.sq_RemoveMoveParticle();
        local CQrcwCWFylp = CQlHXgqpYx.getCustomAnimation(14);
        local CQCf5dlb = CQlHXgqpYx.getVar().get_vector(3) / 100.0;
        CQrcwCWFylp.setImageRateFromOriginal(CQCf5dlb, CQCf5dlb);
        CQrcwCWFylp.setAutoLayerWorkAnimationAddSizeRate(CQCf5dlb);
        sq_SetAttackBoundingBoxSizeRate(CQrcwCWFylp, CQCf5dlb, CQCf5dlb, CQCf5dlb);
        CQlHXgqpYx.setCurrentAnimation(CQrcwCWFylp);

        local CQNIHLtyzpL = sq_GetCustomAttackInfo(CQlHXgqpYx, 10);
        sq_SetCurrentAttackPower(CQNIHLtyzpL, CQlHXgqpYx.getVar().get_vector(1));
        sq_SetCurrentAttackInfo(CQlHXgqpYx, CQNIHLtyzpL);
		if(CQlHXgqpYx.isMyControlObject())
		{
			sq_flashScreen(CQlHXgqpYx,80, 0, 0, 25, sq_RGB(255, 228, 196), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQlHXgqpYx, 4, 200);
		}
		
        for(local CQbWU89c = 0; CQbWU89c < CQlHXgqpYx.getVar("damager").get_obj_vector_size(); CQbWU89c++)
        {
            local CQFt1YZVMn = CQlHXgqpYx.getVar("damager").get_obj_vector(CQbWU89c);
            CQFt1YZVMn = sq_GetCNRDObjectToActiveObject(CQFt1YZVMn);
			if(!CQFt1YZVMn) continue;
            CNSquirrelAppendage.sq_RemoveAppendage(CQFt1YZVMn, "character/atpriest/_1crusader/saintflash/ap_saintflash.nut");
        }
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SAINTFLASH, po_setState_SaintFlash);


function po_onTimeEvent_SaintFlash(CQgbniEPrDtD, CQohMJneJ, CQ24u5d7RYs)
{
    switch(CQohMJneJ)
    {
    case 0:
        if(CQgbniEPrDtD.isMyControlObject())
            CQgbniEPrDtD.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        return true;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SAINTFLASH, po_onTimeEvent_SaintFlash);


function po_onEndCurrentAni_SaintFlash(CQmZfxXZ)
{
    local CQJPSyaa48 = CQmZfxXZ.getState();
    switch(CQJPSyaa48)
    {
    case 10:
        if(CQmZfxXZ.isMyControlObject())
            CQmZfxXZ.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 11:
        if(CQmZfxXZ.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQmZfxXZ);
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SAINTFLASH, po_onEndCurrentAni_SaintFlash);


function po_procAppend_SaintFlash(CQkycFjTuxYk)
{
    local CQanC3M4C = CQkycFjTuxYk.getState();
    switch(CQanC3M4C)
    {
    case 10:
        for(local CQ5jrlAJT6w = 0; CQ5jrlAJT6w < CQkycFjTuxYk.getVar("damager").get_obj_vector_size(); CQ5jrlAJT6w++)
        {
            local CQw5Crrm = CQkycFjTuxYk.getVar("damager").get_obj_vector(CQ5jrlAJT6w);
            CQw5Crrm = sq_GetCNRDObjectToActiveObject(CQw5Crrm);
            if(!CQw5Crrm) continue;
			if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQw5Crrm, "character/atpriest/_1crusader/saintflash/ap_saintflash.nut"))
			{
				CQkycFjTuxYk.getVar("damager").remove_obj_vector(CQw5Crrm);
				return;
			}
            local CQZXrSTh9a = CNSquirrelAppendage.sq_GetAppendage(CQw5Crrm, "character/atpriest/_1crusader/saintflash/ap_saintflash.nut");
			if(CQZXrSTh9a)
				sq_MoveToAppendageForce(CQw5Crrm, CQkycFjTuxYk, CQkycFjTuxYk, 90, CQw5Crrm.getYPos() - CQkycFjTuxYk.getYPos(), CQw5Crrm.getZPos(), 0, true, CQZXrSTh9a, true);
        }
        break;
    }
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SAINTFLASH, po_procAppend_SaintFlash);


function po_onAttack_SaintFlash(CQzS6M21w4YW, CQOisjii1, CQ8mTwYbYpQ, CQWTKO7f)
{
    local CQV7mBKSgn = CQzS6M21w4YW.getState();
    switch(CQV7mBKSgn)
    {
    case 10:
		if(CQzS6M21w4YW.getVar("damager").is_obj_vector(CQOisjii1) || !CQOisjii1.isObjectType(17)) return 0;
		if(!sq_IsFixture(CQOisjii1))
		{
			local CQYV2gottDdH = CNSquirrelAppendage.sq_AppendAppendage(CQOisjii1, CQzS6M21w4YW, SKILL_SAINTFLASH, false, "character/atpriest/_1crusader/saintflash/ap_saintflash.nut", true);				 
			if(CQYV2gottDdH) 
				CQzS6M21w4YW.getVar("damager").push_obj_vector(CQOisjii1);
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SAINTFLASH, po_onAttack_SaintFlash);



















