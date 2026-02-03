
function checkExecutableSkill_LightningStrikeTrap(CQ5FV1kk)
{
	if (!CQ5FV1kk) return false;
	local CQwpWj1Jm6 = CQ5FV1kk.sq_IsUseSkill(SKILL_LIGHTNINGSTRIKETRAP);
	
	if (CQwpWj1Jm6)
	{
		CQ5FV1kk.sq_AddSetStatePacket(STATE_LIGHTNINGSTRIKETRAP, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_LightningStrikeTrap(CQZQ8wu)
{
	if (!CQZQ8wu) return false;
	return true;
}

function onSetState_LightningStrikeTrap(CQzzOPcUl, CQOdlB71p4R, CQ8MLgKF, CQrHQmoue)
{
	if(!CQzzOPcUl) return;
	local CQCaLsvfJ1L = sq_GetSkillLevel(CQzzOPcUl, SKILL_LIGHTNINGSTRIKETRAP);

	CQzzOPcUl.sq_StopMove();
	CQzzOPcUl.sq_SetCurrentAnimation(ANI_9_LIGHTNINGSTRIKETRAPCAST_BODY);
		
	CQzzOPcUl.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_LightningStrikeTrap(CQceQCVB)
{
	if(!CQceQCVB) return;
	if(!CQceQCVB.isMyControlObject()) return;
	CQceQCVB.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_LightningStrikeTrap(CQAc3dIAOi, CQdfpnq)
{
	if (!CQAc3dIAOi) return false;
	local CQy1hEg8u = sq_GetSkillLevel(CQAc3dIAOi, SKILL_LIGHTNINGSTRIKETRAP);
	switch(CQdfpnq)
	{
	case 401:
		CQAc3dIAOi.sq_PlaySound("R_DL_LIGHTNING_STRIKETRAP");
		sq_AddDrawOnlyAniFromParent(CQAc3dIAOi, "character/demoniclancer/effect/animation/lightningstriketrap/castfront_02.ani", 0 ,0 ,0);
		
		if(CQAc3dIAOi.isMyControlObject())
		{
			CQAc3dIAOi.sq_StartWrite();
			CQAc3dIAOi.sq_WriteDword(SKILL_LIGHTNINGSTRIKETRAP);
			CQAc3dIAOi.sq_WriteDword(0);
			CQAc3dIAOi.sq_WriteDword(CQAc3dIAOi.sq_GetBonusRateWithPassive(SKILL_LIGHTNINGSTRIKETRAP, STATE_LIGHTNINGSTRIKETRAP, 0,1.0));
			CQAc3dIAOi.sq_WriteDword(CQAc3dIAOi.sq_GetBonusRateWithPassive(SKILL_LIGHTNINGSTRIKETRAP, STATE_LIGHTNINGSTRIKETRAP, 1,1.0));
			CQAc3dIAOi.sq_WriteDword(CQAc3dIAOi.sq_GetIntData(SKILL_LIGHTNINGSTRIKETRAP, 3));		
			CQAc3dIAOi.sq_WriteDword(CQAc3dIAOi.sq_GetIntData(SKILL_LIGHTNINGSTRIKETRAP, 4));		
			CQAc3dIAOi.sq_SendCreatePassiveObjectPacket(24384, 0, CQAc3dIAOi.sq_GetIntData(SKILL_LIGHTNINGSTRIKETRAP, 0), 0, 0);
			
			sq_CreateDrawOnlyObject(CQAc3dIAOi, "passiveobject/changqing_751675335_new/demoniclancer/animation/lightningstriketrap/castfloor_01.ani", 2, true);
		}
		return true;
	}
	return true;
}


function po_setCustomData_LightningStrikeTrap(CQN2GLBXCAs, CQbKb8Or)
{
	local CQFIFvzlDx = CQbKb8Or.readDword();
	if(CQFIFvzlDx == 0)
	{
		local CQgWbi4 = sq_GetCustomAttackInfo(CQN2GLBXCAs, 91);	
		local CQovNJGsE = sq_GetCustomAttackInfo(CQN2GLBXCAs, 92);	
		sq_SetCurrentAttackBonusRate(CQgWbi4, CQbKb8Or.readDword());
		sq_SetCurrentAttackBonusRate(CQovNJGsE, CQbKb8Or.readDword());
		
		CQN2GLBXCAs.getVar().push_vector(CQbKb8Or.readDword());	
		CQN2GLBXCAs.getVar().push_vector(CQbKb8Or.readDword());	
		
		if(CQN2GLBXCAs.isMyControlObject())
			CQN2GLBXCAs.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_LIGHTNINGSTRIKETRAP, po_setCustomData_LightningStrikeTrap);


function po_setState_LightningStrikeTrap(CQJgy5yq, CQk49xx4ca, CQaZPy5)
{
    switch(CQk49xx4ca)
    {
    case 10:	
        CQJgy5yq.setTimeEvent(0, 400, 1, false);
        break;
    case 11:
		sq_SetCurrentAttackInfoFromCustomIndex(CQJgy5yq, 93);
        local CQ5PxFEpg = CQJgy5yq.getCustomAnimation(130);	
        local CQwyX3nhtpP = CQJgy5yq.getVar().get_vector(0) / 100.0;
        CQ5PxFEpg.setImageRateFromOriginal(CQwyX3nhtpP, CQwyX3nhtpP);
        CQ5PxFEpg.setAutoLayerWorkAnimationAddSizeRate(CQwyX3nhtpP);
        sq_SetAttackBoundingBoxSizeRate(CQ5PxFEpg, CQwyX3nhtpP, CQwyX3nhtpP, CQwyX3nhtpP);
        CQJgy5yq.setCurrentAnimation(CQ5PxFEpg);
		sq_ChangeDrawLayer(CQJgy5yq, 2);
		
		if(CQJgy5yq.isMyControlObject()) sq_flashScreen(CQJgy5yq,0, 80, 120, 76, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
        break;
    case 12:
		sq_SetCurrentAttackInfoFromCustomIndex(CQJgy5yq, 93);
        local CQ5PxFEpg = CQJgy5yq.getCustomAnimation(131);	
        local CQwyX3nhtpP = CQJgy5yq.getVar().get_vector(0) / 100.0;
        CQ5PxFEpg.setImageRateFromOriginal(CQwyX3nhtpP, CQwyX3nhtpP);
        CQ5PxFEpg.setAutoLayerWorkAnimationAddSizeRate(CQwyX3nhtpP);
        sq_SetAttackBoundingBoxSizeRate(CQ5PxFEpg, CQwyX3nhtpP, CQwyX3nhtpP, CQwyX3nhtpP);
		sq_Rewind(CQ5PxFEpg);
        CQJgy5yq.setCurrentAnimation(CQ5PxFEpg);
		
		if(!CQJgy5yq.isMyControlObject()) break;
		sq_SetMyShake(CQJgy5yq, 2, 120);
        break;
    case 13:
		sq_SetCurrentAttackInfoFromCustomIndex(CQJgy5yq, 93);
        local CQ5PxFEpg = CQJgy5yq.getCustomAnimation(129);	
        local CQwyX3nhtpP = CQJgy5yq.getVar().get_vector(0) / 100.0;
        CQ5PxFEpg.setImageRateFromOriginal(CQwyX3nhtpP, CQwyX3nhtpP);
        CQ5PxFEpg.setAutoLayerWorkAnimationAddSizeRate(CQwyX3nhtpP);
        sq_SetAttackBoundingBoxSizeRate(CQ5PxFEpg, CQwyX3nhtpP, CQwyX3nhtpP, CQwyX3nhtpP);
        CQJgy5yq.setCurrentAnimation(CQ5PxFEpg);
		
		sq_CreateDrawOnlyObject(CQJgy5yq, "passiveobject/changqing_751675335_new/demoniclancer/animation/lightningstriketrap/trap/loop2floorfront_04.ani", 2, true);
        break;
    case 14:	
		sq_ChangeDrawLayer(CQJgy5yq, 1);
		sq_SetCurrentAttackInfoFromCustomIndex(CQJgy5yq, 91);
        local CQ5PxFEpg = CQJgy5yq.getCustomAnimation(126);	
        local CQwyX3nhtpP = CQJgy5yq.getVar().get_vector(0) / 100.0;
        CQ5PxFEpg.setImageRateFromOriginal(CQwyX3nhtpP, CQwyX3nhtpP);
        CQ5PxFEpg.setAutoLayerWorkAnimationAddSizeRate(CQwyX3nhtpP);
        sq_SetAttackBoundingBoxSizeRate(CQ5PxFEpg, CQwyX3nhtpP, CQwyX3nhtpP, CQwyX3nhtpP);
        CQJgy5yq.setCurrentAnimation(CQ5PxFEpg);
		
		sq_CreateDrawOnlyObject(CQJgy5yq, "passiveobject/changqing_751675335_new/demoniclancer/animation/lightningstriketrap/end/appearfloor_base.ani", 2, true);
		
        break;
    case 15:	
		sq_SetCurrentAttackInfoFromCustomIndex(CQJgy5yq, 92);
        local CQ5PxFEpg = CQJgy5yq.getCustomAnimation(125);	
        local CQwyX3nhtpP = CQJgy5yq.getVar().get_vector(0) / 100.0;
        CQ5PxFEpg.setImageRateFromOriginal(CQwyX3nhtpP, CQwyX3nhtpP);
        CQ5PxFEpg.setAutoLayerWorkAnimationAddSizeRate(CQwyX3nhtpP);
        sq_SetAttackBoundingBoxSizeRate(CQ5PxFEpg, CQwyX3nhtpP, CQwyX3nhtpP, CQwyX3nhtpP);
        CQJgy5yq.setCurrentAnimation(CQ5PxFEpg);
		
		sq_CreateDrawOnlyObject(CQJgy5yq, "passiveobject/changqing_751675335_new/demoniclancer/animation/lightningstriketrap/end/explosionfloor_base.ani", 2, true);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_LIGHTNINGSTRIKETRAP, po_setState_LightningStrikeTrap);


function po_onEndCurrentAni_LightningStrikeTrap(CQfTHg2OY)
{
    local CQu7UmDeI6c = CQfTHg2OY.getState();
    switch(CQu7UmDeI6c)
    {
    case 12:	
		if(!CQfTHg2OY.isMyControlObject()) break;
        local CQMVMsY7 = sq_GetObjectTime(CQfTHg2OY);
		if(CQMVMsY7 > (CQfTHg2OY.getVar().get_vector(1) + 900))
			CQfTHg2OY.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, "");
		else
			CQfTHg2OY.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 15:
        if(CQfTHg2OY.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQfTHg2OY);
        break;
    default:
        if(CQfTHg2OY.isMyControlObject())
            CQfTHg2OY.addSetStatePacket(CQu7UmDeI6c + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_LIGHTNINGSTRIKETRAP, po_onEndCurrentAni_LightningStrikeTrap);


function po_onKeyFrameFlag_LightningStrikeTrap(CQnFuC7Zya, CQGpfdL)
{
	local CQhQSnpTm = CQnFuC7Zya.getState();
	switch(CQhQSnpTm)
	{
	case 14:
		if(!CQnFuC7Zya.isMyControlObject()) break;
		sq_flashScreen(CQnFuC7Zya,0, 80, 240, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQnFuC7Zya, 6, 400);
		break;
	case 15:
		if(!CQnFuC7Zya.isMyControlObject() || CQGpfdL != 401) break;
		sq_flashScreen(CQnFuC7Zya,0, 80, 240, 178, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQnFuC7Zya, 10, 600);
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_LIGHTNINGSTRIKETRAP,po_onKeyFrameFlag_LightningStrikeTrap);


function po_onAttack_LightningStrikeTrap(CQqzYpb4Dpd, CQK9CL9H81, CQTNc8O, CQsGCYQhN)
{
	local CQ6ErihMxNb = CQqzYpb4Dpd.getState();
    switch(CQ6ErihMxNb)
    {
    case 11:
    case 12:
    case 13:
    case 14:
		if(!CQK9CL9H81.isObjectType(17)) return 0;
		if(sq_IsHoldable(CQqzYpb4Dpd,CQK9CL9H81) && !sq_IsFixture(CQK9CL9H81))
		{
			local CQew7JNi = CNSquirrelAppendage.sq_AppendAppendage(CQK9CL9H81, CQqzYpb4Dpd, SKILL_LIGHTNINGSTRIKETRAP, false, "character/demoniclancer/3_dragonianlancer/lightningstriketrap/ap_lightningstriketrap.nut", true);				 
			if(CQew7JNi) 
			{
				sq_MoveToAppendageForce(CQK9CL9H81, CQqzYpb4Dpd, CQqzYpb4Dpd, 0, 0, CQK9CL9H81.getZPos(), 100, true, CQew7JNi);
				CQew7JNi.getAppendageInfo().setValidTime(200);
			}
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(STATE_LIGHTNINGSTRIKETRAP, po_onAttack_LightningStrikeTrap);
