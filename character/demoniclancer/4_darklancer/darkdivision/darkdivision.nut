
function checkExecutableSkill_DarkDivision(CQhR2BZUID)
{
	if (!CQhR2BZUID) return false;
	local CQSDcW1GZ = sq_GetSkill(CQhR2BZUID, SKILL_DARKDIVISION);
	if(!CQSDcW1GZ || CQSDcW1GZ.isInCoolTime())
		return false;
	
	local CQxdZhl = CQhR2BZUID.sq_IsUseSkill(SKILL_DARKDIVISION);
	if (CQxdZhl)
	{
		CQhR2BZUID.sq_IntVectClear();
		CQhR2BZUID.sq_IntVectPush(0);
		CQhR2BZUID.sq_AddSetStatePacket(STATE_DARKDIVISION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DarkDivision(CQPMwq3gL)
{
	if (!CQPMwq3gL) return false;
	return true;
}

function onSetState_DarkDivision(CQ914IFNhg3, CQtJEVvS, CQBsjf8v6D, CQRrHUZ)
{
	if(!CQ914IFNhg3) return;
	local CQiYjaECStl = CQ914IFNhg3.sq_GetVectorData(CQBsjf8v6D, 0);
	CQ914IFNhg3.setSkillSubState(CQiYjaECStl);
	local CQ1gGZnW = sq_GetSkillLevel(CQ914IFNhg3, SKILL_DARKDIVISION);

	CQ914IFNhg3.sq_StopMove();
	switch(CQiYjaECStl)
	{
	case 0:
		CQ914IFNhg3.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DARKDIVISION][0]);
		break;
	case 1:
		CQ914IFNhg3.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DARKDIVISION][1]);
		if(CQ914IFNhg3.isMyControlObject())
		{
			CQ914IFNhg3.sq_StartWrite();
			CQ914IFNhg3.sq_WriteDword(SKILL_DARKDIVISION);
			CQ914IFNhg3.sq_WriteDword(0);
			CQ914IFNhg3.sq_WriteDword(CQ914IFNhg3.sq_GetBonusRateWithPassive(SKILL_DARKDIVISION, STATE_DARKDIVISION, 0,1.0));
			CQ914IFNhg3.sq_WriteDword(CQ914IFNhg3.sq_GetIntData(SKILL_DARKDIVISION, 0));	
			CQ914IFNhg3.sq_WriteDword(CQ914IFNhg3.sq_GetIntData(SKILL_DARKDIVISION, 5));	
			CQ914IFNhg3.sq_SendCreatePassiveObjectPacket(24384, 0, 110, 0, 70);
		}
		break;
	}
	CQ914IFNhg3.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DarkDivision(CQU3n9dzp8)
{
	if(!CQU3n9dzp8) return;
	if(!CQU3n9dzp8.isMyControlObject()) return;
	local CQHLMvP = CQU3n9dzp8.getSkillSubState();
	switch(CQHLMvP)
	{
	case 1:
		CQU3n9dzp8.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQU3n9dzp8.sq_IntVectClear();
		CQU3n9dzp8.sq_IntVectPush(CQHLMvP + 1);
		CQU3n9dzp8.sq_AddSetStatePacket(STATE_DARKDIVISION, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}


function po_setCustomData_DarkDivision(CQjOuowIe, CQEtfKjwJ66)
{
	local CQ4bA6Mk = CQEtfKjwJ66.readDword();			
	if(CQ4bA6Mk == 0)
	{
		sq_SetCurrentAttackInfoFromCustomIndex(CQjOuowIe, 124);
		local CQQhccAKOJ = CQEtfKjwJ66.readDword();
		local CQL4Aue = sq_GetCustomAttackInfo(CQjOuowIe, 125);
		sq_SetCurrentAttackBonusRate(CQL4Aue, CQQhccAKOJ);
		
		CQjOuowIe.getVar().push_vector(CQEtfKjwJ66.readDword());			
		CQjOuowIe.getVar().push_vector(CQEtfKjwJ66.readDword());			
		CQjOuowIe.getVar().push_vector(CQQhccAKOJ);			
		
		if(CQjOuowIe.isMyControlObject())
			CQjOuowIe.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQ4bA6Mk == 1)
	{
		local CQL4Aue = sq_GetCustomAttackInfo(CQjOuowIe, 127);
		sq_SetCurrentAttackBonusRate(CQL4Aue, CQEtfKjwJ66.readDword());
		
		CQjOuowIe.getVar().push_vector(CQEtfKjwJ66.readDword());			
		CQjOuowIe.getVar().push_vector(CQEtfKjwJ66.readDword());			
		CQjOuowIe.getVar().push_vector(CQEtfKjwJ66.readDword());			
		
		if(CQjOuowIe.isMyControlObject())
			CQjOuowIe.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKDIVISION, po_setCustomData_DarkDivision);


function po_setState_DarkDivision(CQIPC4J2XGZ, CQ7yeliG, CQrn6WYnDu)
{
    switch(CQ7yeliG)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQIPC4J2XGZ, 178);
        CQIPC4J2XGZ.sq_SetMoveParticle( "particle/front.ptl", 0.0, 0.0);
		sq_SetSpeedToMoveParticle(CQIPC4J2XGZ, 0, 1500);
        break;
    case 11:
        setCurrentAnimationFromCutomIndex(CQIPC4J2XGZ, 179);
        break;
    case 12:	
		CQIPC4J2XGZ.sq_RemoveMoveParticle();
		sq_setCurrentAxisPos(CQIPC4J2XGZ, 0, sq_GetVectorData(CQrn6WYnDu, 0));
		sq_setCurrentAxisPos(CQIPC4J2XGZ, 2, sq_GetVectorData(CQrn6WYnDu, 1));
		sq_SetCurrentAttackInfoFromCustomIndex(CQIPC4J2XGZ, 125);
		local CQCUsD7 = CQIPC4J2XGZ.getCustomAnimation(180);	
		sq_ClearAttackBox(CQCUsD7);
		local CQckT1KNE = CQIPC4J2XGZ.getVar().get_vector(0) / 100.0;
		CQCUsD7.setImageRateFromOriginal(CQckT1KNE, CQckT1KNE);
		CQCUsD7.setAutoLayerWorkAnimationAddSizeRate(CQckT1KNE);
		sq_SetAttackBoundingBoxSizeRate(CQCUsD7, CQckT1KNE, CQckT1KNE, CQckT1KNE);
		CQIPC4J2XGZ.setCurrentAnimation(CQCUsD7);
		
		local CQA6JkmyMtO = sq_GetObject(CQIPC4J2XGZ, sq_GetVectorData(CQrn6WYnDu, 3), sq_GetVectorData(CQrn6WYnDu, 2));
		CQA6JkmyMtO = sq_GetCNRDObjectToActiveObject(CQA6JkmyMtO);
		if(!CQA6JkmyMtO)
		{
			if(CQIPC4J2XGZ.isMyControlObject()) 
			{
				sq_SendDestroyPacketPassiveObject(CQIPC4J2XGZ);
				break;
			}
		}
		if(CQA6JkmyMtO.isInDamagableState(CQIPC4J2XGZ))
			sq_SendHitObjectPacket(CQIPC4J2XGZ, CQA6JkmyMtO, 0, 0, CQA6JkmyMtO.getCurrentAnimation() ? sq_GetObjectHeight(CQA6JkmyMtO)/2:20);
        break;
    case 20:
        setCurrentAnimationFromCutomIndex(CQIPC4J2XGZ, 182);
		CQIPC4J2XGZ.getVar("pos").push_vector(CQIPC4J2XGZ.getXPos());	
		CQIPC4J2XGZ.getVar("pos").push_vector(CQIPC4J2XGZ.getYPos());	
		CQIPC4J2XGZ.getVar("pos").push_vector(CQIPC4J2XGZ.getZPos());	
        break;
    case 21:
		sq_SetCurrentAttackInfoFromCustomIndex(CQIPC4J2XGZ, 127);
		local CQCUsD7 = CQIPC4J2XGZ.getCustomAnimation(186);	
		sq_ClearAttackBox(CQCUsD7);
		local CQckT1KNE = CQIPC4J2XGZ.getVar().get_vector(0) / 100.0;
		CQCUsD7.setImageRateFromOriginal(CQckT1KNE, CQckT1KNE);
		CQCUsD7.setAutoLayerWorkAnimationAddSizeRate(CQckT1KNE);
		sq_SetAttackBoundingBoxSizeRate(CQCUsD7, CQckT1KNE, CQckT1KNE, CQckT1KNE);
		CQIPC4J2XGZ.setCurrentAnimation(CQCUsD7);
		
		local CQA6JkmyMtO = sq_GetObject(CQIPC4J2XGZ, CQIPC4J2XGZ.getVar().get_vector(2), CQIPC4J2XGZ.getVar().get_vector(1));
		CQA6JkmyMtO = sq_GetCNRDObjectToActiveObject(CQA6JkmyMtO);
		if(!CQA6JkmyMtO)
		{
			if(CQIPC4J2XGZ.isMyControlObject()) 
			{
				sq_SendDestroyPacketPassiveObject(CQIPC4J2XGZ);
				break;
			}
		}
		if(CQA6JkmyMtO.isInDamagableState(CQIPC4J2XGZ))
			sq_SendHitObjectPacket(CQIPC4J2XGZ, CQA6JkmyMtO, 0, 0, CQA6JkmyMtO.getCurrentAnimation() ? sq_GetObjectHeight(CQA6JkmyMtO)/2:20);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKDIVISION, po_setState_DarkDivision);


function po_onEndCurrentAni_DarkDivision(CQRq2hQrtZ)
{
    local CQiliqh = CQRq2hQrtZ.getState();
    switch(CQiliqh)
    {
    case 12:
    case 21:
    case 11:
        if(CQRq2hQrtZ.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQRq2hQrtZ);
        break;
    default:
        if(CQRq2hQrtZ.isMyControlObject())
            CQRq2hQrtZ.addSetStatePacket(CQiliqh + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKDIVISION, po_onEndCurrentAni_DarkDivision);


function po_onAttack_DarkDivision(CQ18RIFXU, CQUBDCtsAJp, CQHFvfzQ, CQjpDU45om)
{
	onAttack_AddEncroach_1(CQ18RIFXU, CQUBDCtsAJp, CQHFvfzQ, CQjpDU45om, 100);
	local CQEQYEG = CQ18RIFXU.getState();
    switch(CQEQYEG)
    {
    case 10:
		if(CQ18RIFXU.isMyControlObject())
		{
			local CQ4zVZyqw = CQUBDCtsAJp.getXPos();
			local CQQ9W99jHum = CQUBDCtsAJp.getZPos() + (CQUBDCtsAJp.getCurrentAnimation() ? sq_GetObjectHeight(CQUBDCtsAJp)/2:20);
            local CQLN8vZ2 = sq_GetGlobalIntVector();
			sq_IntVectorClear(CQLN8vZ2);
			sq_IntVectorPush(CQLN8vZ2, CQ4zVZyqw);
			sq_IntVectorPush(CQLN8vZ2, CQQ9W99jHum);
			sq_IntVectorPush(CQLN8vZ2, sq_GetUniqueId(CQUBDCtsAJp));
			sq_IntVectorPush(CQLN8vZ2, sq_GetGroup(CQUBDCtsAJp));
			CQ18RIFXU.addSetStatePacket(12, CQLN8vZ2, STATE_PRIORITY_AUTO, false, "");
		}
		
		if(!CQ18RIFXU.isMyControlObject()) break;
		local CQlGOoaoId = CQ18RIFXU.getVar().get_vector(1);	
		local CQIalJU = CQ18RIFXU.getObjectManager();
		if (CQIalJU == null) break;
		for (local CQ7sI6fRy = 0; CQ7sI6fRy < CQIalJU.getCollisionObjectNumber(); CQ7sI6fRy++)
		{
			local CQrrlcCDX8U = CQIalJU.getCollisionObject(CQ7sI6fRy);
			if(CQrrlcCDX8U && CQrrlcCDX8U.isObjectType(OBJECTTYPE_ACTIVE) && CQ18RIFXU.getTeam() != CQrrlcCDX8U.getTeam() && CQrrlcCDX8U.isInDamagableState(CQ18RIFXU) && !isSameObject(CQUBDCtsAJp, CQrrlcCDX8U))
			{
				local CQCYLAey = sq_GetCNRDObjectToActiveObject(CQrrlcCDX8U);
				if(CQCYLAey && !CQCYLAey.isDead() && sq_GetDistanceObject(CQ18RIFXU, CQrrlcCDX8U, false) < CQlGOoaoId)
				{
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(SKILL_DARKDIVISION);
					sq_BinaryWriteDword(1);
					sq_BinaryWriteDword(CQ18RIFXU.getVar().get_vector(2));	
					sq_BinaryWriteDword(CQ18RIFXU.getVar().get_vector(0));	
					sq_BinaryWriteDword(sq_GetUniqueId(CQCYLAey));	
					sq_BinaryWriteDword(sq_GetGroup(CQCYLAey));	
					sq_SendCreatePassiveObjectPacket(CQ18RIFXU, 24384, 0, 0, 0, 0, CQ18RIFXU.getDirection());
				}
			}
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKDIVISION, po_onAttack_DarkDivision);


