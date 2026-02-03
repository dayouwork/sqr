
function checkExecutableSkill_Crescent(CQFcymHE)
{
	if (!CQFcymHE) return false;
	local CQ2kl2S = CQFcymHE.sq_IsUseSkill(SKILL_CRESCENT);
	
	if (CQ2kl2S)
	{
		CQFcymHE.sq_AddSetStatePacket(STATE_CRESCENT, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_Crescent(CQlRaU6vXhK)
{
	if (!CQlRaU6vXhK) return false;
	return true;
}

function onSetState_Crescent(CQy6I9wvSJF, CQ8QkHSdhWp, CQWzJ4rS, CQV9mzTW6z)
{
	if(!CQy6I9wvSJF) return;
	local CQYd2t2 = sq_GetSkillLevel(CQy6I9wvSJF, SKILL_CRESCENT);
	local CQSMiDDCB = CQy6I9wvSJF.sq_GetLevelData(SKILL_CRESCENT, 2, CQYd2t2)/100.0;
	CQy6I9wvSJF.getVar("MirageSub").setBool(0, false);
	
	CQy6I9wvSJF.sq_StopMove();
	CQy6I9wvSJF.sq_SetCurrentAnimation(ANI_9_CRESCENT_BODY);		
	CQy6I9wvSJF.sq_SetCurrentAttackInfo(ATK_9_CRESCENT);
	local CQfHR2WOzTm = sq_GetCurrentAttackInfo(CQy6I9wvSJF);
	local CQuaiTzw = sq_GetAttackInfoHitDelayRateDamager(CQfHR2WOzTm);
	sq_SetAttackInfoHitDelayRateDamager(CQfHR2WOzTm, CQuaiTzw*(1.0 + CQSMiDDCB));
	
	CQy6I9wvSJF.sq_SetCurrentAttackBonusRate(CQy6I9wvSJF.sq_GetBonusRateWithPassive(SKILL_CRESCENT, STATE_CRESCENT, 0,1.0));
	
	CQy6I9wvSJF.getVar("MirageInfo").clear_vector();
	CQy6I9wvSJF.getVar("MirageInfo").push_vector(CQy6I9wvSJF.sq_GetBonusRateWithPassive(SKILL_CRESCENT, STATE_CRESCENT, 0,1.0));	
	CQy6I9wvSJF.getVar("MirageInfo").push_vector(CQy6I9wvSJF.sq_GetLevelData(SKILL_CRESCENT, 2, CQYd2t2));						
	CQy6I9wvSJF.getVar("MirageInfo").push_vector(CQy6I9wvSJF.sq_GetBonusRateWithPassive(SKILL_CRESCENT, STATE_CRESCENT, 1,1.0));	
	CQy6I9wvSJF.getVar("MirageInfo").push_vector(CQy6I9wvSJF.sq_GetIntData(SKILL_CRESCENT, 10));									
	CQy6I9wvSJF.getVar("MirageInfo").push_vector(CQy6I9wvSJF.sq_GetIntData(SKILL_CRESCENT, 3));									
	
	DemonicLancerSetStaticSpeed(CQy6I9wvSJF);
	CQy6I9wvSJF.getVar("DemonicLancerDamager").clear_obj_vector();
}

function onEndCurrentAni_Crescent(CQGeReL)
{
	if(!CQGeReL) return;
	if(!CQGeReL.isMyControlObject()) return;
	CQGeReL.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_Crescent(CQhcDApLr, CQpRYNbE3os)
{
	if (!CQhcDApLr) return false;
	local CQ22Vh9k = sq_GetSkillLevel(CQhcDApLr, SKILL_CRESCENT);
	switch(CQpRYNbE3os)
	{
	case 1:
		CQhcDApLr.sq_PlaySound("CRESCENT_STAB");
		if(!CQhcDApLr.isMyControlObject()) break;
		sq_SetMyShake(CQhcDApLr, 10, 1000);
		
		CQhcDApLr.sq_StartWrite();
		CQhcDApLr.sq_WriteDword(SKILL_CRESCENT);
		CQhcDApLr.sq_WriteDword(1);	
		CQhcDApLr.sq_WriteDword(CQhcDApLr.sq_GetBonusRateWithPassive(SKILL_CRESCENT, STATE_CRESCENT, 1,1.0));	
		CQhcDApLr.sq_WriteDword(CQhcDApLr.sq_GetLevelData(SKILL_CRESCENT, 2, CQ22Vh9k));		
		CQhcDApLr.sq_WriteDword(CQhcDApLr.sq_GetIntData(SKILL_CRESCENT, 10));					
		CQhcDApLr.sq_WriteDword(CQhcDApLr.sq_GetIntData(SKILL_CRESCENT, 3));					
		CQhcDApLr.sq_SendCreatePassiveObjectPacket(24384, 0, 0, 0, 0);
		break;
	case 402:
		
		break;
	}
	return true;
}

function onAttack_Crescent(CQmKWQZ3O, CQJI8IEGjyv, CQkWIVhU, CQav7RNgCd)
{
	if(!CQmKWQZ3O) return;
	CQmKWQZ3O.getVar("DemonicLancerDamager").push_obj_vector(CQJI8IEGjyv);
}

function getScrollBasisPos_Crescent(CQ5gIUP)
{
	if (!CQ5gIUP) return;
	
	local CQw3laeuF = sq_GetDistancePos(CQ5gIUP.getXPos(), CQ5gIUP.getDirection(), 300);
	local CQZLLZkvxzf = CQ5gIUP.getXPos();
		
	local CQzOq91N = CQ5gIUP.sq_GetStateTimer();
	CQZLLZkvxzf = sq_GetUniformVelocity(CQZLLZkvxzf, CQw3laeuF, CQzOq91N, 300);

	CQ5gIUP.sq_SetCameraScrollPosition(CQZLLZkvxzf, CQ5gIUP.getYPos(), 0);
	return true;
	
	return false;
}


function onProcCon_Crescent(CQOt3buA1L)
{
	if(!CQOt3buA1L) return;
	ForceUse_DemonicLancerMirage(CQOt3buA1L);	
}



function po_setCustomData_Crescent(CQ8ypoc, CQWnhK69L)
{
	local CQVjp7JXhJN = CQWnhK69L.readDword();			
	if(CQVjp7JXhJN == 0)
	{
		local CQY6gciI = CQWnhK69L.readDword();		
		local CQSCFuYz5o = CQWnhK69L.readDword();			
		
		local CQfSbHV = sq_GetCustomAttackInfo(CQ8ypoc, 39);
		sq_SetCurrentAttackBonusRate(CQfSbHV, CQWnhK69L.readDword());
		local CQuiN4IKV = CQWnhK69L.readDword();
		local CQGmyzqQ = sq_GetAttackInfoHitDelayRateDamager(CQfSbHV);
		sq_SetAttackInfoHitDelayRateDamager(CQfSbHV, CQGmyzqQ + CQuiN4IKV/100.0);
		sq_SetCurrentAttackInfo(CQ8ypoc, CQfSbHV);
		
		CQ8ypoc.getVar().push_vector(CQWnhK69L.readDword());	
		CQ8ypoc.getVar().push_vector(CQuiN4IKV);					
		CQ8ypoc.getVar().push_vector(CQWnhK69L.readDword());	
		CQ8ypoc.getVar().push_vector(CQWnhK69L.readDword());	
		
		local CQhT9WgjGB = CQWnhK69L.readFloat();			
		CQ8ypoc.getVar().setFloat(0, CQhT9WgjGB);				
		if(CQ8ypoc.isMyControlObject())
		{
			local CQp7PDB = sq_GetGlobalIntVector();
			sq_IntVectorClear(CQp7PDB);
			sq_IntVectorPush(CQp7PDB, CQSCFuYz5o);
			CQ8ypoc.addSetStatePacket(10, CQp7PDB, STATE_PRIORITY_AUTO, false, "");
		}
	}
	else if(CQVjp7JXhJN == 1)
	{
		local CQfSbHV = sq_GetCustomAttackInfo(CQ8ypoc, 16);
		sq_SetCurrentAttackBonusRate(CQfSbHV, CQWnhK69L.readDword());
		local CQuiN4IKV = CQWnhK69L.readDword()/100.0;
		local CQGmyzqQ = sq_GetAttackInfoHitDelayRateDamager(CQfSbHV);
		sq_SetAttackInfoHitDelayRateDamager(CQfSbHV, CQGmyzqQ + CQuiN4IKV);
		sq_SetCurrentAttackInfo(CQ8ypoc, CQfSbHV);
		
		local CQTqZAFFOs = CQWnhK69L.readDword();
		CQ8ypoc.sq_SetMaxHitCounterPerObject(CQTqZAFFOs);
		CQ8ypoc.getVar().push_vector(CQWnhK69L.readDword());	
		CQ8ypoc.getVar().push_vector(CQTqZAFFOs);
		
		if(CQ8ypoc.isMyControlObject())
			CQ8ypoc.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_CRESCENT, po_setCustomData_Crescent);


function po_setState_Crescent(CQslwNt, CQ685hxfy, CQeBaQ5B6E1)
{
    switch(CQ685hxfy)
    {
    case 20:
         local CQXG4IEA = CQslwNt.getCustomAnimation(23);
        local CQxHEVncDh = CQslwNt.getVar().get_vector(0) / 100.0;
        CQXG4IEA.setImageRateFromOriginal(CQxHEVncDh, CQxHEVncDh);
        CQXG4IEA.setAutoLayerWorkAnimationAddSizeRate(CQxHEVncDh);
        sq_SetAttackBoundingBoxSizeRate(CQXG4IEA, CQxHEVncDh, CQxHEVncDh, CQxHEVncDh);
        CQslwNt.setCurrentAnimation(CQXG4IEA);
		
		local CQPajfd = CQXG4IEA.getDelaySum(false);
		local CQ9eHUXXE = CQslwNt.getVar().get_vector(1);
		CQslwNt.setTimeEvent(0, CQPajfd/CQ9eHUXXE, CQ9eHUXXE, false);
        CQslwNt.sq_SetMoveParticle( "particle/crescent.ptl", 0.0, 0.0);
		
		if(CQslwNt.isMyControlObject()) sq_flashScreen(CQslwNt,0, 60, 180, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
        break;
    case 10:
        local CQtcUaarMRG = CQslwNt.getTopCharacter();
		if(!CQtcUaarMRG) 
		{
			if(CQslwNt.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQslwNt);
			return;
		}
		DemonicLancerPassiveObjectSetAlpha(CQslwNt, CQeBaQ5B6E1, CQtcUaarMRG, ANI_9_CRESCENT_BODY + 75);
		
		for(local CQBfM5Ul = 0; CQBfM5Ul < CQtcUaarMRG.getVar("GroundSeekerDamager").get_obj_vector_size(); CQBfM5Ul++)
		{
			local CQv1uxM5KV = CQtcUaarMRG.getVar("GroundSeekerDamager").get_obj_vector(CQBfM5Ul);
			CQv1uxM5KV = sq_GetCNRDObjectToCollisionObject(CQv1uxM5KV);
			if(!CQv1uxM5KV) continue;
			sq_AddHitObject(CQslwNt, CQv1uxM5KV);
		}
        break;
    case 11:
		sq_AddDrawOnlyAniFromParent(CQslwNt, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 40);
		if(CQslwNt.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQslwNt);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_CRESCENT, po_setState_Crescent);


function po_onTimeEvent_Crescent(CQDJfyA, CQRsuFrqP, CQUrf3T44Xo)
{
    switch(CQRsuFrqP)
    {
    case 0:
		CQDJfyA.resetHitObjectList();
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_CRESCENT, po_onTimeEvent_Crescent);


function po_onEndCurrentAni_Crescent(CQHYAT2Juz)
{
    local CQjRcrD = CQHYAT2Juz.getState();
    switch(CQjRcrD)
    {
    case 20:
    case 11:
        if(CQHYAT2Juz.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQHYAT2Juz);
        break;
    default:
        if(CQHYAT2Juz.isMyControlObject())
            CQHYAT2Juz.addSetStatePacket(CQjRcrD + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_CRESCENT, po_onEndCurrentAni_Crescent);


function po_onKeyFrameFlag_Crescent(CQE2CSYhT, CQ4KrM71FkK)
{
    local CQQI6jKD = CQE2CSYhT.getState();
	switch(CQQI6jKD)
	{
	case 20:
		if(CQ4KrM71FkK == 413 && CQE2CSYhT.isMyControlObject())
			sq_flashScreen(CQE2CSYhT,0, 60, 240, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 10:
		if(!CQE2CSYhT.isMyControlObject()) break;
		
		
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_CRESCENT);	
		sq_BinaryWriteDword(1);	
		sq_BinaryWriteDword(CQE2CSYhT.getVar().get_vector(0));	
		sq_BinaryWriteDword(CQE2CSYhT.getVar().get_vector(1));					
		sq_BinaryWriteDword(CQE2CSYhT.getVar().get_vector(2));					
		sq_BinaryWriteDword(CQE2CSYhT.getVar().get_vector(3));					
		sq_SendCreatePassiveObjectPacket(CQE2CSYhT, 24384, 0, 0, 0, 0, CQE2CSYhT.getDirection());
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_CRESCENT,po_onKeyFrameFlag_Crescent);


function po_procAppend_Crescent(CQLtswobw2)
{
    
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_CRESCENT, po_procAppend_Crescent);


function po_onAttack_Crescent(CQTb6Ovf1ht, CQshsB8B, CQ64TgOtLM, CQe5JmQ)
{
 local CQXXmsh8y = CQTb6Ovf1ht.getState();
    switch(CQXXmsh8y)
    {
    case 20:
		if(!CQshsB8B.isObjectType(17)) return 0;
		if(!sq_IsFixture(CQshsB8B) && !sq_IsFixture(CQshsB8B) && CQshsB8B.getState() == STATE_DAMAGE)
		{
			local CQxA2XNO5VY = null;
			if(CNSquirrelAppendage.sq_IsAppendAppendage(CQshsB8B, "character/demoniclancer/2_vanguard/crescent/ap_crescent.nut"))
				CQxA2XNO5VY = CNSquirrelAppendage.sq_GetAppendage(CQshsB8B, "character/demoniclancer/2_vanguard/crescent/ap_crescent.nut");
			else
				CQxA2XNO5VY = CNSquirrelAppendage.sq_AppendAppendage(CQshsB8B, CQTb6Ovf1ht, SKILL_CRESCENT, false, "character/demoniclancer/2_vanguard/crescent/ap_crescent.nut", true);
			
			
			if(CQxA2XNO5VY != null) 
			{
				CQshsB8B.setCurrentDirection(sq_GetOppositeDirection(CQTb6Ovf1ht.getDirection()));
				sq_MoveToAppendageForce(CQshsB8B, CQTb6Ovf1ht, CQTb6Ovf1ht, 310, 0, CQshsB8B.getZPos(), 20, true, CQxA2XNO5VY);
			}
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(STATE_CRESCENT, po_onAttack_Crescent);


