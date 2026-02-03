
function checkExecutableSkill_SpiralRush(CQopmvBQeR)
{
	if (!CQopmvBQeR) return false;
	local CQHtfBZoW = CQopmvBQeR.sq_IsUseSkill(SKILL_SPIRALRUSH);
	
	if (CQHtfBZoW)
	{
		CQopmvBQeR.sq_IntVectClear();
		CQopmvBQeR.sq_IntVectPush(CQopmvBQeR.getState() == 6 ? 20:0);
		CQopmvBQeR.sq_AddSetStatePacket(STATE_SPIRALRUSH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SpiralRush(CQ7zWYU)
{
	if (!CQ7zWYU) return false;
	return true;
}

function onSetState_SpiralRush(CQgbu5GM, CQSS9S5Fzq, CQfoOMH, CQyqzjnYd)
{
	if(!CQgbu5GM) return;
	local CQNlZwdBeU = CQgbu5GM.sq_GetVectorData(CQfoOMH, 0);
	CQgbu5GM.setSkillSubState(CQNlZwdBeU);
	local CQb8wOX = sq_GetSkillLevel(CQgbu5GM, SKILL_SPIRALRUSH);

	CQgbu5GM.sq_StopMove();
	switch(CQNlZwdBeU)
	{
	case 0:
		CQgbu5GM.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_SPIRALRUSH][0]);
		break;
	case 1:
		CQgbu5GM.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_SPIRALRUSH][1]);
		CQgbu5GM.getVar("pos").clear_vector();
		CQgbu5GM.getVar("pos").push_vector(CQgbu5GM.getXPos());
		CQgbu5GM.getVar("pos").push_vector(sq_GetDistancePos(CQgbu5GM.getXPos(), CQgbu5GM.getDirection(), CQgbu5GM.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQgbu5GM.getDirection()) ? -280:-200));
		break;
	case 20:
		CQgbu5GM.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_SPIRALRUSH][2]);
		break;
	}
	CQgbu5GM.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_SpiralRush(CQFB5Bsrv)
{
	if(!CQFB5Bsrv) return;
	if(!CQFB5Bsrv.isMyControlObject()) return;
	if(CQFB5Bsrv.getSkillSubState() == 20)
	{
		CQFB5Bsrv.sq_IntVectClear();
		CQFB5Bsrv.sq_IntVectPush(1);
		CQFB5Bsrv.sq_IntVectPush(0);
		CQFB5Bsrv.sq_IntVectPush(0);
		CQFB5Bsrv.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	else
		CQFB5Bsrv.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onProc_SpiralRush(CQgFERm8Oto)
{
	if(!CQgFERm8Oto) return;
	local CQop4mRX = CQgFERm8Oto.getSkillSubState();
	switch(CQop4mRX)
	{
	case 1:
		local CQ2EEsSsu9 = sq_GetCurrentFrameIndex(CQgFERm8Oto);
		local CQmwjXr = CQgFERm8Oto.getVar("pos").get_vector(0);
		local CQJxGdT5q = CQgFERm8Oto.getVar("pos").get_vector(1);
		local CQkdnn2aF7U = sq_GetCurrentAnimation(CQgFERm8Oto);
		local CQaMMpDq = CQkdnn2aF7U.getDelaySum(false);
		local CQ5HuLWjEK = CQgFERm8Oto.sq_GetStateTimer();
		
		local CQwaf88 = sq_GetUniformVelocity(CQmwjXr, CQJxGdT5q, CQ5HuLWjEK, CQaMMpDq);
		if(CQgFERm8Oto.isMovablePos(CQwaf88, CQgFERm8Oto.getYPos()))
			sq_setCurrentAxisPos(CQgFERm8Oto, 0, CQwaf88);
		local CQZryYLoc = (50*sq_SinTable(sq_GetUniformVelocity(0, 90, CQ5HuLWjEK, CQkdnn2aF7U.getDelaySum(0, 2)))).tointeger();
		if(CQ2EEsSsu9 > 2)
			CQZryYLoc = (50*sq_SinTable(sq_GetUniformVelocity(90, 180, CQ5HuLWjEK - CQkdnn2aF7U.getDelaySum(0, 2), CQkdnn2aF7U.getDelaySum(3, 5)))).tointeger();
		sq_setCurrentAxisPos(CQgFERm8Oto, 2, CQZryYLoc);
		break;
	}
}

function onKeyFrameFlag_SpiralRush(CQzYdipnKHh, CQORAHbM)
{
	if (!CQzYdipnKHh) return false;
	local CQ82c59DPi = sq_GetSkillLevel(CQzYdipnKHh, SKILL_SPIRALRUSH);
	local CQYKCxZy5 = CQzYdipnKHh.getSkillSubState();
	switch(CQORAHbM)
	{
	case 409:	
		if(CQzYdipnKHh.isMyControlObject())
		{
			CQzYdipnKHh.sq_StartWrite();
			CQzYdipnKHh.sq_WriteDword(SKILL_SPIRALRUSH);
			CQzYdipnKHh.sq_WriteDword(0);
			CQzYdipnKHh.sq_WriteDword(CQzYdipnKHh.sq_GetBonusRateWithPassive(SKILL_SPIRALRUSH, STATE_SPIRALRUSH, 0,1.0));
			CQzYdipnKHh.sq_WriteDword(CQzYdipnKHh.sq_GetBonusRateWithPassive(SKILL_SPIRALRUSH, STATE_SPIRALRUSH, 1,1.0));
			CQzYdipnKHh.sq_WriteDword(CQzYdipnKHh.sq_GetIntData(SKILL_SPIRALRUSH, 4));		
			CQzYdipnKHh.sq_WriteDword(CQzYdipnKHh.sq_GetIntData(SKILL_SPIRALRUSH, 7));		
			CQzYdipnKHh.sq_WriteFloat(-16.0);		
			CQzYdipnKHh.sq_SendCreatePassiveObjectPacket(24384, 0, 58, 0, 98);
		}
		break;
	case 404:	
		if(CQzYdipnKHh.isMyControlObject())
		{
			CQzYdipnKHh.sq_StartWrite();
			CQzYdipnKHh.sq_WriteDword(SKILL_SPIRALRUSH);
			CQzYdipnKHh.sq_WriteDword(0);
			CQzYdipnKHh.sq_WriteDword(CQzYdipnKHh.sq_GetBonusRateWithPassive(SKILL_SPIRALRUSH, STATE_SPIRALRUSH, 0,1.0));
			CQzYdipnKHh.sq_WriteDword(CQzYdipnKHh.sq_GetBonusRateWithPassive(SKILL_SPIRALRUSH, STATE_SPIRALRUSH, 1,1.0));
			CQzYdipnKHh.sq_WriteDword(CQzYdipnKHh.sq_GetIntData(SKILL_SPIRALRUSH, 4));		
			CQzYdipnKHh.sq_WriteDword(CQzYdipnKHh.sq_GetIntData(SKILL_SPIRALRUSH, 7));		
			CQzYdipnKHh.sq_WriteFloat(CQYKCxZy5 > 19 ? -45.0:-16.0);		
			CQzYdipnKHh.sq_SendCreatePassiveObjectPacket(24384, 0, 82, 0, 72);
		}
		break;
	}
	return true;
}


function po_setCustomData_SpiralRush(CQSIetQfUfQ, CQfW6NhV)
{
	local CQuvshNPlV = CQSIetQfUfQ.getTopCharacter();
	CQuvshNPlV = sq_GetCNRDObjectToCharacter(CQuvshNPlV);
	if(!CQuvshNPlV) 
	{
		if(CQSIetQfUfQ.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQSIetQfUfQ);
		return;
	}
	local CQMg6qP = CQfW6NhV.readDword();			
	local CQn3sIe7d = CQfW6NhV.readDword();			
	local CQGLkCkZwZT = CQfW6NhV.readDword();			
	local CQhZJfHe = sq_GetCustomAttackInfo(CQSIetQfUfQ, 115);	
	sq_SetCurrentAttackBonusRate(CQhZJfHe, CQn3sIe7d);
	sq_SetCurrentAttackInfo(CQSIetQfUfQ, CQhZJfHe);
	CQhZJfHe = sq_GetCustomAttackInfo(CQSIetQfUfQ, 114);			
	sq_SetCurrentAttackBonusRate(CQhZJfHe, CQn3sIe7d);
	CQhZJfHe = sq_GetCustomAttackInfo(CQSIetQfUfQ, 113);			
	sq_SetCurrentAttackBonusRate(CQhZJfHe, CQGLkCkZwZT);
	CQhZJfHe = sq_GetCustomAttackInfo(CQSIetQfUfQ, 112);			
	sq_SetCurrentAttackBonusRate(CQhZJfHe, CQGLkCkZwZT);

	CQSIetQfUfQ.getVar().push_vector(CQfW6NhV.readDword());	
	CQSIetQfUfQ.getVar().push_vector(CQfW6NhV.readDword());	
	
	local CQpPmUuTYw = sq_GetIntData(CQuvshNPlV, SKILL_ENCROACH, 0)*0.001;			
	CQSIetQfUfQ.getVar("encroach10").setInt(0, (CQn3sIe7d*CQpPmUuTYw).tointeger());		
	CQSIetQfUfQ.getVar("encroach11").setInt(0, (CQn3sIe7d*CQpPmUuTYw).tointeger());		
	CQSIetQfUfQ.getVar("encroach12").setInt(0, (CQGLkCkZwZT*CQpPmUuTYw).tointeger());		
	
	local CQA69IqkC = CQfW6NhV.readFloat();
	
	CQSIetQfUfQ.getVar().setFloat(0, CQA69IqkC);
	CQSIetQfUfQ.setCustomRotate(true, sq_ToRadian(40.0 + CQA69IqkC));
		
	if(CQSIetQfUfQ.isMyControlObject())	
		CQSIetQfUfQ.addSetStatePacket(CQMg6qP == 0 ? 10:20, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SPIRALRUSH, po_setCustomData_SpiralRush);


function po_setState_SpiralRush(CQzLqquE, CQKkR9Jqyq5, CQT6ivi3)
{
	local CQsCRofHmg = CQzLqquE.getTopCharacter();
	CQsCRofHmg = sq_GetCNRDObjectToCharacter(CQsCRofHmg);
	if(!CQsCRofHmg) 
	{
		if(CQzLqquE.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQzLqquE);
		return;
	}
	local CQ6SDKC = CQzLqquE.getVar().getFloat(0);
	local CQeiY6Ig8 = {
		[-16.0] = [ANI_9_DARKLANCERWEAPON_BODY, ANI_9_DARKLANCERWEAPON_BODY1],
		[-45.0] = [ANI_9_DARKLANCERWEAPON45_BODY2, ANI_9_DARKLANCERWEAPON45_BODY1],
		[0.0] = [ANI_9_DARKLANCERWEAPONSTRIGHT_BODY, ANI_9_DARKLANCERWEAPONSTRIGHT_BODY],
		[-10.0] = [ANI_9_DARKLANCERWEAPON45_BODY3, ANI_9_DARKLANCERWEAPON45_BODY3]
	};
    switch(CQKkR9Jqyq5)
    {
    case 10:	
		local CQXmVcqMEfL = ANI_9_DARKLANCERWEAPON_BODY;	
		if(CQeiY6Ig8.rawin(CQ6SDKC))
			CQXmVcqMEfL = CQeiY6Ig8[CQ6SDKC][0];
		local CQxTWygD = sq_GetCustomAni(CQsCRofHmg, CQXmVcqMEfL);
		sq_Rewind(CQxTWygD);
		sq_ClearAttackBox(CQxTWygD);		
		sq_AddAttackBox(CQxTWygD, -122, -30, -103, 183, 60, 210);
		CQzLqquE.setCurrentAnimation(CQxTWygD);
		CQzLqquE.sq_SetMoveParticle("particle/stright.ptl", 0.0, CQzLqquE.getVar().getFloat(0));
		sq_SetSpeedToMoveParticle(CQzLqquE, 0, 2500);
		
		local CQP78GBveC = sq_AddDrawOnlyAniFromParent(CQzLqquE, "passiveobject/changqing_751675335_new/demoniclancer/animation/spiralrush/speartwistdarklightning.ani", 0, 0, 0);
		sq_moveWithParent(CQzLqquE, CQP78GBveC);
		CQP78GBveC.setCustomRotate(true, sq_ToRadian(CQ6SDKC));
		destroyObjectByVar(CQzLqquE, "Pool");
		CQzLqquE.getVar("Pool").push_obj_vector(CQP78GBveC);
        break;
    case 11:
		CQzLqquE.sq_RemoveMoveParticle();
		local CQXmVcqMEfL = ANI_9_DARKLANCERWEAPON_BODY;	
		if(CQeiY6Ig8.rawin(CQ6SDKC))
			CQXmVcqMEfL = CQeiY6Ig8[CQ6SDKC][1];
		local CQxTWygD = sq_GetCustomAni(CQsCRofHmg, CQXmVcqMEfL);
		sq_Rewind(CQxTWygD);
		sq_ClearAttackBox(CQxTWygD);		
		sq_AddAttackBox(CQxTWygD, -122, -30, -103, 183, 60, 210);
		CQzLqquE.setCurrentAnimation(CQxTWygD);
		
		local CQDoIW3W = "passiveobject/changqing_751675335_new/demoniclancer/animation/spiralrush/speartwistdarklightning.ani";
		if(CQzLqquE.getZPos() == 0)
			CQDoIW3W = "passiveobject/changqing_751675335_new/demoniclancer/animation/spiralrush/darktwistfloor_04.ani";
		local CQP78GBveC = sq_AddDrawOnlyAniFromParent(CQzLqquE, CQDoIW3W, 0, 0, 0);
		sq_moveWithParent(CQzLqquE, CQP78GBveC);
		CQP78GBveC.setCustomRotate(true, sq_ToRadian(CQ6SDKC));
		destroyObjectByVar(CQzLqquE, "Pool");
		CQzLqquE.getVar("Pool").push_obj_vector(CQP78GBveC);
		
		CQzLqquE.getVar("hit").setBool(0, false);	
		CQzLqquE.getVar("hit").setBool(1, false);	
		CQzLqquE.setTimeEvent(0, 60, CQzLqquE.getVar().get_vector(0), true);
        break;
    case 12:
		destroyObjectByVar(CQzLqquE, "Pool");
		CQzLqquE.stopTimeEvent(0);
		CQzLqquE.sq_RemoveMoveParticle();
		local CQilL1t = sq_GetVectorData(CQT6ivi3, 0);
		local CQ18qkzOC = sq_GetVectorData(CQT6ivi3, 1);
		local CQxTWygD = CQzLqquE.getCustomAnimation(CQilL1t);
		local CQGMpPE6 = CQzLqquE.getVar().get_vector(1) / 100.0;
		CQxTWygD.setImageRateFromOriginal(CQGMpPE6, CQGMpPE6);
		CQxTWygD.setAutoLayerWorkAnimationAddSizeRate(CQGMpPE6);
		sq_SetAttackBoundingBoxSizeRate(CQxTWygD, CQGMpPE6, CQGMpPE6, CQGMpPE6);
		 CQzLqquE.setCurrentAnimation(CQxTWygD);
		sq_SetCurrentAttackInfoFromCustomIndex(CQzLqquE, CQ18qkzOC);
		
		CNSquirrelAppendage.sq_RemoveAppendage(CQsCRofHmg, "character/demoniclancer/4_darklancer/spiralrush/ap_spiralrush.nut");
		
		if(CQzLqquE.isMyControlObject())
			sq_SetMyShake(CQzLqquE, 6, 240);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SPIRALRUSH, po_setState_SpiralRush);


function po_onEndCurrentAni_SpiralRush(CQhH3NnL9)
{
    local CQpapgdEwgo = CQhH3NnL9.getState();
    switch(CQpapgdEwgo)
    {
    case 12:
        if(CQhH3NnL9.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQhH3NnL9);
        break;
    default:
        if(CQhH3NnL9.isMyControlObject())
            CQhH3NnL9.addSetStatePacket(CQpapgdEwgo + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SPIRALRUSH, po_onEndCurrentAni_SpiralRush);


function po_procAppend_SpiralRush(CQ3egqXk)
{
    local CQqcFIa3cF = CQ3egqXk.getState();
    switch(CQqcFIa3cF)
    {
    case 10:
        if(CQ3egqXk.getZPos() == 0 && CQ3egqXk.isMyControlObject())
			CQ3egqXk.addSetStatePacket(CQqcFIa3cF + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SPIRALRUSH, po_procAppend_SpiralRush);


function po_onAttack_SpiralRush(CQKfbCU, CQT1NfMUg, CQsJyUAgtCU, CQ6s9EeN)
{
	local CQertZTuUr = CQKfbCU.getState();
	onAttack_AddEncroach_2(CQKfbCU, CQT1NfMUg, CQsJyUAgtCU, CQ6s9EeN, CQKfbCU.getVar("encroach" + CQertZTuUr.tostring()).getInt(0));	
    
    switch(CQertZTuUr)
    {
    case 10:
		 if(CQKfbCU.isMyControlObject())
			CQKfbCU.addSetStatePacket(CQertZTuUr + 1, null, STATE_PRIORITY_AUTO, false, "");
		if(!CQT1NfMUg.isObjectType(17)) break;
		if(CNSquirrelAppendage.sq_IsAppendAppendage(CQT1NfMUg, "character/demoniclancer/4_darklancer/encroach/ap_encroath.nut"))
		{
			if(!CQKfbCU.getVar("damager").is_obj_vector(CQT1NfMUg))
				CQKfbCU.getVar("damager").push_obj_vector(CQT1NfMUg);
		}
        break;
    case 11:
		CQKfbCU.getVar("hit").setBool(0, true);	
		if(!CQT1NfMUg.isObjectType(17)) break;
		if(CNSquirrelAppendage.sq_IsAppendAppendage(CQT1NfMUg, "character/demoniclancer/4_darklancer/encroach/ap_encroath.nut"))
		{
			if(!CQKfbCU.getVar("hit").getBool(1))
			{
				CQKfbCU.getVar("hit").setBool(1, true);	
				local CQXY982 = "passiveobject/changqing_751675335_new/demoniclancer/animation/spiralrush/speartwistsmoke.ani";
				if(CQKfbCU.getZPos() == 0)
					CQXY982 = "passiveobject/changqing_751675335_new/demoniclancer/animation/spiralrush/smoketwistfloor_04.ani";
				local CQxRPvDdl = sq_AddDrawOnlyAniFromParent(CQKfbCU, CQXY982, 0, 0, 0);
				sq_moveWithParent(CQKfbCU, CQxRPvDdl);
				CQxRPvDdl.setCustomRotate(true, sq_ToRadian(CQKfbCU.getVar().getFloat(0)));
				destroyObjectByVar(CQKfbCU, "Pool");
				CQKfbCU.getVar("Pool").push_obj_vector(CQxRPvDdl);
				
				
				local CQP2xoYApwh = CQKfbCU.getParent();
				local CQBLZJ7W = "character/demoniclancer/4_darklancer/spiralrush/ap_spiralrush.nut";
				
				local CQvOw6K = CNSquirrelAppendage.sq_AppendAppendage(CQP2xoYApwh, CQKfbCU, SKILL_SPIRALRUSH, false,CQBLZJ7W , false);

				local CQDt5coXH = CQKfbCU.getCurrentAnimation();
				local CQRyayvIfHQ = sq_GetAttackBoundRect(CQDt5coXH);
				local CQin4G8z = sq_GetBoundingBoxXSize(CQRyayvIfHQ);
				local CQ1jE4I53u = CQin4G8z;
				
				if(CQvOw6K)
				{
					CNSquirrelAppendage.sq_Append(CQvOw6K, CQKfbCU, CQKfbCU);
				
					local CQU5jlQ = CQvOw6K.sq_getAuraMaster("SPIRALRUSH");
					if(!CQU5jlQ)
						CQU5jlQ = CQvOw6K.sq_AddAuraMaster("SPIRALRUSH",CQP2xoYApwh, CQKfbCU, 1200, 18, 5, 0);
				
					CQU5jlQ.setAttractionInfo(300, 300, CQ1jE4I53u.tointeger(), 100);
				}
				
			}
			if(!CQKfbCU.getVar("damager").is_obj_vector(CQT1NfMUg))
				CQKfbCU.getVar("damager").push_obj_vector(CQT1NfMUg);
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SPIRALRUSH, po_onAttack_SpiralRush);
