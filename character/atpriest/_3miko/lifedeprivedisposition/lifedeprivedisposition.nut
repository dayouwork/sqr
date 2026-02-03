
function checkExecutableSkill_LifeDepriveDisposition(CQGbrPKyX)
{
	if (!CQGbrPKyX) return false;
	local CQhh7NoYmak = CQGbrPKyX.sq_IsUseSkill(SKILL_LIFEDEPRIVEDISPOSITION);
	
	if (CQhh7NoYmak)
	{
		CQGbrPKyX.sq_IntVectClear();
		CQGbrPKyX.sq_IntVectPush(0);
		CQGbrPKyX.sq_AddSetStatePacket(STATE_LIFEDEPRIVEDISPOSITION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_LifeDepriveDisposition(CQpjIgv9)
{
	if (!CQpjIgv9) return false;
	return true;
}

function onEndState_LifeDepriveDisposition(CQ357q8P8m, CQqXIIIrppVl)
{
	if(!CQ357q8P8m) return;
	if(CQqXIIIrppVl == STATE_LIFEDEPRIVEDISPOSITION) return;
	
	local CQsSTCqzN = CQ357q8P8m.getVar("RosaryPassive").get_obj_vector(0);
	CQsSTCqzN = sq_GetCNRDObjectToCollisionObject(CQsSTCqzN);
	if(CQsSTCqzN)
		CQsSTCqzN.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}

function onKeyFrameFlag_LifeDepriveDisposition(CQ6iKfhZ, CQemqUNsJD)
{
	if (!CQ6iKfhZ) return false;
	local CQXT3EPlRNfZ = CQ6iKfhZ.getVar("aniSpeedRate").getFloat(0);
	local CQx7pZw4O = CQ6iKfhZ.getSkillSubState();
	local CQPVg84J4Az = sq_GetSkillLevel(CQ6iKfhZ, SKILL_LIFEDEPRIVEDISPOSITION);
	switch(CQemqUNsJD)
	{
	case 0:
		if(CQx7pZw4O == 2)
		{
			local CQ9DovGq = CQ6iKfhZ.getVar("RosaryPassive").get_obj_vector(0);
			CQ9DovGq = sq_GetCNRDObjectToCollisionObject(CQ9DovGq);
			if(CQ9DovGq)
				CQ9DovGq.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		}
		else if(CQx7pZw4O == 3 && CQ6iKfhZ.isMyControlObject())	
		{
			CQ6iKfhZ.sq_StartWrite();
			CQ6iKfhZ.sq_WriteDword(SKILL_LIFEDEPRIVEDISPOSITION);
			CQ6iKfhZ.sq_WriteDword(sq_GetIntData(CQ6iKfhZ, SKILL_LIFEDEPRIVEDISPOSITION, 9) == 0 ? 1:2);
			CQ6iKfhZ.sq_WriteDword(CQ6iKfhZ.sq_GetBonusRateWithPassive(SKILL_LIFEDEPRIVEDISPOSITION, STATE_LIFEDEPRIVEDISPOSITION, 1, 1.0));
			CQ6iKfhZ.sq_WriteDword(sq_GetIntData(CQ6iKfhZ, SKILL_LIFEDEPRIVEDISPOSITION, 7));
			CQ6iKfhZ.sq_SendCreatePassiveObjectPacket(24382, 0, CQ6iKfhZ.sq_GetIntData(SKILL_LIFEDEPRIVEDISPOSITION, 0), 1, sq_GetIntData(CQ6iKfhZ, SKILL_LIFEDEPRIVEDISPOSITION, 9) == 0 ? 100:0);
		}
		return true;
	case 1:	
		return true;
	case 404:
		if(sq_GetIntData(CQ6iKfhZ, SKILL_LIFEDEPRIVEDISPOSITION, 9) == 0)
			CQ6iKfhZ.setTimeEvent(1, (100.0/CQXT3EPlRNfZ).tointeger(), 6, true);
		else	
		{
			CQ6iKfhZ.sq_StartWrite();
			CQ6iKfhZ.sq_WriteDword(SKILL_LIFEDEPRIVEDISPOSITION);
			CQ6iKfhZ.sq_WriteDword(3);
			CQ6iKfhZ.sq_WriteDword(CQ6iKfhZ.sq_GetBonusRateWithPassive(SKILL_LIFEDEPRIVEDISPOSITION, STATE_LIFEDEPRIVEDISPOSITION, 0, 1.0));
			CQ6iKfhZ.sq_WriteDword(sq_GetIntData(CQ6iKfhZ, SKILL_LIFEDEPRIVEDISPOSITION, 7));
			CQ6iKfhZ.sq_WriteDword(6);
			CQ6iKfhZ.sq_SendCreatePassiveObjectPacket(24382, 0, CQ6iKfhZ.sq_GetIntData(SKILL_LIFEDEPRIVEDISPOSITION, 0), 1, 0);
		}
		return true;
	}
	return true;
}

function onEndCurrentAni_LifeDepriveDisposition(CQtogoyjCx)
{
	if(!CQtogoyjCx) return;
	if(!CQtogoyjCx.isMyControlObject()) return;
	local CQBqFJx1TOMR = CQtogoyjCx.getSkillSubState();
	switch(CQBqFJx1TOMR)
	{
	case 3:
		CQtogoyjCx.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQtogoyjCx.sq_IntVectClear();
		CQtogoyjCx.sq_IntVectPush(CQBqFJx1TOMR + 1);
		CQtogoyjCx.sq_AddSetStatePacket(STATE_LIFEDEPRIVEDISPOSITION, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onTimeEvent_LifeDepriveDisposition(CQvlv65oo, CQD8BcHn9l7, CQRBtyUf)
{
	if(!CQvlv65oo) return;
	if(!CQvlv65oo.isMyControlObject()) return;
	switch(CQD8BcHn9l7)
	{
	case 1:
		local CQiF9GfDM4 = [0,0,-8,12,10,21,-2]
		local CQ1pt3CycmFw = [0,0,0,0,-10,0,-2]
		CQvlv65oo.sq_StartWrite();
		CQvlv65oo.sq_WriteDword(SKILL_LIFEDEPRIVEDISPOSITION);
		CQvlv65oo.sq_WriteDword(0);
		CQvlv65oo.sq_WriteDword(CQvlv65oo.sq_GetBonusRateWithPassive(SKILL_LIFEDEPRIVEDISPOSITION, STATE_LIFEDEPRIVEDISPOSITION, 0, 1.0));
		CQvlv65oo.sq_WriteDword(CQiF9GfDM4[CQRBtyUf]);
		CQvlv65oo.sq_WriteDword(CQ1pt3CycmFw[CQRBtyUf]);
		CQvlv65oo.sq_SendCreatePassiveObjectPacket(24382, 0, -38, -1, 68);
		break;
	}
}


function po_setCustomData_LifeDepriveDisposition(CQUw8lscs, CQHeOWmVg1X)
{
	local CQhczSRPtnQ4 = CQHeOWmVg1X.readDword();
	if(CQhczSRPtnQ4 == 0)
	{
		local CQpfZ1ScZ = CQHeOWmVg1X.readDword();
		local CQ31wkr7UNi = (CQHeOWmVg1X.readDword()).tofloat();
		local CQqJ4wTZ = (CQHeOWmVg1X.readDword()).tofloat();
		local CQssEP2elAOa = sq_GetCustomAttackInfo(CQUw8lscs, 90);
		sq_SetCurrentAttackBonusRate(CQssEP2elAOa, CQpfZ1ScZ);
		sq_SetCurrentAttackInfo(CQUw8lscs, CQssEP2elAOa);
		setCurrentAnimationFromCutomIndex(CQUw8lscs, 131);
		CQUw8lscs.sq_SetMoveParticle( "particle/exorcismus.ptl", CQqJ4wTZ, CQ31wkr7UNi);
		sq_SetSpeedToMoveParticle(CQUw8lscs, 0, 1850);
		CQUw8lscs.setCustomRotate(true, sq_ToRadian(CQ31wkr7UNi));
		CQUw8lscs.setTimeEvent(0,180,1,false);
		
		CQUw8lscs.getVar().setFloat(0, CQqJ4wTZ);
	}
	else if(CQhczSRPtnQ4 == 1)
	{
		local CQssEP2elAOa = sq_GetCustomAttackInfo(CQUw8lscs, 91);
		sq_SetCurrentAttackBonusRate(CQssEP2elAOa, CQHeOWmVg1X.readDword());
		sq_SetCurrentAttackInfo(CQUw8lscs, CQssEP2elAOa);
		setCurrentAnimationFromCutomIndex(CQUw8lscs, 137);
		changeObjectAnimationSize(CQUw8lscs, CQHeOWmVg1X.readDword()*0.01);
		if(!CQUw8lscs.isMyControlObject()) return;
		sq_flashScreen(CQUw8lscs,0, 0, 125, 100, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQUw8lscs, 3, 150);
	}
	else if(CQhczSRPtnQ4 == 2)	
	{
		local CQssEP2elAOa = sq_GetCustomAttackInfo(CQUw8lscs, 91);
		sq_SetCurrentAttackBonusRate(CQssEP2elAOa, CQHeOWmVg1X.readDword());
		sq_SetCurrentAttackInfo(CQUw8lscs, CQssEP2elAOa);
		setCurrentAnimationFromCutomIndex(CQUw8lscs, 136);
		changeObjectAnimationSize(CQUw8lscs, CQHeOWmVg1X.readDword()*0.01);
		if(!CQUw8lscs.isMyControlObject()) return;
		sq_flashScreen(CQUw8lscs,0, 0, 125, 100, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQUw8lscs, 3, 150);
	}
	else if(CQhczSRPtnQ4 == 3)	
	{
		local CQssEP2elAOa = sq_GetCustomAttackInfo(CQUw8lscs, 92);
		sq_SetCurrentAttackBonusRate(CQssEP2elAOa, CQHeOWmVg1X.readDword());
		sq_SetCurrentAttackInfo(CQUw8lscs, CQssEP2elAOa);
		setCurrentAnimationFromCutomIndex(CQUw8lscs, 138);
		changeObjectAnimationSize(CQUw8lscs, CQHeOWmVg1X.readDword()*0.01);
		local CQx2GsLmH6 = CQHeOWmVg1X.readDword();
		local CQPKnCphfQIV = CQUw8lscs.getCurrentAnimation().getDelaySum(0, 9)/CQx2GsLmH6;
		CQUw8lscs.setTimeEvent(1, CQPKnCphfQIV, CQx2GsLmH6, true);
	}
	print(CQhczSRPtnQ4)
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_LIFEDEPRIVEDISPOSITION, po_setCustomData_LifeDepriveDisposition);


function po_onTimeEvent_LifeDepriveDisposition(CQ9IMfbHI, CQtWun9i33H, CQBvdEZb)
{
    switch(CQtWun9i33H)
    {
    case 0:
        if(CQ9IMfbHI.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQ9IMfbHI);
        break;
    case 1:
        CQ9IMfbHI.resetHitObjectList();
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_LIFEDEPRIVEDISPOSITION, po_onTimeEvent_LifeDepriveDisposition);


function po_onEndCurrentAni_LifeDepriveDisposition(CQvhyZQMXp)
{
    if(CQvhyZQMXp.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQvhyZQMXp);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_LIFEDEPRIVEDISPOSITION, po_onEndCurrentAni_LifeDepriveDisposition);


function po_onAttack_LifeDepriveDisposition(CQD4d8hDk1rj, CQRZAvMvD, CQiXciAd8Dp, CQ1AXJeV)
{
	onAttack_TalismanChange(CQD4d8hDk1rj, CQRZAvMvD, CQiXciAd8Dp, CQ1AXJeV);
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_LIFEDEPRIVEDISPOSITION, po_onAttack_LifeDepriveDisposition);
