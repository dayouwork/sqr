
function checkExecutableSkill_EssenceOfPhlege(CQKxxzRfh)
{
	if (!CQKxxzRfh) return false;
	local CQn6qL9ynQJN = CQKxxzRfh.sq_IsUseSkill(SKILL_ESSENCEOFPHLEGE);
	
	if (CQn6qL9ynQJN)
	{
		CQKxxzRfh.sq_IntVectClear();
		CQKxxzRfh.sq_IntVectPush(CQKxxzRfh.getZPos() > 5 ? 1:((sq_GetSkillLevel(CQKxxzRfh, SKILL_POURESSENCE) > 0 && CQKxxzRfh.sq_GetInputDirection(0) == CQKxxzRfh.getDirection()) ? 2:0));
		CQKxxzRfh.sq_AddSetStatePacket(STATE_ESSENCEOFPHLEGE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_EssenceOfPhlege(CQBQRtnYKd)
{
	if (!CQBQRtnYKd) return false
	return true;
}

function onSetState_EssenceOfPhlege(CQvzSFd9btjh, CQD9Y3XCP, CQRNSTar58Y, CQiGYrmz)
{
	if(!CQvzSFd9btjh) return;
	local CQ1EVAR6VZ = CQvzSFd9btjh.sq_GetVectorData(CQRNSTar58Y, 0);
	CQvzSFd9btjh.setSkillSubState(CQ1EVAR6VZ);
	local CQUwrMSIl63s = sq_GetSkillLevel(CQvzSFd9btjh, SKILL_ESSENCEOFPHLEGE);
	
	switch(CQ1EVAR6VZ)
	{
	case 0:
		CQvzSFd9btjh.sq_StopMove();
		CQvzSFd9btjh.sq_SetCurrentAnimation(ANI_6_ESSENCEOFPHLEGE_BODY);
		if(IsOnHolyFlame(CQvzSFd9btjh))
			CQvzSFd9btjh.sq_AddStateLayerAnimation(4,CQvzSFd9btjh.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/essenceofphlege_body.ani"), 0, 0);
		
		break;
	case 1:		
		CQvzSFd9btjh.sq_PlaySound("PW_ESSENCE_PHLEGE");
		CQvzSFd9btjh.sq_SetCurrentAnimation(ANI_6_ESSENCEOFPHLEGEAIR_BODY);
		if(IsOnHolyFlame(CQvzSFd9btjh))
			CQvzSFd9btjh.sq_AddStateLayerAnimation(4,CQvzSFd9btjh.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/essenceofphlegeair_body.ani"), 0, 0);
		
		break;
	case 2:		
		CQvzSFd9btjh.sq_StopMove();
		CQvzSFd9btjh.sq_SetCurrentAnimation(sq_getJob(CQvzSFd9btjh) == 9 ? ANI_6_MALLEUSMALEFICARUM:ANI_6_POURESSENCE_BODY);
		CQvzSFd9btjh.setShowEquipmentLayer(10, false);
		break;
	}
	CQvzSFd9btjh.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_EssenceOfPhlege(CQHx7jrQG)
{
	if(!CQHx7jrQG) return;
	if(!CQHx7jrQG.isMyControlObject()) return;
	CQHx7jrQG.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onEndState_EssenceOfPhlege(CQjdIQTkdKf, CQQMlO2Kej)
{
	if(!CQjdIQTkdKf) return;
	if(CQjdIQTkdKf.getSkillSubState() == 2)
		CQjdIQTkdKf.setShowEquipmentLayer(10, true);
}

function onChangeSkillEffect_EssenceOfPhlege(CQLHLBDp2ml8, CQlsTRWjY, CQIrKm72Lgn)
{
	if(!CQLHLBDp2ml8) return;
	if(CQlsTRWjY != SKILL_ESSENCEOFPHLEGE) return;
	local CQ7WqsLF = CQIrKm72Lgn.readDword();
	
}

function onKeyFrameFlag_EssenceOfPhlege(CQrv3XpnyD, CQCgpdbR6d6n)
{
	if (!CQrv3XpnyD) return false;
	local CQc3gb9Bm = CQrv3XpnyD.getSkillSubState();
	local CQALFpZyDCh = sq_GetSkillLevel(CQrv3XpnyD, SKILL_ESSENCEOFPHLEGE);
	local CQdOb4QY = CQrv3XpnyD.sq_GetBonusRateWithPassive(SKILL_ESSENCEOFPHLEGE, STATE_ESSENCEOFPHLEGE, 1,1.0);
	local CQytFlh9Ee = CQrv3XpnyD.sq_GetIntData(SKILL_ESSENCEOFPHLEGE, 3);		
	local CQNbvWNPMZZI = CQrv3XpnyD.sq_GetIntData(SKILL_ESSENCEOFPHLEGE, 4);		
	local CQbhBDPrr = CQrv3XpnyD.sq_GetIntData(SKILL_ESSENCEOFPHLEGE, 9);		
	
	switch(CQCgpdbR6d6n)
	{
	case 403:
		if(CQrv3XpnyD.isMyControlObject())
		{
			CQrv3XpnyD.sq_StartWrite();
			CQrv3XpnyD.sq_WriteDword(SKILL_ESSENCEOFPHLEGE);
			CQrv3XpnyD.sq_WriteDword(CQc3gb9Bm);
			CQrv3XpnyD.sq_WriteDword(CQdOb4QY);
			CQrv3XpnyD.sq_WriteDword(CQytFlh9Ee);
			CQrv3XpnyD.sq_WriteDword(CQNbvWNPMZZI);
			CQrv3XpnyD.sq_WriteDword(CQbhBDPrr);
			CQrv3XpnyD.sq_WriteDword(CQrv3XpnyD.sq_GetIntData(SKILL_ESSENCEOFPHLEGE, 8));
			CQrv3XpnyD.sq_SendCreatePassiveObjectPacket(24382, 0, CQc3gb9Bm == 0 ? 56:38, 0, CQc3gb9Bm == 0 ? 95:(sq_getJob(CQrv3XpnyD) == 9 ? 0:89));
		}
		return true;
	case 402:	
		if(CQrv3XpnyD.isMyControlObject())
		{
			CQrv3XpnyD.sq_StartWrite();
			CQrv3XpnyD.sq_WriteDword(SKILL_ESSENCEOFPHLEGE);
			CQrv3XpnyD.sq_WriteDword(CQc3gb9Bm);
			CQrv3XpnyD.sq_WriteDword(CQdOb4QY);
			CQrv3XpnyD.sq_WriteDword(CQytFlh9Ee);
			CQrv3XpnyD.sq_WriteDword(CQNbvWNPMZZI);
			CQrv3XpnyD.sq_WriteDword(CQbhBDPrr);
			CQrv3XpnyD.sq_WriteDword(CQrv3XpnyD.sq_GetIntData(SKILL_ESSENCEOFPHLEGE, 8));
			CQrv3XpnyD.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
		}
		return true;
	}
	return true;
}



function po_setCustomData_EssenceOfPhlege(CQF4t1wzKQ2, CQgZ9kkZ)
{
	local CQoPPeHsOj = CQgZ9kkZ.readDword();
	switch(CQoPPeHsOj)
	{
	case 0:
	case 1:
		CQF4t1wzKQ2.getVar().push_vector(CQgZ9kkZ.readDword());	
		CQF4t1wzKQ2.getVar().push_vector(CQgZ9kkZ.readDword());	
		CQF4t1wzKQ2.getVar().push_vector(CQgZ9kkZ.readDword());	
		CQF4t1wzKQ2.getVar().push_vector(CQgZ9kkZ.readDword());	
		CQF4t1wzKQ2.getVar().push_vector(CQgZ9kkZ.readDword());	
		
		sq_SetCurrentAttackInfoFromCustomIndex(CQF4t1wzKQ2, 38);
		if(CQF4t1wzKQ2.isMyControlObject())
			CQF4t1wzKQ2.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 2:
		setCurrentAnimationFromCutomIndex(CQF4t1wzKQ2, 58);
		sq_SetCurrentAttackInfoFromCustomIndex(CQF4t1wzKQ2, 38);
		CQF4t1wzKQ2.getVar().push_vector(CQgZ9kkZ.readDword());	
		CQF4t1wzKQ2.getVar().push_vector(CQgZ9kkZ.readDword());	
		CQF4t1wzKQ2.getVar().push_vector(CQgZ9kkZ.readDword());	
		CQF4t1wzKQ2.getVar().push_vector(CQgZ9kkZ.readDword());	
		CQF4t1wzKQ2.getVar().push_vector(CQgZ9kkZ.readDword());	
        break;
	}
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ESSENCEOFPHLEGE, po_setCustomData_EssenceOfPhlege);


function po_setState_EssenceOfPhlege(CQ2uzPuQ4mIf, CQmUZNc4u, CQJkzg6JCRH)
{
    switch(CQmUZNc4u)
    {
    case 10:
	setCurrentAnimationFromCutomIndex(CQ2uzPuQ4mIf, 47);
	CQ2uzPuQ4mIf.sq_SetMoveParticle( "particle/throw.ptl", 0.0, 0.0);
        break;
    case 11:
		CQ2uzPuQ4mIf.sq_RemoveMoveParticle();
		setCurrentAnimationFromCutomIndex(CQ2uzPuQ4mIf, 51);
		sq_SetCurrentAttackInfoFromCustomIndex(CQ2uzPuQ4mIf, 38);
        break;
    case 12:
		CQ2uzPuQ4mIf.sq_RemoveMoveParticle();
		sq_SetCurrentAttackInfoFromCustomIndex(CQ2uzPuQ4mIf, 38);
		sq_setCurrentAxisPos(CQ2uzPuQ4mIf, 2, 0);
		local CQ56ZqJq = "passiveobject/changqing_751675335_new/atpriest/animation/atessenceofphlege/bottom/essencebottom_03_ex.ani";
		local CQwCwIijFDVi = CQ2uzPuQ4mIf.getVar().GetAnimationMap("12", CQ56ZqJq);
		CQ2uzPuQ4mIf.setCurrentAnimation(CQwCwIijFDVi);
		local CQZV4Cf19 = "passiveobject/changqing_751675335_new/atpriest/animation/atessenceofphlege/phlegeboombottom_01.ani";
		sq_CreateDrawOnlyObject(CQ2uzPuQ4mIf, CQZV4Cf19, 1, true);
		CQ2uzPuQ4mIf.setTimeEvent(0, CQ2uzPuQ4mIf.getVar().get_vector(3), 1, false);	
		
		local CQzDEfCoaW5 = CQ2uzPuQ4mIf.getTopCharacter();
		
		if(CQ2uzPuQ4mIf.isMyControlObject())
			sq_SendCreatePassiveObjectPacket(CQ2uzPuQ4mIf, 26415, 0, 0, 0, 0, CQ2uzPuQ4mIf.getDirection());
        break;
    case 13:	
		CQ2uzPuQ4mIf.sq_RemoveMoveParticle();
		sq_setCurrentAxisPos(CQ2uzPuQ4mIf, 2, 0);
		local CQOojUsn = sq_GetCustomAttackInfo(CQ2uzPuQ4mIf, 41);
		sq_SetCurrentAttackBonusRate(CQOojUsn, CQ2uzPuQ4mIf.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQ2uzPuQ4mIf, CQOojUsn);
		CQ2uzPuQ4mIf.sq_PlaySound("ESSENCE_PHLEGE_EXP");
		
        local CQwCwIijFDVi = CQ2uzPuQ4mIf.getCustomAnimation(48);
        local CQWlUZgDKeAL = CQ2uzPuQ4mIf.getVar().get_vector(4) / 100.0;
        CQwCwIijFDVi.setImageRateFromOriginal(CQWlUZgDKeAL, CQWlUZgDKeAL);
        CQwCwIijFDVi.setAutoLayerWorkAnimationAddSizeRate(CQWlUZgDKeAL);
        sq_SetAttackBoundingBoxSizeRate(CQwCwIijFDVi, CQWlUZgDKeAL, CQWlUZgDKeAL, CQWlUZgDKeAL);
        CQ2uzPuQ4mIf.setCurrentAnimation(CQwCwIijFDVi);
		if(CQ2uzPuQ4mIf.isMyControlObject())
			sq_SetMyShake(CQ2uzPuQ4mIf, 5, 200);
		local CQZV4Cf19 = "passiveobject/changqing_751675335_new/atpriest/animation/atessenceofphlege/bottom/largeboom2bottom_06.ani";
		sq_CreateDrawOnlyObject(CQ2uzPuQ4mIf, CQZV4Cf19, 2, true);
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ESSENCEOFPHLEGE, po_setState_EssenceOfPhlege);


function po_onTimeEvent_EssenceOfPhlege(CQYBnvWctT4, CQSFMolV, CQfpuJ3PUJ)
{
	switch(CQSFMolV)
	{
	case 0:
		if(CQYBnvWctT4.getVar("EssenceOfPhlegeObj").size_vector() > 0)
		{
			local CQuQd6FeSjAY = CQYBnvWctT4.getVar("EssenceOfPhlegeObj").get_vector(0);
			local CQMxAct7l = CQYBnvWctT4.getVar("EssenceOfPhlegeObj").get_vector(1);
			local CQbdcyzZpG = sq_GetObject(CQYBnvWctT4, CQuQd6FeSjAY, CQMxAct7l);
			if(CQbdcyzZpG)
				CQbdcyzZpG.sendDestroyPacket(true);
		}
		if(CQYBnvWctT4.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQYBnvWctT4);
		break;
	}
	return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ESSENCEOFPHLEGE,po_onTimeEvent_EssenceOfPhlege);


function po_onEndCurrentAni_EssenceOfPhlege(CQnlrk18x6M)
{
    if(CQnlrk18x6M.isMyControlObject() && CQnlrk18x6M.getState() !=12)
		sq_SendDestroyPacketPassiveObject(CQnlrk18x6M);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ESSENCEOFPHLEGE, po_onEndCurrentAni_EssenceOfPhlege);


function po_procAppend_EssenceOfPhlege(CQpgjJAQvG)
{
    local CQX9F4TKo = CQpgjJAQvG.getState();
    switch(CQX9F4TKo)
    {
    case 10:
        if(CQpgjJAQvG.getZPos() == 0 && CQpgjJAQvG.isMyControlObject())
			CQpgjJAQvG.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 12:
		if(CQpgjJAQvG.getVar("EssenceOfPhlegeObj").size_vector() > 0)
		{
			local CQf3ENaJw = sq_GetObject(CQpgjJAQvG, CQpgjJAQvG.getVar("EssenceOfPhlegeObj").get_vector(0), CQpgjJAQvG.getVar("EssenceOfPhlegeObj").get_vector(1));
			if(!CQf3ENaJw && CQpgjJAQvG.isMyControlObject())
			{
				print("proc_ Have no obj")
				sq_SendDestroyPacketPassiveObject(CQpgjJAQvG);
			}
			if(CQf3ENaJw && CQf3ENaJw.getZPos() == 2)
			{
				CQf3ENaJw.sendDestroyPacket(true);
				if(CQpgjJAQvG.isMyControlObject())
					CQpgjJAQvG.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, "");
			}
		}
		local CQPUbEVEV = CQpgjJAQvG.getObjectManager();
		if(!CQPUbEVEV || CQpgjJAQvG.getVar("EssenceOfPhlegeObj").size_vector() != 0) return;
		for(local CQ9kFZIjQPV = 0; CQ9kFZIjQPV < CQPUbEVEV.getCollisionObjectNumber(); CQ9kFZIjQPV++)
		{
			local CQv6b8q2 = CQPUbEVEV.getCollisionObject(CQ9kFZIjQPV);
			local CQD7BvgGdz51 = CQv6b8q2.getCollisionObjectIndex();
			if(CQD7BvgGdz51 == 26414 && CQpgjJAQvG.getXPos() == CQv6b8q2.getXPos() && CQpgjJAQvG.getYPos() == CQv6b8q2.getYPos())
			{
				CQpgjJAQvG.getVar("EssenceOfPhlegeObj").clear_vector();
				CQpgjJAQvG.getVar("EssenceOfPhlegeObj").push_vector(sq_GetGroup(CQv6b8q2));
				CQpgjJAQvG.getVar("EssenceOfPhlegeObj").push_vector(sq_GetUniqueId(CQv6b8q2));
			}
		}
        break;
    }
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ESSENCEOFPHLEGE, po_procAppend_EssenceOfPhlege);














