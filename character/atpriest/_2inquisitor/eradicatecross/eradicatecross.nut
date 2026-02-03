
function appendage_onStart_EradicateCross(CQJ7FSyXFoc)
{
	
}

function checkExecutableSkill_EradicateCross(CQbI8rslMu)
{
	if (!CQbI8rslMu) return false;
	local CQV5JRV6 = CQbI8rslMu.sq_IsUseSkill(SKILL_ERADICATECROSS);
	
	if (CQV5JRV6)
	{
		CQbI8rslMu.sq_IntVectClear();
		CQbI8rslMu.sq_IntVectPush(0);
		CQbI8rslMu.sq_AddSetStatePacket(STATE_ERADICATECROSS, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_EradicateCross(CQYXmmOKFa)
{
	if (!CQYXmmOKFa) return false;
	return true;
}


function onSetState_EradicateCross(CQSAJaQEx3Ex, CQfumX3kE, CQuU2dF2fpD, CQMkibtG)
{
	if(!CQSAJaQEx3Ex) return;
	local CQn6RpzUKb = CQSAJaQEx3Ex.sq_GetVectorData(CQuU2dF2fpD, 0);
	CQSAJaQEx3Ex.setSkillSubState(CQn6RpzUKb);
	local CQp7DL4Rb = sq_GetSkillLevel(CQSAJaQEx3Ex, SKILL_ERADICATECROSS);

	CQSAJaQEx3Ex.sq_StopMove();
	switch(CQn6RpzUKb)
	{
	case 0:
		CQSAJaQEx3Ex.sq_SetCurrentAnimation(ANI_6_ERADICATECROSS_READY_BODY);
		if(CQSAJaQEx3Ex.isMyControlObject()) sq_flashScreen(CQSAJaQEx3Ex,80, 240, 0, 165, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 1:
		CQSAJaQEx3Ex.sq_SetCurrentAnimation(ANI_6_ERADICATECROSS_ATTACK1_BODY);
		CQSAJaQEx3Ex.sq_SetCurrentAttackInfo(ATK_ERADICATECROSS_ATTACK1);
		local CQ3Vv7GNPN1 = CQSAJaQEx3Ex.sq_GetBonusRateWithPassive(SKILL_ERADICATECROSS, STATE_ERADICATECROSS, 0,1.0);
		if(IsOnHolyFlame(CQSAJaQEx3Ex)) CQ3Vv7GNPN1 = (CQ3Vv7GNPN1 + CQ3Vv7GNPN1*CQSAJaQEx3Ex.sq_GetIntData(SKILL_ERADICATECROSS, 10)*0.01).tointeger();
		CQSAJaQEx3Ex.sq_SetCurrentAttackBonusRate(CQ3Vv7GNPN1);
		if(CQSAJaQEx3Ex.isMyControlObject()) sq_flashScreen(CQSAJaQEx3Ex,0, 240, 0, 165, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 2:
		CQSAJaQEx3Ex.sq_SetCurrentAnimation(ANI_6_ERADICATECROSS_ATTACK2_BODY);
		CQSAJaQEx3Ex.sq_SetCurrentAttackInfo(ATK_ERADICATECROSS_ATTACK2);
		local CQ3Vv7GNPN1 = CQSAJaQEx3Ex.sq_GetBonusRateWithPassive(SKILL_ERADICATECROSS, STATE_ERADICATECROSS, 1,1.0);
		if(IsOnHolyFlame(CQSAJaQEx3Ex)) CQ3Vv7GNPN1 = (CQ3Vv7GNPN1 + CQ3Vv7GNPN1*CQSAJaQEx3Ex.sq_GetIntData(SKILL_ERADICATECROSS, 10)*0.01).tointeger();
		CQSAJaQEx3Ex.sq_SetCurrentAttackBonusRate(CQ3Vv7GNPN1);
		if(CQSAJaQEx3Ex.isMyControlObject()) sq_flashScreen(CQSAJaQEx3Ex,0, 320, 0, 165, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		break;
	case 3:
		CQSAJaQEx3Ex.sq_SetCurrentAnimation(ANI_6_ERADICATECROSS_END_BODY);
		break;
	}
	CQSAJaQEx3Ex.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_EradicateCross(CQKpYi9viP)
{
	if(!CQKpYi9viP) return;
	if(!CQKpYi9viP.isMyControlObject()) return;
	local CQTQVHX9V7Ih = CQKpYi9viP.getSkillSubState();
	switch(CQTQVHX9V7Ih)
	{
	case 3:
		CQKpYi9viP.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQKpYi9viP.sq_IntVectClear();
		CQKpYi9viP.sq_IntVectPush(CQTQVHX9V7Ih + 1);
		CQKpYi9viP.sq_AddSetStatePacket(STATE_ERADICATECROSS, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onEndState_EradicateCross(CQszW5aAQ, CQ698zUWGIH)
{
	if(!CQszW5aAQ) return;
	if(CQ698zUWGIH != STATE_ERADICATECROSS)
		HolyFlameEnergyUse(CQszW5aAQ);
	
}

function onAttack_EradicateCross(CQeNItf8, CQXGlFAXaq, CQxEL2eI1aer, CQPwlTklY)
{
	if(!CQeNItf8 || CQPwlTklY)	return false;
	if(!IsOnHolyFlame(CQeNItf8)) 	return false;
	local CQ9xLr15LUp = CQeNItf8.getSkillSubState();
	local CQtdqASK = CQeNItf8.sq_GetBonusRateWithPassive(SKILL_ERADICATECROSS, STATE_ERADICATECROSS, CQ9xLr15LUp == 1 ? 0:1,1.0);
	CQtdqASK = (CQtdqASK + CQtdqASK*CQeNItf8.sq_GetIntData(SKILL_ERADICATECROSS, 10)*0.01).tointeger();
	Attack_HolyFlameAdd(CQeNItf8, CQXGlFAXaq, CQxEL2eI1aer, CQPwlTklY, CQtdqASK);		
	return true;
}

function onKeyFrameFlag_EradicateCross(CQBM3MrQy1, CQvHpj7j6bzM)
{
	if (!CQBM3MrQy1) return false;
	local CQDahQK2m = CQBM3MrQy1.getSkillSubState();
	local CQReGOopBBm = sq_GetSkillLevel(CQBM3MrQy1, SKILL_ERADICATECROSS);
	switch(CQDahQK2m)
	{
	case 1:
		switch(CQvHpj7j6bzM)
		{
		case 401:
			if(!CQBM3MrQy1.isMyControlObject()) break;
			sq_SetMyShake(CQBM3MrQy1, 3, 100);	
			break;
		case 402:	
			if(!CQBM3MrQy1.isMyControlObject()) break;
			sq_flashScreen(CQBM3MrQy1,0, 0, 80, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			
			local CQiYbVvn = CQBM3MrQy1.sq_GetBonusRateWithPassive(SKILL_ERADICATECROSS, STATE_ERADICATECROSS, 2,1.0);
			if(IsOnHolyFlame(CQBM3MrQy1)) CQiYbVvn = (CQiYbVvn + CQiYbVvn*CQBM3MrQy1.sq_GetIntData(SKILL_ERADICATECROSS, 10)*0.01).tointeger();
			local CQMvFR8REP = 2000;	
			local CQhgbmLFd78 = CQBM3MrQy1.sq_GetIntData(SKILL_ERADICATECROSS, 4);				
			local CQp3Naqyez = 20;	
			
			CQBM3MrQy1.sq_StartWrite();
			CQBM3MrQy1.sq_WriteDword(SKILL_ERADICATECROSS);
			CQBM3MrQy1.sq_WriteDword(CQiYbVvn);
			CQBM3MrQy1.sq_WriteDword(CQhgbmLFd78);
			CQBM3MrQy1.sq_WriteDword(CQMvFR8REP);
			CQBM3MrQy1.sq_WriteDword(CQp3Naqyez);
			CQBM3MrQy1.sq_SendCreatePassiveObjectPacket(24382, 0, 250, 0, 0);
			
			break;
		}
		return true;
	case 2:
		switch(CQvHpj7j6bzM)
		{
		case 405:	
			if(!CQBM3MrQy1.isMyControlObject()) break;
			sq_flashScreen(CQBM3MrQy1,50, 40, 50, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQBM3MrQy1, 17, 200);
			break;
		case 406:	
			if(!CQBM3MrQy1.isMyControlObject()) break;
			for(local CQ3LtXgfJIjM = 0; CQ3LtXgfJIjM < CQBM3MrQy1.getMyPassiveObjectCount(24382); CQ3LtXgfJIjM++)
			{
				local CQqO9dBBv = CQBM3MrQy1.getMyPassiveObject(24382,CQ3LtXgfJIjM);
				if(!CQqO9dBBv) continue;
				if(CQqO9dBBv.getVar("skill").get_vector(0) != SKILL_ERADICATECROSS) continue;
				if(CQqO9dBBv.getVar().get_vector(0) == 2) continue;
				if(CQqO9dBBv.isMyControlObject())
					CQqO9dBBv.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
			}
			break;
		}
		return true;
	}
	return true;
}



function po_setCustomData_EradicateCross(CQKtPbOPOqY, CQTbxpwc)
{
    CQKtPbOPOqY.getVar().push_vector(CQTbxpwc.readDword());	
    CQKtPbOPOqY.getVar().push_vector(CQTbxpwc.readDword());	
    CQKtPbOPOqY.getVar().push_vector(CQTbxpwc.readDword());	
    CQKtPbOPOqY.getVar().push_vector(CQTbxpwc.readDword());	

    local CQshXKj8u3 = sq_GetCustomAttackInfo(CQKtPbOPOqY, 113);
    sq_SetCurrentAttackBonusRate(CQshXKj8u3, CQKtPbOPOqY.getVar().get_vector(0));
    sq_SetCurrentAttackInfo(CQKtPbOPOqY, CQshXKj8u3);

    if(CQKtPbOPOqY.isMyControlObject())
        CQKtPbOPOqY.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ERADICATECROSS, po_setCustomData_EradicateCross);


function po_onTimeEvent_EradicateCross(CQ64z7GXCU3T, CQeZZYyeq, CQXPwuxlF1Y)
{
    switch(CQeZZYyeq)
    {
    case 0:
		CQ64z7GXCU3T.resetHitObjectList();
        break;
    case 1:
        if(CQ64z7GXCU3T.isMyControlObject())
            CQ64z7GXCU3T.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ERADICATECROSS, po_onTimeEvent_EradicateCross);


function po_onEndCurrentAni_EradicateCross(CQxy5H55)
{
    local CQPna5HaaS = CQxy5H55.getState();
    switch(CQPna5HaaS)
    {
    case 10:
    case 11:
        break;
    case 12:
        if(CQxy5H55.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQxy5H55);
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ERADICATECROSS, po_onEndCurrentAni_EradicateCross);


function po_procAppend_EradicateCross(CQ9kjzuqM92A)
{
    local CQt6Htcjc = CQ9kjzuqM92A.getState();
    switch(CQt6Htcjc)
    {
    case 10:
		if(CQ9kjzuqM92A.sq_GetParentState() != STATE_ERADICATECROSS && CQ9kjzuqM92A.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQ9kjzuqM92A);
        break;
    }
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ERADICATECROSS, po_procAppend_EradicateCross);


function po_onAttack_EradicateCross(CQBCUFCHKPd, CQvSH2so, CQDiUTmnPw, CQRoMeRM5IH3)
{
 local CQiquAVDU = CQBCUFCHKPd.getState();
    switch(CQiquAVDU)
    {
    case 10:
    case 11:
		if(sq_IsHoldable(CQBCUFCHKPd,CQvSH2so) && !sq_IsFixture(CQvSH2so) && !CNSquirrelAppendage.sq_IsAppendAppendage(CQvSH2so, "character/atpriest/_2inquisitor/eradicatecross/ap_eradicatecross.nut"))
		{
			local CQ1lfMIbVqB = CNSquirrelAppendage.sq_AppendAppendage(CQvSH2so, CQBCUFCHKPd, SKILL_ERADICATECROSS, false, "character/atpriest/_2inquisitor/eradicatecross/ap_eradicatecross.nut", true);				 
			if(CQ1lfMIbVqB) 
			{
				sq_HoldAndDelayDie(CQvSH2so, CQBCUFCHKPd, true, true, true, 0, 0, ENUM_DIRECTION_NEUTRAL , CQ1lfMIbVqB);
				sq_MoveToAppendageForce(CQvSH2so, CQBCUFCHKPd, CQBCUFCHKPd, 0, 0, -CQvSH2so.getZPos(), 20, true, CQ1lfMIbVqB);
				CQvSH2so.setCurrentDirection(sq_GetOppositeDirection(CQBCUFCHKPd.getDirection()));
			}
		}
        break;
    }
	local CQj8ShTflE = CQBCUFCHKPd.getTopCharacter();
	if(CQj8ShTflE) Attack_HolyFlameAdd(CQj8ShTflE, CQvSH2so, null, CQRoMeRM5IH3, CQBCUFCHKPd.getVar().get_vector(0));	
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(STATE_ERADICATECROSS, po_onAttack_EradicateCross);

