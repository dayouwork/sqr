
function appendage_onStart_TalismanOfTimeBomb(CQsDonJrQ)
{
	
}


function checkExecutableSkill_TalismanOfTimeBomb(CQcWRvfEn)
{
	if (!CQcWRvfEn) return false;
	for(local CQQCu9RKO = 0; CQQCu9RKO < CQcWRvfEn.getMyPassiveObjectCount(24382); CQQCu9RKO++)
	{
		local CQP1q4u2n = CQcWRvfEn.getMyPassiveObject(24382, CQQCu9RKO);
		if(CQP1q4u2n && CQP1q4u2n.getVar("skill").get_vector(0) == SKILL_TALISMANOFTIMEBOMB && CQP1q4u2n.getState() != 14)
		{
			CQP1q4u2n.addSetStatePacket(14, null, STATE_PRIORITY_AUTO, false, "");
			return false;
		}
	}
	
	local CQlbfPJG3 = CQcWRvfEn.sq_IsUseSkill(SKILL_TALISMANOFTIMEBOMB);
	if (CQlbfPJG3)
	{
		CQcWRvfEn.sq_IntVectClear();
		CQcWRvfEn.sq_IntVectPush(CQcWRvfEn.getZPos() > 1 ? 1:0);
		CQcWRvfEn.sq_AddSetStatePacket(STATE_TALISMANOFTIMEBOMB, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_TalismanOfTimeBomb(CQIhSNiUbkv)
{
	if (!CQIhSNiUbkv) return false;
	return true;
}

function onSetState_TalismanOfTimeBomb(CQ74YhYg, CQrZVqCMkJ, CQCPWIIuih4y, CQcuCCqv8)
{
	if(!CQ74YhYg) return;
	local CQAUrfgNQGf = CQ74YhYg.sq_GetVectorData(CQCPWIIuih4y, 0);
	CQ74YhYg.setSkillSubState(CQAUrfgNQGf);
	local CQdk7UBA = sq_GetSkillLevel(CQ74YhYg, SKILL_TALISMANOFTIMEBOMB);
	
	CQ74YhYg.sq_StopMove();
	CQ74YhYg.sq_ZStop();
	switch(CQAUrfgNQGf)
	{
	case 0:
		CQ74YhYg.sq_SetCurrentAnimation(ANI_6_TALISMANOFTIMEBOMB);
		break;
	case 1:
		CQ74YhYg.sq_SetCurrentAnimation(ANI_6_TALISMANOFTIMEBOMB_JUMP);
		
		break;
	case 2:
		CQ74YhYg.sq_SetCurrentAnimation(13);
		break;
	}
	CQ74YhYg.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_TalismanOfTimeBomb(CQy6IEOWcy)
{
	if(!CQy6IEOWcy) return;
	if(!CQy6IEOWcy.isMyControlObject()) return;
	local CQFCTZl9a = CQy6IEOWcy.getSkillSubState();
	switch(CQFCTZl9a)
	{
	case 0:
		CQy6IEOWcy.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQy6IEOWcy.sq_IntVectClear();
		CQy6IEOWcy.sq_IntVectPush(1);
		CQy6IEOWcy.sq_IntVectPush(0);
		CQy6IEOWcy.sq_IntVectPush(0);
		CQy6IEOWcy.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_TalismanOfTimeBomb(CQgSK93X1dU, CQoiqvFI, CQ2m3otzLX)
{
	if(!CQgSK93X1dU) return;
	if(CQoiqvFI != SKILL_TALISMANOFTIMEBOMB) return;
	local CQmTqKz5nl7l = CQ2m3otzLX.readDword();
	
}

function onKeyFrameFlag_TalismanOfTimeBomb(CQJ7265KA, CQkVocEQ6Lh)
{
	if (!CQJ7265KA) return false;
	local CQaDgynk = sq_GetSkillLevel(CQJ7265KA, SKILL_TALISMANOFTIMEBOMB);
	switch(CQkVocEQ6Lh)
	{
	case 402:	
		return true;
	case 408:	
		if(CQJ7265KA.isMyControlObject())
		{
			local CQ5FFGd2Bp = CQJ7265KA.sq_GetBonusRateWithPassive(SKILL_TALISMANOFTIMEBOMB, STATE_TALISMANOFTIMEBOMB, 0,1.0);
			local CQwpb4XpzJXS = CQJ7265KA.sq_GetBonusRateWithPassive(SKILL_TALISMANOFTIMEBOMB, STATE_TALISMANOFTIMEBOMB, 3,1.0);
			local CQZwBlaUH = CQJ7265KA.sq_GetLevelData(SKILL_TALISMANOFTIMEBOMB, 9, CQaDgynk);								
			local CQzxtWURdi2 = CQJ7265KA.sq_GetLevelData(SKILL_TALISMANOFTIMEBOMB, 2, CQaDgynk);							
			local CQOdBDMF = CQJ7265KA.sq_GetLevelData(SKILL_TALISMANOFTIMEBOMB, 5, CQaDgynk);							
			local CQ8Mt1Au2R = CQJ7265KA.sq_GetLevelData(SKILL_TALISMANOFTIMEBOMB, 6, CQaDgynk);							
			local CQWH9kefvyO4 = CQJ7265KA.sq_GetIntData(SKILL_TALISMANOFTIMEBOMB, 3);										
			
			CQJ7265KA.sq_StartWrite();
			CQJ7265KA.sq_WriteDword(SKILL_TALISMANOFTIMEBOMB);
			CQJ7265KA.sq_WriteDword(CQ5FFGd2Bp);
			CQJ7265KA.sq_WriteDword(CQwpb4XpzJXS);
			CQJ7265KA.sq_WriteDword(CQZwBlaUH);
			CQJ7265KA.sq_WriteDword(CQzxtWURdi2);
			CQJ7265KA.sq_WriteDword(CQOdBDMF);
			CQJ7265KA.sq_WriteDword(CQ8Mt1Au2R);
			CQJ7265KA.sq_WriteDword(CQWH9kefvyO4);
			CQJ7265KA.sq_WriteDword(CQJ7265KA.sq_GetIntData(SKILL_TALISMANOFTIMEBOMB, 2));			
			CQJ7265KA.sq_WriteDword(CQJ7265KA.sq_GetIntData(SKILL_TALISMANOFTIMEBOMB, 13));		
			CQJ7265KA.sq_WriteDword(CQJ7265KA.sq_GetIntData(SKILL_TALISMANOFTIMEBOMB, 14));		
			CQJ7265KA.sq_SendCreatePassiveObjectPacket(24382, 0, 50, 1, 59);
		}
		return true;
	}
	return true;
}


function po_setCustomData_TalismanOfTimeBomb(CQVaOeTBZ, CQYezP2AjdJ)
{
    CQVaOeTBZ.getVar().push_vector(CQYezP2AjdJ.readDword());	
    CQVaOeTBZ.getVar().push_vector(CQYezP2AjdJ.readDword());	
    CQVaOeTBZ.getVar().push_vector(CQYezP2AjdJ.readDword());	
    CQVaOeTBZ.getVar().push_vector(CQYezP2AjdJ.readDword());	
    CQVaOeTBZ.getVar().push_vector(CQYezP2AjdJ.readDword());	
    CQVaOeTBZ.getVar().push_vector(CQYezP2AjdJ.readDword());	
    CQVaOeTBZ.getVar().push_vector(CQYezP2AjdJ.readDword());	
    CQVaOeTBZ.getVar().push_vector(CQYezP2AjdJ.readDword());	
    CQVaOeTBZ.getVar().push_vector(CQYezP2AjdJ.readDword());	
    CQVaOeTBZ.getVar().push_vector(CQYezP2AjdJ.readDword());	

    if(CQVaOeTBZ.isMyControlObject())
        CQVaOeTBZ.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFTIMEBOMB, po_setCustomData_TalismanOfTimeBomb);


function po_setState_TalismanOfTimeBomb(CQScZNDY, CQffwgY87X, CQn14q7Xqlrc)
{
    switch(CQffwgY87X)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQScZNDY, 124);
		sq_SetCurrentAttackInfoFromCustomIndex(CQScZNDY, 83);
		CQScZNDY.getVar("pos").push_vector(CQScZNDY.getXPos());
		CQScZNDY.getVar("pos").push_vector(sq_GetDistancePos(CQScZNDY.getXPos(), CQScZNDY.getDirection(), CQScZNDY.getVar().get_vector(7)));
        break;
    case 11:
		sq_setCurrentAxisPos(CQScZNDY, 2, 0);
        local CQGJQIKrFe5 = CQScZNDY.getCustomAnimation(127);
        local CQhs4Col = CQScZNDY.getVar().get_vector(6) / 100.0;
        CQGJQIKrFe5.setImageRateFromOriginal(CQhs4Col, CQhs4Col);
        CQGJQIKrFe5.setAutoLayerWorkAnimationAddSizeRate(CQhs4Col);
        sq_SetAttackBoundingBoxSizeRate(CQGJQIKrFe5, CQhs4Col, CQhs4Col, CQhs4Col);
        CQScZNDY.setCurrentAnimation(CQGJQIKrFe5);
		sq_SendCreatePassiveObjectPacket(CQScZNDY, 26417, 0, 0, 0, 0, CQScZNDY.getDirection());
		
		sq_SetCurrentAttackInfoFromCustomIndex(CQScZNDY, 87);
		
		local CQprEfv5ak = "passiveobject/changqing_751675335_new/atpriest/animation/attalismanoftimebomb/start/magiccirclestart_magiccirclenormal.ani";
		local CQ3YjU8sfpSV = sq_CreateDrawOnlyObject(CQScZNDY, CQprEfv5ak, ENUM_DRAWLAYER_BOTTOM, true);
		CQ3YjU8sfpSV.getCurrentAnimation().setImageRate(CQhs4Col, CQhs4Col);
		sq_moveWithParent(CQScZNDY, CQ3YjU8sfpSV);
		destroyObjectByVar(CQScZNDY, "backPool");
		CQScZNDY.getVar("backPool").push_obj_vector(CQ3YjU8sfpSV);
		local CQqgGEOqr = "passiveobject/changqing_751675335_new/atpriest/animation/attalismanoftimebomb/start/magiccirclestart_circlelight.ani";
		local CQK3nZQjKhZ = sq_CreateDrawOnlyObject(CQScZNDY, CQqgGEOqr, ENUM_DRAWLAYER_NORMAL, true);
		CQK3nZQjKhZ.getCurrentAnimation().setImageRate(CQhs4Col, CQhs4Col);
		sq_moveWithParent(CQScZNDY, CQK3nZQjKhZ);
		CQScZNDY.getVar("backPool").push_obj_vector(CQK3nZQjKhZ);
        break;
    case 12:
		sq_SetCurrentAttackInfoFromCustomIndex(CQScZNDY, 87);
		CQScZNDY.setTimeEvent(0, CQScZNDY.getVar().get_vector(2), 1, false);
        local CQGJQIKrFe5 = CQScZNDY.getCustomAnimation(128);
        local CQhs4Col = CQScZNDY.getVar().get_vector(6) / 100.0;
        CQGJQIKrFe5.setImageRateFromOriginal(CQhs4Col, CQhs4Col);
        CQGJQIKrFe5.setAutoLayerWorkAnimationAddSizeRate(CQhs4Col);
        sq_SetAttackBoundingBoxSizeRate(CQGJQIKrFe5, CQhs4Col, CQhs4Col, CQhs4Col);
        CQScZNDY.setCurrentAnimation(CQGJQIKrFe5);
		local CQprEfv5ak = "passiveobject/changqing_751675335_new/atpriest/animation/attalismanoftimebomb/loop/magiccirclestandfireback.ani";
		local CQ3YjU8sfpSV = sq_CreateDrawOnlyObject(CQScZNDY, CQprEfv5ak, ENUM_DRAWLAYER_BOTTOM, true);
		CQ3YjU8sfpSV.getCurrentAnimation().setImageRate(CQhs4Col, CQhs4Col);
		sq_moveWithParent(CQScZNDY, CQ3YjU8sfpSV);
		destroyObjectByVar(CQScZNDY, "backPool");
		CQScZNDY.getVar("backPool").push_obj_vector(CQ3YjU8sfpSV);
		
		CQprEfv5ak = "passiveobject/changqing_751675335_new/atpriest/animation/attalismanoftimebomb/loop/magiccirclestandfloor_magiccirclenormal.ani";
		CQ3YjU8sfpSV = sq_CreateDrawOnlyObject(CQScZNDY, CQprEfv5ak, ENUM_DRAWLAYER_BOTTOM, true);
		CQ3YjU8sfpSV.getCurrentAnimation().setImageRate(CQhs4Col, CQhs4Col);
		sq_moveWithParent(CQScZNDY, CQ3YjU8sfpSV);
		CQScZNDY.getVar("backPool").push_obj_vector(CQ3YjU8sfpSV);
		CQprEfv5ak = "passiveobject/changqing_751675335_new/atpriest/animation/attalismanoftimebomb/loop/magiccirclestand_circlelight.ani";
		CQ3YjU8sfpSV = sq_CreateDrawOnlyObject(CQScZNDY, CQprEfv5ak, ENUM_DRAWLAYER_NORMAL, true);
		CQ3YjU8sfpSV.getCurrentAnimation().setImageRate(CQhs4Col, CQhs4Col);
		sq_moveWithParent(CQScZNDY, CQ3YjU8sfpSV);
		CQScZNDY.getVar("backPool").push_obj_vector(CQ3YjU8sfpSV);
        break;
    case 14:
		destroyObjectByVar(CQScZNDY, "backPool");
        local CQGJQIKrFe5 = CQScZNDY.getCustomAnimation(130);
        local CQhs4Col = CQScZNDY.getVar().get_vector(6) / 100.0;
        CQGJQIKrFe5.setImageRateFromOriginal(CQhs4Col, CQhs4Col);
        CQGJQIKrFe5.setAutoLayerWorkAnimationAddSizeRate(CQhs4Col);
        sq_SetAttackBoundingBoxSizeRate(CQGJQIKrFe5, CQhs4Col, CQhs4Col, CQhs4Col);
        CQScZNDY.setCurrentAnimation(CQGJQIKrFe5);

        local CQO5cyyfG = sq_GetCustomAttackInfo(CQScZNDY, 89);
        sq_SetCurrentAttackBonusRate(CQO5cyyfG, CQScZNDY.getVar().get_vector(1));
        sq_SetCurrentAttackInfo(CQScZNDY, CQO5cyyfG);
		sq_flashScreen(CQScZNDY,0, 0, 300, 76, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		local CQ8XXGxBdXv = CQScZNDY.getVar("TalismanObj").get_obj_vector(0);
		CQ8XXGxBdXv = sq_GetCNRDObjectToCollisionObject(CQ8XXGxBdXv);
		if(CQ8XXGxBdXv)
			CQ8XXGxBdXv.sendDestroyPacket(true);
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFTIMEBOMB, po_setState_TalismanOfTimeBomb);


function po_onKeyFrameFlag_TalismanOfTimeBomb(CQWAe46t, CQVuXlJc1w)
{
	local CQYUeWU8YL47 = CQWAe46t.getState();
	switch(CQYUeWU8YL47)
	{
	case 10:
		
		return true;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFTIMEBOMB,po_onKeyFrameFlag_TalismanOfTimeBomb);


function po_onTimeEvent_TalismanOfTimeBomb(CQSk6SfOL, CQf7a1Cehpf, CQnVkkslyH)
{
    switch(CQf7a1Cehpf)
    {
    case 0:
        if(CQSk6SfOL.isMyControlObject())
            CQSk6SfOL.addSetStatePacket(14, null, STATE_PRIORITY_AUTO, false, "");
		
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFTIMEBOMB, po_onTimeEvent_TalismanOfTimeBomb);


function po_onEndCurrentAni_TalismanOfTimeBomb(CQGDJwmZ6hzO)
{
    local CQhomPRam = CQGDJwmZ6hzO.getState();
    switch(CQhomPRam)
    {
    case 14:
        if(CQGDJwmZ6hzO.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQGDJwmZ6hzO);
        break;
    default:
        if(CQGDJwmZ6hzO.isMyControlObject())
            CQGDJwmZ6hzO.addSetStatePacket(CQhomPRam + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFTIMEBOMB, po_onEndCurrentAni_TalismanOfTimeBomb);


function po_procAppend_TalismanOfTimeBomb(CQpq2NSqBNU)
{
    local CQ3lUgr4 = CQpq2NSqBNU.getState();
    switch(CQ3lUgr4)
    {
    case 10:
        local CQqz1qlHEy = CQpq2NSqBNU.getVar("pos").get_vector(0);
        local CQK9is3mfV7M = CQpq2NSqBNU.getVar("pos").get_vector(1);
		local CQTNRCFhe = sq_GetObjectTime(CQpq2NSqBNU);
		local CQsGDftMJWj = 300;
		local CQ6EYn8i = sq_GetUniformVelocity(CQqz1qlHEy, CQK9is3mfV7M, CQTNRCFhe, CQsGDftMJWj);
		sq_setCurrentAxisPos(CQpq2NSqBNU, 0, CQ6EYn8i);
		if(CQTNRCFhe > CQsGDftMJWj && CQpq2NSqBNU.isMyControlObject())
			CQpq2NSqBNU.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFTIMEBOMB, po_procAppend_TalismanOfTimeBomb);


function po_onAttack_TalismanOfTimeBomb(CQewVELbOl, CQXxWZpd4aXl, CQxdV8bSu, CQPMrv9tCk3)
{
	if(!CQXxWZpd4aXl) return 0;
	local CQ9J7oZc = CQewVELbOl.getState();
    switch(CQ9J7oZc)
    {
    case 12:
		if(CQXxWZpd4aXl.isObjectType(33))
		{
			CQXxWZpd4aXl = sq_GetCNRDObjectToCollisionObject(CQXxWZpd4aXl);
			if(CQXxWZpd4aXl.getCollisionObjectIndex() == 26418)			
			{
				CQXxWZpd4aXl.getVar("TalismanObject").clear_obj_vector();
				CQXxWZpd4aXl.getVar("TalismanObject").push_obj_vector(CQewVELbOl);	
				CQewVELbOl.getVar("TalismanObj").clear_obj_vector();
				CQewVELbOl.getVar("TalismanObj").push_obj_vector(CQXxWZpd4aXl);	
			}
		}
        break;
    }
	local CQtsIJwCF1 = "character/atpriest/_3miko/talismanoftimebomb/ap_talismanoftimebomb.nut";
	local CQBrl6jO9hOS = (CQewVELbOl.getVar().get_vector(6)*0.01*200).tointeger();
	if(!CQXxWZpd4aXl.isObjectType(17) || CNSquirrelAppendage.sq_IsAppendAppendage(CQewVELbOl, CQtsIJwCF1)) return 0;
	{
		local CQvYLxMea = CNSquirrelAppendage.sq_AppendAppendage(CQXxWZpd4aXl, CQewVELbOl, SKILL_TALISMANOFTIMEBOMB, false, CQtsIJwCF1, true);				 
		if(CQvYLxMea) 
		{
			CQvYLxMea.getVar("info").clear_vector();
			CQvYLxMea.getVar("info").push_vector(CQewVELbOl.getVar().get_vector(4));	
			CQvYLxMea.getVar("info").push_vector(CQewVELbOl.getVar().get_vector(5));	
			CQvYLxMea.getVar("info").push_vector(CQBrl6jO9hOS);						
			CQvYLxMea.getVar("chr").clear_obj_vector();
			CQvYLxMea.getVar("chr").push_obj_vector(CQewVELbOl.getTopCharacter());	
			
			if(CQewVELbOl.getVar().get_vector(8) != 0 && CQ9J7oZc < 12)
			{
				local CQDRqAA61NJ = CNSquirrelAppendage.sq_AppendAppendage(CQXxWZpd4aXl, CQewVELbOl, SKILL_TALISMANOFTIMEBOMB, false, "character/atpriest/_3miko/talismanoftimebomb/ap_talismanoftimebombhold.nut", true);	
				sq_HoldAndDelayDie(CQXxWZpd4aXl, CQewVELbOl, true, false, false, 0, 0, ENUM_DIRECTION_NEUTRAL, CQDRqAA61NJ);
				CQDRqAA61NJ.getAppendageInfo().setValidTime(CQewVELbOl.getVar().get_vector(9));
			}
		}
	}
	
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFTIMEBOMB, po_onAttack_TalismanOfTimeBomb);
