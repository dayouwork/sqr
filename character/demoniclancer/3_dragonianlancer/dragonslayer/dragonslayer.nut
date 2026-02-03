
function checkExecutableSkill_DragonSlayer(CQU1zyD)
{
	if (!CQU1zyD) return false;
	local CQHJZFWcI = CQU1zyD.sq_IsUseSkill(SKILL_DRAGONSLAYER);
	
	if (CQHJZFWcI)
	{
		CQU1zyD.sq_IntVectClear();
		CQU1zyD.sq_IntVectPush(0);
		CQU1zyD.sq_AddSetStatePacket(STATE_DRAGONSLAYER, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DragonSlayer(CQjsQ3l73pO)
{
	if (!CQjsQ3l73pO) return false;
	return true;
}

function onSetState_DragonSlayer(CQErLl3Z, CQ4YQrFeZn, CQQv4St, CQLgE184S)
{
	if(!CQErLl3Z) return;
	local CQl3hjLa7Yr = CQErLl3Z.sq_GetVectorData(CQQv4St, 0);
	CQErLl3Z.setSkillSubState(CQl3hjLa7Yr);
	local CQILGwpq = sq_GetSkillLevel(CQErLl3Z, SKILL_DRAGONSLAYER);

	CQErLl3Z.sq_StopMove();
	CQErLl3Z.sq_ZStop();
	
	local CQ7OnPnhN8 = CQErLl3Z.getObjectManager();
	local CQrtMBd = CQ7OnPnhN8.getFieldXPos(CQErLl3Z.getDirection() == 0 ? 400:400, ENUM_DRAWLAYER_NORMAL);
	local CQCbngXoa = CQ7OnPnhN8.getFieldYPos(450, 0, ENUM_DRAWLAYER_NORMAL);
	local CQcjNmwbR6x = CQ7OnPnhN8.getFieldZPos(350, CQCbngXoa, ENUM_DRAWLAYER_NORMAL);
	
	switch(CQl3hjLa7Yr)
	{
	case 0:
		CQErLl3Z.sq_PlaySound("DRAGON_SLAYER_START");
		
		CQErLl3Z.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DRAGONSLAYER][0]);
		CQErLl3Z.sq_SetCurrentAttackInfo(ATK_9_DRAGONSLAYERATTACK);
		CQErLl3Z.sq_SetCurrentAttackBonusRate(CQErLl3Z.sq_GetBonusRateWithPassive(SKILL_DRAGONSLAYER, STATE_DRAGONSLAYER, 0,1.0));
		DemonicLancerSetStaticSpeed(CQErLl3Z);
		
		if(CQILGwpq > 5)
			sq_SendMessage(CQErLl3Z, OBJECT_MESSAGE_UNBREAKABLE, 1, 0);
		break;
	case 1:
		CQErLl3Z.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DRAGONSLAYER][1]);
		
		if(!CQErLl3Z.isMyControlObject()) break;
		local CQt5ysjM = CQErLl3Z.getVar("flashobj");
		local CQBXdCMDKaq = sq_flashScreen(CQErLl3Z,180,10000,240,240, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		CQt5ysjM.setObject(0,CQBXdCMDKaq);
		
		break;
	case 2:	
		CQErLl3Z.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DRAGONSLAYER][2]);
		sq_setCurrentAxisPos(CQErLl3Z, 2, CQcjNmwbR6x);
		
		if(!CQErLl3Z.isMyControlObject()) break;
		sq_ChangeDrawLayer(CQErLl3Z, 6);
		destroyObjectByVar(CQErLl3Z, "DragonSlayerBack");
		local CQvAAdAv = "character/demoniclancer/effect/animation/dragonslayer/jumpingup_speedline.ani";
		local CQDuxnedPm = CreatePooledObjectAni_ATPriest(CQErLl3Z, CQvAAdAv, 0, CQrtMBd, CQCbngXoa, CQcjNmwbR6x, CQErLl3Z.getDirection(), false, 1.0, 1.0, false);
		CQErLl3Z.getVar("DragonSlayerBack").push_obj_vector(CQDuxnedPm);
		CQvAAdAv = "character/demoniclancer/effect/animation/dragonslayer/jumpingup_light.ani";
		local CQDuxnedPm = CreatePooledObjectAni_ATPriest(CQErLl3Z, CQvAAdAv, 0, CQrtMBd, CQCbngXoa, CQcjNmwbR6x, CQErLl3Z.getDirection(), false, 1.0, 1.0, false);
		CQErLl3Z.getVar("DragonSlayerBack").push_obj_vector(CQDuxnedPm);
		
		break;
	case 3:	
		CQErLl3Z.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DRAGONSLAYER][3]);
		
		if(!CQErLl3Z.isMyControlObject()) break;
		local CQ2pjs8PQU = "character/demoniclancer/effect/animation/dragonslayer/dragonslayerskyatt_0";
		for(local CQzyD5Q8P = 0; CQzyD5Q8P < 6; CQzyD5Q8P++)
		{
			local CQyQEFK7u = CQ2pjs8PQU + CQzyD5Q8P.tostring() + ".ani";
			local CQDuxnedPm = sq_AddDrawOnlyAniFromParent(CQErLl3Z, CQyQEFK7u, 0 ,0 ,0);
			sq_ChangeDrawLayer(CQDuxnedPm, 6);
		}
		break;
	case 4:
		sq_ChangeDrawLayer(CQErLl3Z, 1);
		CQErLl3Z.sq_PlaySound("DRAGON_SLAYER_EXP");
		CQErLl3Z.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DRAGONSLAYER][4]);
		sq_setCurrentAxisPos(CQErLl3Z, 2, 0);
		CQErLl3Z.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		
		if(CQErLl3Z.sq_GetInputDirection(0) == CQErLl3Z.getDirection())
			CQErLl3Z.sq_SetfindNearLinearMovablePos(sq_GetDistancePos(CQErLl3Z.getXPos(), CQErLl3Z.getDirection(), 600), CQErLl3Z.getYPos(), CQErLl3Z.getXPos(), CQErLl3Z.getYPos(), 10);
		else if(CQErLl3Z.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQErLl3Z.getDirection()))
			CQErLl3Z.sq_SetfindNearLinearMovablePos(sq_GetDistancePos(CQErLl3Z.getXPos(), CQErLl3Z.getDirection(), 0), CQErLl3Z.getYPos(), CQErLl3Z.getXPos(), CQErLl3Z.getYPos(), 10);
		else
			CQErLl3Z.sq_SetfindNearLinearMovablePos(sq_GetDistancePos(CQErLl3Z.getXPos(), CQErLl3Z.getDirection(), 300), CQErLl3Z.getYPos(), CQErLl3Z.getXPos(), CQErLl3Z.getYPos(), 10);
		
		if(CQILGwpq > 8)
		{
			local CQWsBOZsyfE = CNSquirrelAppendage.sq_AppendAppendage(CQErLl3Z, CQErLl3Z, SKILL_DRAGONSLAYER, false, "character/demoniclancer/3_dragonianlancer/dragonslayer/ap_dragonslayer.nut", false);
			if (CQWsBOZsyfE)
			{
				CQWsBOZsyfE.sq_SetValidTime(30000);
				CQWsBOZsyfE.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQErLl3Z), SKILL_DRAGONSLAYER, CQILGwpq);
				CQWsBOZsyfE.setEnableIsBuff(true);
				CNSquirrelAppendage.sq_Append(CQWsBOZsyfE, CQErLl3Z, CQErLl3Z, true);
				
				local CQVIvBEl = CQWsBOZsyfE.sq_getChangeStatus("dragonianlancer");
				if(!CQVIvBEl)
					CQVIvBEl = CQWsBOZsyfE.sq_AddChangeStatus("dragonianlancer",CQErLl3Z, CQErLl3Z, 0, 49, true, -10);
				else
				{
					CQVIvBEl.clearParameter();
					CQVIvBEl.addParameter(49, true, -10.0);
				}
			}
		}
		
		if(CQErLl3Z.isMyControlObject())
		{
			CQErLl3Z.sq_StartWrite();
			CQErLl3Z.sq_WriteDword(SKILL_DRAGONSLAYER);
			CQErLl3Z.sq_WriteDword(1);
			CQErLl3Z.sq_WriteDword(CQErLl3Z.sq_GetBonusRateWithPassive(SKILL_DRAGONSLAYER, STATE_DRAGONSLAYER, 2,1.0));	
			CQErLl3Z.sq_WriteDword(100 + CQErLl3Z.sq_GetLevelData(SKILL_DRAGONSLAYER, 3, CQILGwpq)/1000);				
			CQErLl3Z.sq_SendCreatePassiveObjectPacket(24384, 0, 0, 0, 0);
		}
		break;
	}
	
}

function onEndState_DragonSlayer(CQYWBgn5kC, CQSvtmd)
{
	if(!CQYWBgn5kC) return;
	if(CQSvtmd != STATE_DRAGONSLAYER)
	{
		if(sq_GetSkillLevel(CQYWBgn5kC, SKILL_DRAGONSLAYER) > 5)
			sq_SendMessage(CQYWBgn5kC, OBJECT_MESSAGE_UNBREAKABLE, 0, 0);
		
		if(!CQYWBgn5kC.isMyControlObject()) return;
		onChangePassiveObjectState_DemonicLancer(CQYWBgn5kC, 24384, SKILL_SERVERNTLANCE, -1, 20);
		sq_ChangeDrawLayer(CQYWBgn5kC, 1);
		destroyObjectByVar(CQYWBgn5kC, "DragonSlayerBack");
		local CQfg8sXq8 = CQYWBgn5kC.getVar("flashobj").getObject(0);
		if(CQfg8sXq8)
		{
			local CQu4OCwjEZq = sq_GetCNRDObjectToFlashScreen(CQfg8sXq8);
			if(CQu4OCwjEZq)
				CQu4OCwjEZq.fadeOut();
		}
	}
}

function getScrollBasisPos_DragonSlayer(CQMZzdj2)
{
	if (!CQMZzdj2) return;
	local CQnPZn1ocE = CQMZzdj2.getSkillSubState();

	if (CQMZzdj2.isMyControlObject())
	{
		local CQGywpS = CQMZzdj2.getCurrentAnimation();
		local CQhnLLr1g = sq_GetCurrentFrameIndex(CQMZzdj2);
		local CQpjQ8TDWom = sq_GetDistancePos(CQMZzdj2.getXPos(), CQMZzdj2.getDirection(), 300);
		local CQK54YJy = CQMZzdj2.getXPos();
		local CQTXEii = CQMZzdj2.sq_GetStateTimer();
		switch(CQnPZn1ocE)
		{
		case 0:
			if(CQhnLLr1g > 6 && CQhnLLr1g < 9)
			{
				local CQsAjJYVC = CQGywpS.getDelaySum(7, 8);
				local CQ6uGk7PTBs = sq_GetUniformVelocity(CQK54YJy, CQpjQ8TDWom, CQTXEii - CQGywpS.getDelaySum(0, 6), CQsAjJYVC);
				CQMZzdj2.sq_SetCameraScrollPosition(CQ6uGk7PTBs, CQMZzdj2.getYPos(), 300); 
				return true;
			}
			else if(CQhnLLr1g > 8)
			{
				CQMZzdj2.sq_SetCameraScrollPosition(CQpjQ8TDWom, CQMZzdj2.getYPos(), 300); 
				return true;
			}
			break;
		}
	}

	return false;
}

function onEndCurrentAni_DragonSlayer(CQeUneKc)
{
	if(!CQeUneKc) return;
	if(!CQeUneKc.isMyControlObject()) return;
	local CQXkMAo89t = CQeUneKc.getSkillSubState();
	switch(CQXkMAo89t)
	{
	case 4:
		CQeUneKc.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQeUneKc.sq_IntVectClear();
		CQeUneKc.sq_IntVectPush(CQXkMAo89t + 1);
		CQeUneKc.sq_AddSetStatePacket(STATE_DRAGONSLAYER, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_DragonSlayer(CQx6nNg)
{
	if(!CQx6nNg) return;
	local CQPCMhBeH = CQx6nNg.getSkillSubState();
	switch(CQPCMhBeH)
	{
	case 1:
		local CQ9ByqOlYre = sq_GetCurrentAnimation(CQx6nNg);
		local CQtFdIQ4 = CQ9ByqOlYre.getDelaySum(0, 3);
		local CQBpAVha3T = CQx6nNg.sq_GetStateTimer();
		local CQvQcfN = sq_GetUniformVelocity(0, 560, CQBpAVha3T, CQtFdIQ4);
		sq_setCurrentAxisPos(CQx6nNg, 2, CQvQcfN);
		break;
	}
}

function onKeyFrameFlag_DragonSlayer(CQDzXUt3Z, CQR9eazHUjz)
{
	if (!CQDzXUt3Z) return false;
	local CQiNXZ4o = CQDzXUt3Z.getSkillSubState();
	local CQ1Ge9Gg7M = sq_GetSkillLevel(CQDzXUt3Z, SKILL_DRAGONSLAYER);
	
	local CQUE6bu = CQDzXUt3Z.getObjectManager();
	local CQHwaocDN = CQUE6bu.getFieldXPos(CQDzXUt3Z.getDirection() == 0 ? 400:400, ENUM_DRAWLAYER_NORMAL);
	local CQjxkK6bxB7 = CQUE6bu.getFieldYPos(450, 0, ENUM_DRAWLAYER_NORMAL);
	local CQEdJ6ad = CQUE6bu.getFieldZPos(350, CQjxkK6bxB7, ENUM_DRAWLAYER_NORMAL);
	
	switch(CQR9eazHUjz)
	{
	case 400:
		if(CQiNXZ4o == 3)
		{
			if(!CQDzXUt3Z.isMyControlObject())  break;
			sq_flashScreen(CQDzXUt3Z,0, 160, 160, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, 6);
			destroyObjectByVar(CQDzXUt3Z, "DragonSlayerBack");
			local CQLMmcU = "character/demoniclancer/effect/animation/dragonslayer/skybg_02.ani";
			local CQlH2uftO = CreatePooledObjectAni_ATPriest(CQDzXUt3Z, CQLMmcU, 0, CQHwaocDN, CQjxkK6bxB7, CQEdJ6ad, CQDzXUt3Z.getDirection(), false, 1.0, 1.0, false);
			CQDzXUt3Z.getVar("DragonSlayerBack").push_obj_vector(CQlH2uftO);
			
		}
		else if(CQiNXZ4o == 4)
		{
			
			if(CQDzXUt3Z.isMyControlObject()) 
			{
				sq_SetMyShake(CQDzXUt3Z, 10, 320);
				sq_flashScreen(CQDzXUt3Z,0, 80, 0, 178, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, 6);
			}
		}
		break;
	case 407:
		if(CQDzXUt3Z.isMyControlObject())
		{
			CQDzXUt3Z.sq_StartWrite();
			CQDzXUt3Z.sq_WriteDword(SKILL_DRAGONSLAYER);
			CQDzXUt3Z.sq_WriteDword(0);
			CQDzXUt3Z.sq_WriteDword(CQDzXUt3Z.sq_GetBonusRateWithPassive(SKILL_DRAGONSLAYER, STATE_DRAGONSLAYER, 1,1.0));	
			CQDzXUt3Z.sq_WriteDword(100 + CQDzXUt3Z.sq_GetLevelData(SKILL_DRAGONSLAYER, 3, CQ1Ge9Gg7M)/1000);				
			CQDzXUt3Z.sq_WriteDword(CQDzXUt3Z.sq_GetIntData(SKILL_DRAGONSLAYER, 10));	
			CQDzXUt3Z.sq_WriteFloat(CQDzXUt3Z.getVar("DemonicLancerSpeedRate").getFloat(0));	
			CQDzXUt3Z.sq_SendCreatePassiveObjectPacket(24384, 0, 300, 0, 0);
		}
		break;
	}
	return true;
}


function po_setCustomData_DragonSlayer(CQIsUGCx4zY, CQ6r14s7)
{
	local CQeYizmOX = CQ6r14s7.readDword();
	if(CQeYizmOX == 0)
	{
		local CQXRRW1wkT2 = sq_GetCustomAttackInfo(CQIsUGCx4zY, 85);
		sq_SetCurrentAttackBonusRate(CQXRRW1wkT2, CQ6r14s7.readDword());
		sq_SetCurrentAttackInfo(CQIsUGCx4zY, CQXRRW1wkT2);
		
		CQIsUGCx4zY.getVar().push_vector(CQ6r14s7.readDword());	
		local CQxgDDDT = CQ6r14s7.readDword();				
		CQIsUGCx4zY.setTimeEvent(0, CQxgDDDT, 0, true);				
		CQIsUGCx4zY.getVar().setFloat(0, CQ6r14s7.readFloat());	
		
		if(CQIsUGCx4zY.isMyControlObject())
		{
			sq_SetMyShake(CQIsUGCx4zY, 1, 1800);
			CQIsUGCx4zY.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
		}
	}
	else if(CQeYizmOX == 1)
	{
		local CQXRRW1wkT2 = sq_GetCustomAttackInfo(CQIsUGCx4zY, 86);
		sq_SetCurrentAttackBonusRate(CQXRRW1wkT2, CQ6r14s7.readDword());
		sq_SetCurrentAttackInfo(CQIsUGCx4zY, CQXRRW1wkT2);
		
		local CQ9LVkl = CQIsUGCx4zY.getCustomAnimation(123);
        local CQtOYe3kG = CQ6r14s7.readDword() / 100.0;
        CQ9LVkl.setImageRateFromOriginal(CQtOYe3kG, CQtOYe3kG);
        CQ9LVkl.setAutoLayerWorkAnimationAddSizeRate(CQtOYe3kG);
        sq_SetAttackBoundingBoxSizeRate(CQ9LVkl, CQtOYe3kG, CQtOYe3kG, CQtOYe3kG);
        CQIsUGCx4zY.setCurrentAnimation(CQ9LVkl);
	}
	
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DRAGONSLAYER, po_setCustomData_DragonSlayer);


function po_setState_DragonSlayer(CQBtVPF3cMJ, CQvbrNvH, CQDh7h8Ugu)
{
    switch(CQvbrNvH)
    {
    case 10:
        local CQR4IqL = CQBtVPF3cMJ.getCustomAnimation(122);
        local CQiZlIpML = CQBtVPF3cMJ.getVar().get_vector(0) / 100.0;
        CQR4IqL.setImageRateFromOriginal(CQiZlIpML, CQiZlIpML);
        CQR4IqL.setAutoLayerWorkAnimationAddSizeRate(CQiZlIpML);
        sq_SetAttackBoundingBoxSizeRate(CQR4IqL, CQiZlIpML, CQiZlIpML, CQiZlIpML);
		CQR4IqL.setSpeedRate(CQBtVPF3cMJ.getVar().getFloat(0));
        CQBtVPF3cMJ.setCurrentAnimation(CQR4IqL);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DRAGONSLAYER, po_setState_DragonSlayer);


function po_onTimeEvent_DragonSlayer(CQ1PLVnuntE, CQUuqfdv, CQHUKUPd6z)
{
    switch(CQUuqfdv)
    {
    case 0:
		if(CQHUKUPd6z < 6 && CQ1PLVnuntE.isMyControlObject())
		{
			local CQjkqEw = CQ1PLVnuntE.getParent();
			CQjkqEw = sq_GetCNRDObjectToSQRCharacter(CQjkqEw);
			if(CQjkqEw)
			{
				local CQQ63ZjWB = CQjkqEw.getMyPassiveObject(24384, CQHUKUPd6z - 1);			
				CQQ63ZjWB = sq_GetCNRDObjectToCollisionObject(CQQ63ZjWB);
				if(CQQ63ZjWB)
					CQQ63ZjWB.addSetStatePacket(23, null, STATE_PRIORITY_AUTO, false, "");
			}
		}
		CQ1PLVnuntE.resetHitObjectList();
        break;
    }
    return false;
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DRAGONSLAYER, po_onTimeEvent_DragonSlayer);


function po_onEndCurrentAni_DragonSlayer(CQLCp9Mx)
{
    local CQlSgvACHE = CQLCp9Mx.getState();
    switch(CQlSgvACHE)
    {
    case 12:
        if(CQLCp9Mx.isMyControlObject())
            CQLCp9Mx.addSetStatePacket(CQlSgvACHE + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    default:
        if(CQLCp9Mx.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQLCp9Mx);
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DRAGONSLAYER, po_onEndCurrentAni_DragonSlayer);


function po_onAttack_DragonSlayer(CQIiFoe, CQ7obK5zI, CQrqN6H63oI, CQClbciK)
{
 local CQc8ByYQZR = CQIiFoe.getState();
    switch(CQc8ByYQZR)
    {
    case 10:
		if(!CQ7obK5zI.isObjectType(17)) return 0;
		if(sq_IsHoldable(CQIiFoe,CQ7obK5zI) && !CNSquirrelAppendage.sq_IsAppendAppendage(CQ7obK5zI, "character/demoniclancer/3_dragonianlancer/dragonslayer/ap_dragonslayer.nut"))
		{
			local CQABtG7 = CNSquirrelAppendage.sq_AppendAppendage(CQ7obK5zI, CQIiFoe, SKILL_DRAGONSLAYER, false, "character/demoniclancer/3_dragonianlancer/dragonslayer/ap_dragonslayer.nut", true);				 
			if(CQABtG7) 
			{
				sq_HoldAndDelayDie(CQ7obK5zI, CQIiFoe, true, true, true, 200, 200, ENUM_DIRECTION_NEUTRAL , CQABtG7);
				CQ7obK5zI.setCurrentDirection(sq_GetOppositeDirection(CQIiFoe.getDirection()));
			}
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(STATE_DRAGONSLAYER, po_onAttack_DragonSlayer);


