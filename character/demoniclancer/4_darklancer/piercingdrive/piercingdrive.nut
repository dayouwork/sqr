
function checkExecutableSkill_PiercingDrive(CQyH8gq)
{
	if (!CQyH8gq) return false;
	local CQFAJDgXuEt = CQyH8gq.sq_IsUseSkill(SKILL_PIERCINGDRIVE);
	if (CQFAJDgXuEt)
	{
		CQyH8gq.sq_IntVectClear();
		CQyH8gq.sq_IntVectPush(CQyH8gq.getState() == 6 ? 20:0);
		CQyH8gq.sq_AddSetStatePacket(STATE_PIERCINGDRIVE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_PiercingDrive(CQ4sgfOz1I)
{
	if (!CQ4sgfOz1I) return false;
	return true;
}

function onSetState_PiercingDrive(CQcu5X7zLx, CQZBGub6c1, CQ8MbH9, CQWHN5ZwgD5)
{
	if(!CQcu5X7zLx) return;
	local CQVayzEk = CQcu5X7zLx.sq_GetVectorData(CQ8MbH9, 0);
	CQcu5X7zLx.setSkillSubState(CQVayzEk);
	local CQYedtnK5Y = sq_GetSkillLevel(CQcu5X7zLx, SKILL_PIERCINGDRIVE);

	CQcu5X7zLx.sq_StopMove();
	switch(CQVayzEk)
	{
	case 0:
		CQcu5X7zLx.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PIERCINGDRIVE][0]);
		break;
	case 1:
		CQcu5X7zLx.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PIERCINGDRIVE][1]);
		DemonicLancerSetStaticSpeed(CQcu5X7zLx);
		local CQScyFN = CQcu5X7zLx.getVar("DemonicLancerSpeedRate").getFloat(0);
		
		local CQff92AUS = sq_AddDrawOnlyAniFromParent(CQcu5X7zLx, "character/demoniclancer/effect/animation/piercingdrive/piercingdriveshotback_00.ani", 0 , -1,0);
		CQff92AUS.getCurrentAnimation().setSpeedRate(CQScyFN);
		local CQu1PTe2leL = sq_AddDrawOnlyAniFromParent(CQcu5X7zLx, "character/demoniclancer/effect/animation/piercingdrive/piercingdriveshotfront_04.ani", 0 , 0,0);
		CQu1PTe2leL.getCurrentAnimation().setSpeedRate(CQScyFN);
		break;
	case 10:
		CQcu5X7zLx.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PIERCINGDRIVE][2]);
		CQcu5X7zLx.getVar("pos").clear_vector();
		CQcu5X7zLx.getVar("pos").push_vector(CQcu5X7zLx.getXPos());
		CQcu5X7zLx.getVar("pos").push_vector(sq_GetDistancePos(CQcu5X7zLx.getXPos(), CQcu5X7zLx.getDirection(), CQcu5X7zLx.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQcu5X7zLx.getDirection()) ? -280:-200));
		break;
	case 20:
		CQcu5X7zLx.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PIERCINGDRIVE][3]);
		break;
	}
	CQcu5X7zLx.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_PiercingDrive(CQMJxekG)
{
	if(!CQMJxekG) return;
	if(!CQMJxekG.isMyControlObject()) return;
	local CQnsXA1uB5 = CQMJxekG.getSkillSubState();
	switch(CQnsXA1uB5)
	{
	case 1:
	case 10:
		CQMJxekG.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 20:
		CQMJxekG.sq_IntVectClear();
		CQMJxekG.sq_IntVectPush(1);
		CQMJxekG.sq_IntVectPush(0);
		CQMJxekG.sq_IntVectPush(0);
		CQMJxekG.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQMJxekG.sq_IntVectClear();
		CQMJxekG.sq_IntVectPush(CQnsXA1uB5 + 1);
		CQMJxekG.sq_AddSetStatePacket(STATE_PIERCINGDRIVE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_PiercingDrive(CQGreMS)
{
	if(!CQGreMS) return;
	local CQhY5hcNH = CQGreMS.getSkillSubState();
	switch(CQhY5hcNH)
	{
	case 10:
		local CQpRaQ6AY3I = sq_GetCurrentFrameIndex(CQGreMS);
		local CQ325OJY = CQGreMS.getVar("pos").get_vector(0);
		local CQqKaVi93G = CQGreMS.getVar("pos").get_vector(1);
		local CQKIjRY = sq_GetCurrentAnimation(CQGreMS);
		local CQTtHm8rX = CQKIjRY.getDelaySum(false);
		local CQabUaIzkDe = CQGreMS.sq_GetStateTimer();
		
		local CQ5h1Xq = sq_GetUniformVelocity(CQ325OJY, CQqKaVi93G, CQabUaIzkDe, CQTtHm8rX);
		if(CQGreMS.isMovablePos(CQ5h1Xq, CQGreMS.getYPos()))
			sq_setCurrentAxisPos(CQGreMS, 0, CQ5h1Xq);
		local CQwji9gs8 = (50*sq_SinTable(sq_GetUniformVelocity(0, 90, CQabUaIzkDe, CQKIjRY.getDelaySum(0, 2)))).tointeger();
		if(CQpRaQ6AY3I > 2)
			CQwji9gs8 = (50*sq_SinTable(sq_GetUniformVelocity(90, 180, CQabUaIzkDe - CQKIjRY.getDelaySum(0, 2), CQKIjRY.getDelaySum(3, 5)))).tointeger();
		sq_setCurrentAxisPos(CQGreMS, 2, CQwji9gs8);
		break;
	}
}

function onKeyFrameFlag_PiercingDrive(CQZ5fbBQpPf, CQ8XupO5)
{
	if (!CQZ5fbBQpPf) return false;
	local CQWAfKQ = sq_GetSkillLevel(CQZ5fbBQpPf, SKILL_PIERCINGDRIVE);
	local CQVuS7hpJ = CQZ5fbBQpPf.getSkillSubState();
	switch(CQ8XupO5)
	{
	case 401:	
		CQZ5fbBQpPf.sq_PlaySound("R_DL_PIERCING_DRIVE");
		if(CQZ5fbBQpPf.isMyControlObject())	
		{
			local CQYUYYFjR5U = CQZ5fbBQpPf.sq_GetIntData(SKILL_PIERCINGDRIVE, 14);		
			CQZ5fbBQpPf.sq_StartWrite();
			CQZ5fbBQpPf.sq_WriteDword(SKILL_PIERCINGDRIVE);
			CQZ5fbBQpPf.sq_WriteDword(0);
			CQZ5fbBQpPf.sq_WriteDword(CQZ5fbBQpPf.sq_GetBonusRateWithPassive(SKILL_PIERCINGDRIVE, STATE_PIERCINGDRIVE, 0,1.0));	
			CQZ5fbBQpPf.sq_WriteDword(CQZ5fbBQpPf.sq_GetBonusRateWithPassive(SKILL_PIERCINGDRIVE, STATE_PIERCINGDRIVE, 2,1.0));	
			CQZ5fbBQpPf.sq_WriteDword(CQZ5fbBQpPf.sq_GetLevelData(SKILL_PIERCINGDRIVE, 4, CQWAfKQ));						
			CQZ5fbBQpPf.sq_WriteDword(CQZ5fbBQpPf.sq_GetIntData(SKILL_PIERCINGDRIVE, 0));										
			CQZ5fbBQpPf.sq_WriteDword(CQZ5fbBQpPf.sq_GetIntData(SKILL_PIERCINGDRIVE, 14));										
			CQZ5fbBQpPf.sq_WriteFloat(-10.0);		
			CQZ5fbBQpPf.sq_SendCreatePassiveObjectPacket(24384, 0, 90, 0, 52);
		}
		break;
	case 403:
		if(CQZ5fbBQpPf.isMyControlObject())	
		{
			local CQYUYYFjR5U = CQZ5fbBQpPf.sq_GetIntData(SKILL_PIERCINGDRIVE, 14);		
			CQZ5fbBQpPf.sq_StartWrite();
			CQZ5fbBQpPf.sq_WriteDword(SKILL_PIERCINGDRIVE);
			CQZ5fbBQpPf.sq_WriteDword(0);
			CQZ5fbBQpPf.sq_WriteDword(CQZ5fbBQpPf.sq_GetBonusRateWithPassive(SKILL_PIERCINGDRIVE, STATE_PIERCINGDRIVE, 0,1.0));	
			CQZ5fbBQpPf.sq_WriteDword(CQZ5fbBQpPf.sq_GetBonusRateWithPassive(SKILL_PIERCINGDRIVE, STATE_PIERCINGDRIVE, 2,1.0));	
			CQZ5fbBQpPf.sq_WriteDword(CQZ5fbBQpPf.sq_GetLevelData(SKILL_PIERCINGDRIVE, 4, CQWAfKQ));						
			CQZ5fbBQpPf.sq_WriteDword(CQZ5fbBQpPf.sq_GetIntData(SKILL_PIERCINGDRIVE, 0));										
			CQZ5fbBQpPf.sq_WriteDword(CQZ5fbBQpPf.sq_GetIntData(SKILL_PIERCINGDRIVE, 14));										
			CQZ5fbBQpPf.sq_WriteFloat(CQVuS7hpJ > 19 ? -45.0:-16.0);		
			CQZ5fbBQpPf.sq_SendCreatePassiveObjectPacket(24384, 0, 90, 0, 55);
		}
		break;
	}
	return true;
}


function po_setCustomData_PiercingDrive(CQf6rHxF4J, CQuC7j5)
{
	local CQMSIwHRA = CQf6rHxF4J.getTopCharacter();
	CQMSIwHRA = sq_GetCNRDObjectToCharacter(CQMSIwHRA);
	if(!CQMSIwHRA) 
	{
		if(CQf6rHxF4J.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQf6rHxF4J);
		return;
	}
	
	local CQni7PuBTGn = CQuC7j5.readDword();			
	local CQGqsBdy = CQuC7j5.readDword();			
	local CQhlTgXY9b = CQuC7j5.readDword();			
	local CQp8Kqa = sq_GetCustomAttackInfo(CQf6rHxF4J, 106);
	sq_SetCurrentAttackBonusRate(CQp8Kqa, CQGqsBdy);
	sq_SetAddWeaponDamage(CQp8Kqa, true);
	sq_SetCurrentAttackInfo(CQf6rHxF4J, CQp8Kqa);
	CQp8Kqa = sq_GetCustomAttackInfo(CQf6rHxF4J, 107);
	sq_SetCurrentAttackBonusRate(CQp8Kqa, CQhlTgXY9b);
	
	local CQ3BqsUPG = sq_GetIntData(CQMSIwHRA, SKILL_ENCROACH, 0)*0.001;			
	CQf6rHxF4J.getVar("encroach10").setInt(0, (CQGqsBdy*CQ3BqsUPG).tointeger());		
	CQf6rHxF4J.getVar("encroach11").setInt(0, (CQhlTgXY9b*CQ3BqsUPG).tointeger());		
	CQf6rHxF4J.getVar("encroach20").setInt(0, (CQhlTgXY9b*CQ3BqsUPG).tointeger());		
	
	CQf6rHxF4J.getVar().push_vector(CQGqsBdy);	
	CQf6rHxF4J.getVar().push_vector(CQhlTgXY9b);	
	CQf6rHxF4J.getVar().push_vector(CQuC7j5.readDword());	
	CQf6rHxF4J.getVar().push_vector(CQuC7j5.readDword());	
	CQf6rHxF4J.getVar().push_vector(CQuC7j5.readDword());	
	CQf6rHxF4J.getVar().push_vector(CQni7PuBTGn);	
	
	if(CQni7PuBTGn == 0)
	{
		local CQqF2CfrcWh = CQuC7j5.readFloat();
		CQf6rHxF4J.getVar().push_vector(CQuC7j5.readDword());	
		CQf6rHxF4J.getVar().setFloat(0, CQqF2CfrcWh);
		CQf6rHxF4J.setCustomRotate(true, sq_ToRadian(40.0 + CQqF2CfrcWh));
		local CQKpofC7 = sq_AddDrawOnlyAniFromParent(CQf6rHxF4J, "character/demoniclancer/effect/animation/piercingdrive/piercingdriveexplosiontail_01.ani", 0, 0, 0);
		sq_moveWithParent(CQf6rHxF4J, CQKpofC7);
		CQKpofC7.setCustomRotate(true, sq_ToRadian(CQqF2CfrcWh));
		CQKpofC7 = sq_AddDrawOnlyAniFromParent(CQf6rHxF4J, "character/demoniclancer/effect/animation/piercingdrive/projectiledarkthundertaila_02.ani", 0, 0, 0);
		sq_moveWithParent(CQf6rHxF4J, CQKpofC7);
		CQKpofC7.setCustomRotate(true, sq_ToRadian(CQqF2CfrcWh));
		CQKpofC7 = sq_AddDrawOnlyAniFromParent(CQf6rHxF4J, "character/demoniclancer/effect/animation/piercingdrive/projectiledarkthundertailb_02.ani", 0, 0, 0);
		sq_moveWithParent(CQf6rHxF4J, CQKpofC7);
		CQKpofC7.setCustomRotate(true, sq_ToRadian(CQqF2CfrcWh));
	}
	
	if(CQf6rHxF4J.isMyControlObject())	
		CQf6rHxF4J.addSetStatePacket(CQni7PuBTGn == 0 ? 10:20, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PIERCINGDRIVE, po_setCustomData_PiercingDrive);


function po_setState_PiercingDrive(CQTQgnrZ27, CQswoET, CQ6xgL2lZ)
{
	local CQedD8D4U52 = CQTQgnrZ27.getTopCharacter();
	CQedD8D4U52 = sq_GetCNRDObjectToCharacter(CQedD8D4U52);
	if(!CQedD8D4U52) 
	{
		if(CQTQgnrZ27.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQTQgnrZ27);
		return;
	}
	local CQXMvvWJ = CQTQgnrZ27.getVar().getFloat(0);
	local CQ9HBil = {
		[-16.0] = [ANI_9_DARKLANCERWEAPON_BODY, ANI_9_DARKLANCERWEAPON_BODY1],
		[-45.0] = [ANI_9_DARKLANCERWEAPON45_BODY2, ANI_9_DARKLANCERWEAPON45_BODY1],
		[0.0] = [ANI_9_DARKLANCERWEAPONSTRIGHT_BODY, ANI_9_DARKLANCERWEAPONSTRIGHT_BODY],
		[-10.0] = [ANI_9_DARKLANCERWEAPON45_BODY3, ANI_9_DARKLANCERWEAPON45_BODY3]
	};
    switch(CQswoET)
    {
    case 10: 
		local CQtatJKhp = ANI_9_DARKLANCERWEAPON_BODY;	
		if(CQ9HBil.rawin(CQXMvvWJ))
			CQtatJKhp = CQ9HBil[CQXMvvWJ][0];
		local CQBe96o1BUT = sq_GetCustomAni(CQedD8D4U52, CQtatJKhp);
		sq_Rewind(CQBe96o1BUT);
		sq_ClearAttackBox(CQBe96o1BUT);		
		sq_AddAttackBox(CQBe96o1BUT, -165, -24, 72, 120, 48, 55);
		sq_AddAttackBox(CQBe96o1BUT, -119, -24, 30, 125, 48, 54);
		sq_AddAttackBox(CQBe96o1BUT, -80, -24, -20, 130, 48, 65);
		sq_AddAttackBox(CQBe96o1BUT, -210, -24, 117, 105, 48, 52);
		CQTQgnrZ27.setCurrentAnimation(CQBe96o1BUT);
		CQTQgnrZ27.sq_SetMoveParticle("particle/stright.ptl", 0.0, CQTQgnrZ27.getVar().getFloat(0));
		sq_SetSpeedToMoveParticle(CQTQgnrZ27, 0, 2500);
        break;
    case 11:
		CQTQgnrZ27.sq_RemoveMoveParticle();
		destroyObjectByVar(CQTQgnrZ27, "pool");
		CQTQgnrZ27.getVar("time").push_vector(sq_GetObjectTime(CQTQgnrZ27));
		
		local CQtatJKhp = ANI_9_DARKLANCERWEAPON_BODY;	
		if(CQ9HBil.rawin(CQXMvvWJ))
			CQtatJKhp = CQ9HBil[CQXMvvWJ][1];
		local CQBe96o1BUT = sq_GetCustomAni(CQedD8D4U52, CQtatJKhp);
		sq_Rewind(CQBe96o1BUT);
		CQTQgnrZ27.setCurrentAnimation(CQBe96o1BUT);
		
		sq_CreateDrawOnlyObject(CQTQgnrZ27, "character/demoniclancer/effect/animation/piercingdrive/piercingdriveexplosionshock_00.ani", 2, true);
		local CQR2OGZ = sq_CreateDrawOnlyObject(CQTQgnrZ27, "character/demoniclancer/effect/animation/piercingdrive/piercingdriveexplosioncrack_00.ani", 2, false);
		sq_moveWithParent(CQTQgnrZ27, CQR2OGZ);
		CQR2OGZ = sq_CreateDrawOnlyObject(CQTQgnrZ27, "passiveobject/changqing_751675335_new/demoniclancer/animation/piercingdrive/floorholdeffect_00.ani", 1, true);
		sq_moveWithParent(CQTQgnrZ27, CQR2OGZ);
		
		if(CQTQgnrZ27.isMyControlObject())
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_PIERCINGDRIVE);
			sq_BinaryWriteDword(1);
			sq_BinaryWriteDword(CQTQgnrZ27.getVar().get_vector(0));
			sq_BinaryWriteDword(CQTQgnrZ27.getVar().get_vector(1));
			sq_BinaryWriteDword(CQTQgnrZ27.getVar().get_vector(2));
			sq_BinaryWriteDword(CQTQgnrZ27.getVar().get_vector(3));
			sq_BinaryWriteDword(CQTQgnrZ27.getVar().get_vector(4));
			sq_SendCreatePassiveObjectPacketPos(CQTQgnrZ27, 24384, 0,CQTQgnrZ27.getXPos(), CQTQgnrZ27.getYPos(), 0);
		}
        break;
    case 20:	
		sq_SetCurrentAttackInfoFromCustomIndex(CQTQgnrZ27, 107);
		local CQBe96o1BUT = CQTQgnrZ27.getCustomAnimation(152);
        local CQKdPJItCE = CQTQgnrZ27.getVar().get_vector(4) / 100.0;
        CQBe96o1BUT.setImageRateFromOriginal(CQKdPJItCE, CQKdPJItCE);
        CQBe96o1BUT.setAutoLayerWorkAnimationAddSizeRate(CQKdPJItCE);
        sq_SetAttackBoundingBoxSizeRate(CQBe96o1BUT, CQKdPJItCE, CQKdPJItCE, CQKdPJItCE);
        CQTQgnrZ27.setCurrentAnimation(CQBe96o1BUT);
		
		if(CQTQgnrZ27.isMyControlObject()) sq_SetMyShake(CQTQgnrZ27, 3, 160);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PIERCINGDRIVE, po_setState_PiercingDrive);


function po_onEndCurrentAni_PiercingDrive(CQUWQrNc)
{
    local CQHv4SPVXP = CQUWQrNc.getState();
    switch(CQHv4SPVXP)
    {
    case 20:
        if(CQUWQrNc.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQUWQrNc);
        break;
    default:
        if(CQUWQrNc.isMyControlObject())
            CQUWQrNc.addSetStatePacket(CQHv4SPVXP + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PIERCINGDRIVE, po_onEndCurrentAni_PiercingDrive);


function po_procAppend_PiercingDrive(CQjgE1w)
{
    local CQE34jjxi = CQjgE1w.getState();
    switch(CQE34jjxi)
    {
    case 10:
        if(CQjgE1w.getZPos() == 0 && CQjgE1w.isMyControlObject())
			CQjgE1w.addSetStatePacket(CQE34jjxi + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 11:
         if(CQjgE1w.isMyControlObject() && (sq_GetObjectTime(CQjgE1w) - CQjgE1w.getVar("time").get_vector(0)) > CQjgE1w.getVar().get_vector(2))
			sq_SendDestroyPacketPassiveObject(CQjgE1w);
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PIERCINGDRIVE, po_procAppend_PiercingDrive);


function po_onAttack_PiercingDrive(CQ4LpwM78LL, CQQOhPyZ, CQLPGBcwFq, CQlyng6)
{
	local CQInMmJ4a = CQ4LpwM78LL.getState();
	onAttack_AddEncroach_2(CQ4LpwM78LL, CQQOhPyZ, CQLPGBcwFq, CQlyng6, CQ4LpwM78LL.getVar("encroach" + CQInMmJ4a.tostring()).getInt(0));	
    
	if(!CQQOhPyZ.isObjectType(17)) return 0;
	switch(CQInMmJ4a)
	{
	case 10:
		if(sq_IsHoldable(CQ4LpwM78LL,CQQOhPyZ))
		{
			local CQ7kysiERUs = CNSquirrelAppendage.sq_AppendAppendage(CQQOhPyZ, CQ4LpwM78LL, SKILL_PIERCINGDRIVE, false, "character/demoniclancer/4_darklancer/piercingdrive/ap_piercingdrive.nut", true);				 
			if(CQ7kysiERUs) 
			{
				sq_HoldAndDelayDie(CQQOhPyZ, CQ4LpwM78LL, true, true, true, 200, 200, ENUM_DIRECTION_NEUTRAL , CQ7kysiERUs);
				CQQOhPyZ.setCurrentDirection(sq_GetOppositeDirection(CQ4LpwM78LL.getDirection()));
			}
		}
	break;
	case 20:
		if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQQOhPyZ, "character/demoniclancer/4_darklancer/piercingdrive/ap_piercingdrive.nut"))
		{
			local CQ7kysiERUs = CNSquirrelAppendage.sq_AppendAppendage(CQQOhPyZ, CQ4LpwM78LL, SKILL_PIERCINGDRIVE, false, "character/demoniclancer/4_darklancer/piercingdrive/ap_piercingdrive.nut", true);				 
			if(CQ7kysiERUs) 
			{
				sq_HoldAndDelayDie(CQQOhPyZ, CQ4LpwM78LL, true, true, true, 200, 200, ENUM_DIRECTION_NEUTRAL , CQ7kysiERUs);
				CQQOhPyZ.setCurrentDirection(sq_GetOppositeDirection(CQ4LpwM78LL.getDirection()));
			}
		}
		local CQ7kysiERUs = CNSquirrelAppendage.sq_GetAppendage(CQQOhPyZ, "character/demoniclancer/4_darklancer/piercingdrive/ap_piercingdrive.nut");
		if(CNSquirrelAppendage.sq_IsAppendAppendage(CQQOhPyZ, "character/demoniclancer/4_darklancer/encroach/ap_encroath.nut"))
		{
			local CQ9SdnsH = CQQOhPyZ.getCurrentAnimation() ? sq_GetHeightObject(CQQOhPyZ):50;
			local CQtiAEmiAS = sq_AddDrawOnlyAniFromParent(CQQOhPyZ, "character/demoniclancer/effect/animation/piercingdrive/holdeffectb_00.ani", 0 , 3, 0);
			local CQBmxLR = CQtiAEmiAS.getCurrentAnimation();
			sq_moveWithParent(CQQOhPyZ, CQtiAEmiAS);
			destroyObjectByVar(CQ7kysiERUs, "effect");
			CQ7kysiERUs.getVar("effect").push_obj_vector(CQtiAEmiAS);
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PIERCINGDRIVE, po_onAttack_PiercingDrive);
