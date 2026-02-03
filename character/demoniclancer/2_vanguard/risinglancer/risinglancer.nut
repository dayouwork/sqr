
function checkExecutableSkill_RisingLancer(CQnjtDly3JQ)
{
	if (!CQnjtDly3JQ) return false;
	return false;
	local CQG5913c = CQnjtDly3JQ.sq_IsUseSkill(SKILL_RISINGLANCER);
	
	if (CQG5913c)
	{
		CQnjtDly3JQ.sq_AddSetStatePacket(STATE_RISINGLANCER, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_RisingLancer(CQhXtkFVXi)
{
	if (!CQhXtkFVXi) return false;
	return true;
}

function onSetState_RisingLancer(CQqA9ev, CQKuOP8eiRI, CQTUzNZ7, CQskZgEZQV)
{
	if(!CQqA9ev) return;
	local CQ66wqn = sq_GetSkillLevel(CQqA9ev, SKILL_RISINGLANCER);
	CQqA9ev.getVar("MirageSub").setBool(0, false);
	
	CQqA9ev.sq_StopMove();
	CQqA9ev.sq_ZStop();
	CQqA9ev.sq_PlaySound("DL_RISINGLANCER_01");
	CQqA9ev.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_RISINGLANCER][0]);
	sq_AddDrawOnlyAniFromParent(CQqA9ev, "character/demoniclancer/effect/animation/risinglancer/jumpsmoke.ani", -90, 0, 0);
	
	CQqA9ev.sq_SetStaticMoveInfo(0, 130, 130, true);
	CQqA9ev.sq_SetMoveDirection(CQqA9ev.getDirection(), ENUM_DIRECTION_NEUTRAL);
	
	local CQeC5IdTc = sq_GetLevelData(CQqA9ev, SKILL_MIRAGESTREAM, 2, sq_GetSkillLevel(CQqA9ev, SKILL_MIRAGESTREAM))*0.001;
	local CQXDQCP4sXr = CQqA9ev.sq_GetBonusRateWithPassive(SKILL_RISINGLANCER, STATE_RISINGLANCER, 0,1.0 + CQeC5IdTc);
	
	CQqA9ev.getVar("MirageInfo").clear_vector();
	CQqA9ev.getVar("MirageInfo").push_vector(CQXDQCP4sXr);
	CQqA9ev.getVar("MirageInfo").push_vector(CQqA9ev.sq_GetLevelData(SKILL_RISINGLANCER, 1, CQ66wqn));
	CQqA9ev.getVar("MirageInfo").push_vector(CQqA9ev.sq_GetLevelData(SKILL_RISINGLANCER, 2, CQ66wqn));
	CQqA9ev.getVar("MirageInfo").push_vector(0);
	DemonicLancerSetStaticSpeed(CQqA9ev);
	CQqA9ev.getVar("DemonicLancerDamagers").clear_obj_vector();
}

function onProcCon_RisingLancer(CQxo4fwJ)
{
	if(!CQxo4fwJ) return;
	
	ForceUse_DemonicLancerMirage(CQxo4fwJ);	
}

function onEndCurrentAni_RisingLancer(CQPqEUjmWw)
{
	if(!CQPqEUjmWw) return;
	if(!CQPqEUjmWw.isMyControlObject()) return;
	CQPqEUjmWw.sq_IntVectClear();
	CQPqEUjmWw.sq_IntVectPush(1);
	CQPqEUjmWw.sq_IntVectPush(0);
	CQPqEUjmWw.sq_IntVectPush(0);
	CQPqEUjmWw.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
}

function onProc_RisingLancer(CQ9ljEM)
{
	if(!CQ9ljEM) return;
	local CQt8GZAHn = sq_GetCurrentFrameIndex(CQ9ljEM);
	local CQB9n9eiApx = CQ9ljEM.sq_GetCurrentAni();
	local CQvNMv6b = CQ9ljEM.sq_GetStateTimer();
	local CQDGuoJMoh = CQB9n9eiApx.getDelaySum(0, 7);
	
	if(CQt8GZAHn <= 7)
	{
		local CQREMJi = sq_GetAccel(0, 150, CQvNMv6b, CQDGuoJMoh, true);
		sq_setCurrentAxisPos(CQ9ljEM, 2, CQREMJi);
	}
}

function onKeyFrameFlag_RisingLancer(CQiwy6Ytz, CQ1xdc7dHf8)
{
	if (!CQiwy6Ytz) return false;
	local CQUdAyKV = sq_GetSkillLevel(CQiwy6Ytz, SKILL_RISINGLANCER);
	switch(CQ1xdc7dHf8)
	{
	case 0:
		CQiwy6Ytz.sq_PlaySound("DL_RISINGLANCER_02");
		sq_AddDrawOnlyAniFromParent(CQiwy6Ytz, "character/demoniclancer/effect/animation/risinglancer/lance_lightning.ani", 0 , -1,0);
		if(CQiwy6Ytz.isMyControlObject())
		{
			local CQHMcGmOIV = sq_GetLevelData(CQiwy6Ytz, SKILL_MIRAGESTREAM, 2, sq_GetSkillLevel(CQiwy6Ytz, SKILL_MIRAGESTREAM))*0.001;
			sq_SetMyShake(CQiwy6Ytz, 7, 140);
			
			CQiwy6Ytz.sq_StartWrite();
			CQiwy6Ytz.sq_WriteDword(SKILL_RISINGLANCER);
			CQiwy6Ytz.sq_WriteDword(1);	
			CQiwy6Ytz.sq_WriteDword(CQiwy6Ytz.sq_GetBonusRateWithPassive(SKILL_RISINGLANCER, STATE_RISINGLANCER, 0,1.0 + CQHMcGmOIV));
			CQiwy6Ytz.sq_WriteDword(CQiwy6Ytz.sq_GetLevelData(SKILL_RISINGLANCER, 1, CQUdAyKV));
			CQiwy6Ytz.sq_WriteDword(CQiwy6Ytz.sq_GetLevelData(SKILL_RISINGLANCER, 2, CQUdAyKV));
			CQiwy6Ytz.sq_SendCreatePassiveObjectPacket(24384, 0, 70, 0, 30);
			
		}
		return true;
	case 406:
		sq_AddDrawOnlyAniFromParent(CQiwy6Ytz, "character/demoniclancer/effect/animation/risinglancer/casting_02.ani", 0 ,0 ,0);
		CQiwy6Ytz.sq_StopMove();
		return true;
	case 402:
		if(sq_GetSkillLevel(CQiwy6Ytz, SKILL_FORMLESSSPEARMAN) > 0 && CQiwy6Ytz.isMyControlObject())
		{
			local CQjHC4R = (CQiwy6Ytz.getVar("MirageInfo").get_vector(0)*CQiwy6Ytz.sq_GetLevelData(SKILL_FORMLESSSPEARMAN, 0, sq_GetSkillLevel(CQiwy6Ytz, SKILL_FORMLESSSPEARMAN))*0.01).tointeger();
				
			CQiwy6Ytz.sq_StartWrite();
			CQiwy6Ytz.sq_WriteDword(SKILL_RISINGLANCER);
			CQiwy6Ytz.sq_WriteDword(0);
			CQiwy6Ytz.sq_WriteDword(0);
			CQiwy6Ytz.sq_WriteDword(0);
			CQiwy6Ytz.sq_WriteDword(CQjHC4R);		
			CQiwy6Ytz.sq_WriteDword(CQiwy6Ytz.getVar("MirageInfo").get_vector(1));	
			CQiwy6Ytz.sq_WriteDword(CQiwy6Ytz.getVar("MirageInfo").get_vector(2));		
			CQiwy6Ytz.sq_WriteDword(1);			
			CQiwy6Ytz.sq_WriteFloat(CQiwy6Ytz.getVar("DemonicLancerSpeedRate").getFloat(0)); 	
			sq_SendCreatePassiveObjectPacketPos(CQiwy6Ytz, 24384, 0, CQiwy6Ytz.getXPos(), CQiwy6Ytz.getYPos() -1, CQiwy6Ytz.getZPos());
		}
		return true;
	}
	return true;
}

function onProcCon_RisingLancer(CQQselV7vrv)
{
	if(!CQQselV7vrv) return;
	
	ForceUse_DemonicLancerMirage(CQQselV7vrv);	
	return;
}



function po_setCustomData_RisingLancer(CQLr6WOL, CQlYeDQwjl)
{
	local CQIR61h = CQlYeDQwjl.readDword();			
	if(CQIR61h == 1)	
	{
		local CQ72skF37 = sq_GetCustomAttackInfo(CQLr6WOL, 11);
		sq_SetCurrentAttackBonusRate(CQ72skF37, CQlYeDQwjl.readDword());
		sq_SetCurrentAttackInfo(CQLr6WOL, CQ72skF37);
		
		CQLr6WOL.getVar().push_vector(CQlYeDQwjl.readDword());
		CQLr6WOL.getVar().push_vector(CQlYeDQwjl.readDword());
		
		if(CQLr6WOL.isMyControlObject())
			CQLr6WOL.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQIR61h == 0)
	{
		local CQrKkwtEqkf = CQlYeDQwjl.readDword();		
		local CQCIJPzm = CQlYeDQwjl.readDword();			
		CQLr6WOL.getVar().push_vector(CQlYeDQwjl.readDword());
		CQLr6WOL.getVar().push_vector(CQlYeDQwjl.readDword());
		CQLr6WOL.getVar().push_vector(CQlYeDQwjl.readDword());
		CQLr6WOL.getVar().push_vector(CQlYeDQwjl.readDword());
		CQLr6WOL.getVar("pos").push_vector(CQLr6WOL.getZPos());
		
		local CQcWmN43x1 = CQlYeDQwjl.readFloat();			
		CQLr6WOL.getVar().setFloat(0, CQcWmN43x1);				
		if(CQLr6WOL.isMyControlObject())
		{
			local CQAv2gG = sq_GetGlobalIntVector();
			sq_IntVectorClear(CQAv2gG);
			sq_IntVectorPush(CQAv2gG, CQCIJPzm);
			CQLr6WOL.addSetStatePacket(10, CQAv2gG, STATE_PRIORITY_AUTO, false, "");
		}
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_RISINGLANCER, po_setCustomData_RisingLancer);


function po_setState_RisingLancer(CQdbiqyiR, CQyh1IxgWNN, CQN4iCXN)
{
    switch(CQyh1IxgWNN)
    {
    case 20:
		setCurrentAnimationFromCutomIndex(CQdbiqyiR, 16);
		CQdbiqyiR.sq_SetMoveParticle("particle/stright.ptl", 0.0, -40.0);
		sq_SetSpeedToMoveParticle(CQdbiqyiR, 0, 2200);
        break;
    case 21:
        CQdbiqyiR.sq_RemoveMoveParticle();
		CQdbiqyiR.setTimeEvent(0, CQdbiqyiR.getVar().get_vector(0), 1, false);
		local CQbZRfaSby = CQdbiqyiR.getTopCharacter();
		if(!CQbZRfaSby) 
		{
			if(CQdbiqyiR.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQdbiqyiR);
			return;
		}
		local CQFPDnU = sq_GetCustomAni(CQbZRfaSby, ANI_9_RISINGLANCERPICKEDWEAPON);
		CQdbiqyiR.setCurrentAnimation(CQFPDnU);
		sq_AddDrawOnlyAniFromParent(CQdbiqyiR, "character/demoniclancer/effect/animation/risinglancer/landeff_a_03.ani", 0 , -1,0);
		
		local CQguYEf95 = sq_CreateDrawOnlyObject(CQdbiqyiR, "character/demoniclancer/effect/animation/risinglancer/floorstart_07.ani", 2, true);
		destroyObjectByVar(CQdbiqyiR, "Pool");
		CQdbiqyiR.getVar("Pool").push_obj_vector(CQguYEf95);
        break;
    case 22:
        local CQFPDnU = sq_CreateAnimation("", "character/demoniclancer/effect/animation/risinglancer/disappeareff.ani");
		CQdbiqyiR.setCurrentAnimation(CQFPDnU);
		destroyObjectByVar(CQdbiqyiR, "Pool");
		
        break;
    case 10:
		local CQbZRfaSby = CQdbiqyiR.getTopCharacter();
		if(!CQbZRfaSby) 
		{
			if(CQdbiqyiR.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQdbiqyiR);
			break;
		}
		DemonicLancerPassiveObjectSetAlpha(CQdbiqyiR, CQN4iCXN, CQbZRfaSby, ANI_9_RISINGLANCERBODY + 75);
        break;
    case 11:
		if(CQdbiqyiR.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQdbiqyiR);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_RISINGLANCER, po_setState_RisingLancer);


function po_onKeyFrameFlag_RisingLancer(CQU68vkxQ, CQHCWo16GaE)
{
	switch(CQHCWo16GaE)
	{
	case 0:
		sq_AddDrawOnlyAniFromParent(CQU68vkxQ, "character/demoniclancer/effect/animation/risinglancer/lance_lightning.ani", 0 , -1,0);
		if(CQU68vkxQ.isMyControlObject())
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_RISINGLANCER);
			sq_BinaryWriteDword(1);	
			sq_BinaryWriteDword(CQU68vkxQ.getVar().get_vector(0));
			sq_BinaryWriteDword(CQU68vkxQ.getVar().get_vector(1));
			sq_BinaryWriteDword(CQU68vkxQ.getVar().get_vector(2));
			sq_SendCreatePassiveObjectPacket(CQU68vkxQ, 24384, 0, 70, 0, 30, CQU68vkxQ.getDirection());
		}
		break;
	case 406:
		sq_AddDrawOnlyAniFromParent(CQU68vkxQ, "character/demoniclancer/effect/animation/risinglancer/casting_02.ani", 0 ,0 ,0);
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_RISINGLANCER,po_onKeyFrameFlag_RisingLancer);


function po_onTimeEvent_RisingLancer(CQ4S7JSI, CQQiI6r, CQLmlcl52)
{
    switch(CQQiI6r)
    {
    case 0:
        if(CQ4S7JSI.isMyControlObject())
            CQ4S7JSI.addSetStatePacket(22, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_RISINGLANCER, po_onTimeEvent_RisingLancer);


function po_onEndCurrentAni_RisingLancer(CQlTLy3Kv1Z)
{
    local CQI7QGoE = CQlTLy3Kv1Z.getState();
    switch(CQI7QGoE)
    {
    case 11:
    case 22:
        if(CQlTLy3Kv1Z.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQlTLy3Kv1Z);
        break;
    default:
        if(CQlTLy3Kv1Z.isMyControlObject())
            CQlTLy3Kv1Z.addSetStatePacket(CQI7QGoE + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_RISINGLANCER, po_onEndCurrentAni_RisingLancer);


function po_procAppend_RisingLancer(CQ7V33vjhi)
{
    local CQrDpl8 = CQ7V33vjhi.getState();
    switch(CQrDpl8)
    {
	case 10:
		local CQCo3WLG6 = CQ7V33vjhi.getCurrentAnimation();
		local CQcppSpnmtI = CQCo3WLG6.GetCurrentFrameIndex();
		local CQAQg1bR = CQCo3WLG6.getCurrentTime();
		local CQdxFkBNzx = CQCo3WLG6.getDelaySum(0, 7);
		
		if(CQcppSpnmtI <= 7)
		{
			local CQydbwO = sq_GetAccel(CQ7V33vjhi.getVar("pos").get_vector(0), 150, CQAQg1bR, CQdxFkBNzx, true);
			sq_setCurrentAxisPos(CQ7V33vjhi, 2, CQydbwO);
		}
		break;
    case 20:
        if(CQ7V33vjhi.getZPos() == 0 && CQ7V33vjhi.isMyControlObject())
			CQ7V33vjhi.addSetStatePacket(21, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_RISINGLANCER, po_procAppend_RisingLancer);


function po_onAttack_RisingLancer(CQNMNPwYf, CQbHyBj9rle, CQFaBgMA, CQgetqArvK)
{
	local CQoc9sx = CQNMNPwYf.getState();
    switch(CQoc9sx)
    {
    case 20:
		if(!CQbHyBj9rle.isObjectType(17)) return 0;
		local CQ2fPC5Xj = CNSquirrelAppendage.sq_AppendAppendage(CQbHyBj9rle, CQNMNPwYf, SKILL_RISINGLANCER, false, "character/demoniclancer/2_vanguard/risinglancer/ap_risinglancer.nut", true);				 
		if(CQ2fPC5Xj) 
		{
			sq_HoldAndDelayDie(CQbHyBj9rle, CQNMNPwYf, true, true, true, 100, 100, ENUM_DIRECTION_NEUTRAL , CQ2fPC5Xj);
			CQ2fPC5Xj.getAppendageInfo().setValidTime(CQNMNPwYf.getVar().get_vector((CQbHyBj9rle.getState() == STATE_DOWN && CQbHyBj9rle.getZPos() > 0) ? 0:1));
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(STATE_RISINGLANCER, po_onAttack_RisingLancer);
