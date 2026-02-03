
function checkExecutableSkill_WheelOfPunishment(CQ7Svg7okR)
{
	if (!CQ7Svg7okR) return false;
	local CQcs6FKV7 = CQ7Svg7okR.sq_IsUseSkill(SKILL_WHEELOFPUNISHMENT);
	
	if (CQcs6FKV7)
	{
		CQ7Svg7okR.sq_IntVectClear();
		CQ7Svg7okR.sq_IntVectPush(0);
		CQ7Svg7okR.sq_AddSetStatePacket(STATE_WHEELOFPUNISHMENT, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_WheelOfPunishment(CQioERbct9FD)
{
	if (!CQioERbct9FD) return false;
	return true;
}

function onAttack_WheelOfPunishment(CQLreXDc, CQmZji38, CQJPEJFXbH, CQkSh5ysPhsd)
{
	if(!CQLreXDc || CQkSh5ysPhsd)	return false;
	if(!IsOnHolyFlame(CQLreXDc)) 	return false;
	local CQwiGxxl5 = CQLreXDc.getSkillSubState();
	local CQLmnt55iFGK = CQLreXDc.sq_GetBonusRateWithPassive(SKILL_WHEELOFPUNISHMENT, STATE_WHEELOFPUNISHMENT, 0,1.0);
	Attack_HolyFlameAdd(CQLreXDc, CQmZji38, CQJPEJFXbH, CQkSh5ysPhsd, CQLmnt55iFGK);		
	return true;
}

function onEndState_WheelOfPunishment(CQlTMFEaV, CQI7u3nqlyC)
{
	if(!CQlTMFEaV) return;
	if(CQI7u3nqlyC != STATE_WHEELOFPUNISHMENT)
		HolyFlameEnergyUse(CQlTMFEaV);
}

function onEndCurrentAni_WheelOfPunishment(CQ7VdTdj)
{
	if(!CQ7VdTdj) return;
	if(!CQ7VdTdj.isMyControlObject()) return;
	CQ7VdTdj.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_WheelOfPunishment(CQrDArXJd9, CQCodVaoeroc, CQcqAfUn2)
{
	if(!CQrDArXJd9) return;
	if(CQCodVaoeroc != SKILL_WHEELOFPUNISHMENT) return;
	local CQAlxUM1v7P = CQcqAfUn2.readDword();
	
}

function onKeyFrameFlag_WheelOfPunishment(CQd8XaSD, CQyBeZryhK)
{
	if (!CQd8XaSD) return false;
	local CQNF69TfykUp = sq_GetSkillLevel(CQd8XaSD, SKILL_WHEELOFPUNISHMENT);
	switch(CQyBeZryhK)
	{
	case 400:	
		
		return true;
	case 402:	
		if(!CQd8XaSD.isMyControlObject()) return true;
		sq_flashScreen(CQd8XaSD,0, 80, 80, 51, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
		sq_SetMyShake(CQd8XaSD, 5, 160);
		return true;
	case 406:	
		return true;
	case 407:	
		if(CQd8XaSD.isMyControlObject())
			sq_SetMyShake(CQd8XaSD, 5, 160);
		return true;
	case 409:	
		if(CQd8XaSD.isMyControlObject())
		{
			local CQbpsv2V6 = CQd8XaSD.sq_GetBonusRateWithPassive(SKILL_WHEELOFPUNISHMENT, STATE_WHEELOFPUNISHMENT, 1,1.0);
			local CQFwkoDPmHW = CQd8XaSD.sq_GetBonusRateWithPassive(SKILL_WHEELOFPUNISHMENT, STATE_WHEELOFPUNISHMENT, 2,1.0);
			local CQgxaKYc = CQd8XaSD.sq_GetIntData(SKILL_WHEELOFPUNISHMENT, 5);		
			local CQodk678zi = CQd8XaSD.sq_GetIntData(SKILL_WHEELOFPUNISHMENT, 4);		
			local CQ2fJcKOEFhX = CQd8XaSD.sq_GetIntData(SKILL_WHEELOFPUNISHMENT, 1);		
			
			if(IsOnHolyFlame(CQd8XaSD))
			{
				CQbpsv2V6 = (CQbpsv2V6 + CQbpsv2V6*CQ2fJcKOEFhX*0.01).tointeger();
				CQFwkoDPmHW = (CQFwkoDPmHW + CQFwkoDPmHW*CQ2fJcKOEFhX*0.01).tointeger();
			}
			
			CQd8XaSD.sq_StartWrite();
			CQd8XaSD.sq_WriteDword(SKILL_WHEELOFPUNISHMENT);
			CQd8XaSD.sq_WriteDword(CQbpsv2V6);
			CQd8XaSD.sq_WriteDword(CQFwkoDPmHW);
			CQd8XaSD.sq_WriteDword(CQgxaKYc);
			CQd8XaSD.sq_WriteDword(CQodk678zi);
			CQd8XaSD.sq_WriteDword(CQd8XaSD.sq_GetIntData(SKILL_WHEELOFPUNISHMENT, 7));	
			CQd8XaSD.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
			
			local CQm1muoef = CQd8XaSD.sq_GetIntData(SKILL_WHEELOFPUNISHMENT, 8);
			for(local CQJJ1GvlryY = 0; CQJJ1GvlryY < CQm1muoef; CQJJ1GvlryY++)
			{
				CQd8XaSD.sq_StartWrite();
				CQd8XaSD.sq_WriteDword(SKILL_WHEELOFPUNISHMENT);
				CQd8XaSD.sq_WriteDword(CQbpsv2V6);
				CQd8XaSD.sq_WriteDword(CQFwkoDPmHW);
				CQd8XaSD.sq_WriteDword(CQgxaKYc);
				CQd8XaSD.sq_WriteDword(CQodk678zi);
				CQd8XaSD.sq_WriteDword(CQd8XaSD.sq_GetIntData(SKILL_WHEELOFPUNISHMENT, 7));	
				CQd8XaSD.sq_SendCreatePassiveObjectPacket(24382, 0, 0, CQJJ1GvlryY % 2 == 0 ? -(110*CQJJ1GvlryY/2):(110*CQJJ1GvlryY/2), 0);
			}
		}
		return true;
	}
	return true;
}


function po_setCustomData_WheelOfPunishment(CQksi49L, CQwrRlOab9Qr)
{
    CQksi49L.getVar().push_vector(CQwrRlOab9Qr.readDword());	
    CQksi49L.getVar().push_vector(CQwrRlOab9Qr.readDword());	
    CQksi49L.getVar().push_vector(CQwrRlOab9Qr.readDword());	
    CQksi49L.getVar().push_vector(CQwrRlOab9Qr.readDword());	
    CQksi49L.getVar().push_vector(CQwrRlOab9Qr.readDword());	

    local CQZYDWQqO = sq_GetCustomAttackInfo(CQksi49L, 50);
    sq_SetCurrentAttackBonusRate(CQZYDWQqO, CQksi49L.getVar().get_vector(0));
    sq_SetCurrentAttackInfo(CQksi49L, CQZYDWQqO);

    if(CQksi49L.isMyControlObject())
        CQksi49L.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_WHEELOFPUNISHMENT, po_setCustomData_WheelOfPunishment);


function po_onTimeEvent_WheelOfPunishment(CQzRRDh34Xi, CQO2S1NH, CQ8KYkPoCw)
{
    switch(CQO2S1NH)
    {
    case 0:
		CQzRRDh34Xi.resetHitObjectList();
		if(CQ8KYkPoCw >= 25 && CQzRRDh34Xi.isMyControlObject())
			CQzRRDh34Xi.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_WHEELOFPUNISHMENT, po_onTimeEvent_WheelOfPunishment);


function po_onEndCurrentAni_WheelOfPunishment(CQWIVewgTKTG)
{
    local CQVWWP4MF = CQWIVewgTKTG.getState();
    switch(CQVWWP4MF)
    {
    case 12:
        if(CQWIVewgTKTG.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQWIVewgTKTG);
        break;
    default:
        if(CQWIVewgTKTG.isMyControlObject())
            CQWIVewgTKTG.addSetStatePacket(CQVWWP4MF + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_WHEELOFPUNISHMENT, po_onEndCurrentAni_WheelOfPunishment);


function po_onAttack_WheelOfPunishment(CQYv7NGD9pn, CQShIhyb, CQf47qcd1g, CQuZII6SYi57)
{
	if(!CQYv7NGD9pn || CQuZII6SYi57)	return false;
	local CQMPlCJtL = "character/atpriest/_2inquisitor/wheelofpunishment/ap_wheelofpunishment.nut";
	local CQnyKfUxhfg = CQYv7NGD9pn.getState();
	if(sq_IsHoldable(CQYv7NGD9pn,CQShIhyb) && !sq_IsFixture(CQShIhyb))
	{
		local CQGnqUfC = CNSquirrelAppendage.sq_AppendAppendage(CQShIhyb, CQYv7NGD9pn, SKILL_WHEELOFPUNISHMENT, false, CQMPlCJtL, true);
		if(CQGnqUfC)
		{
			sq_HoldAndDelayDie(CQShIhyb, CQYv7NGD9pn, true, true, false, 100, 0, ENUM_DIRECTION_NEUTRAL, CQGnqUfC);
			sq_MoveToAppendageForce(CQShIhyb, CQYv7NGD9pn, CQYv7NGD9pn, 225, -1, 100, 0, true, CQGnqUfC,true);
			local CQhU3ECO5V = CQGnqUfC.getAppendageInfo().setValidTime(CQnyKfUxhfg == 10 ? 1500:400);
		}
	}
	local CQpkpZswU9Ly = CQYv7NGD9pn.getTopCharacter();
	if(CQpkpZswU9Ly)
		Attack_HolyFlameAdd(CQpkpZswU9Ly, CQShIhyb, null, CQuZII6SYi57, CQYv7NGD9pn.getVar().get_vector(CQnyKfUxhfg == 12 ? 1:0));
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_WHEELOFPUNISHMENT, po_onAttack_WheelOfPunishment);
