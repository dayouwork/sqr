
function checkExecutableSkill_Brionac(CQaYmF6Y4)
{
	if (!CQaYmF6Y4) return false;
	local CQ5R23JBnuC = CQaYmF6Y4.sq_IsUseSkill(SKILL_BRIONAC);
	
	if (CQ5R23JBnuC)
	{
		CQaYmF6Y4.sq_IntVectClear();
		CQaYmF6Y4.sq_IntVectPush(0);
		CQaYmF6Y4.sq_AddSetStatePacket(STATE_BRIONAC, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Brionac(CQw2olUA)
{
	if (!CQw2olUA) return false;
	return true;
}

function onEndCurrentAni_Brionac(CQZK1rfrTd)
{
	if(!CQZK1rfrTd) return;
	if(!CQZK1rfrTd.isMyControlObject()) return;
	CQZK1rfrTd.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function getScrollBasisPos_Brionac(CQzIiSC8oWoB)
{
	if (!CQzIiSC8oWoB) return false;
	local CQOWR1sX9 = CQzIiSC8oWoB.getSkillSubState();
	if (!CQzIiSC8oWoB.isMyControlObject()) return false;

	local CQ8vDjqsw8P = sq_GetDistancePos(CQzIiSC8oWoB.getXPos(), CQzIiSC8oWoB.getDirection(), 350);
	CQzIiSC8oWoB.sq_SetCameraScrollPosition(CQ8vDjqsw8P, CQzIiSC8oWoB.getYPos(), 0);

	return true;
}

function onProc_Brionac(CQWgvwgl)
{
	if(!CQWgvwgl) return;
	local CQV3VOD5cZ = sq_GetCurrentAnimation(CQWgvwgl);
	local CQYLWBWJs6Um = CQV3VOD5cZ.GetCurrentFrameIndex();
	local CQSO8glq2 = sq_GetDelaySum(CQV3VOD5cZ)*0.5;
	local CQfPWm3jtJW = CQWgvwgl.sq_GetStateTimer();
	local CQuy7sF1 = 10;

	if(CQYLWBWJs6Um > 10 && CQYLWBWJs6Um < 33)
	{
		local CQMUICtoUm = sq_GetAccel(CQWgvwgl.getZPos(), CQuy7sF1, CQfPWm3jtJW, 400, false);
		sq_setCurrentAxisPos(CQWgvwgl, 2, CQMUICtoUm);
	}
	else if(CQYLWBWJs6Um > 60 && CQYLWBWJs6Um < 63)
	{
		local CQMUICtoUm = sq_GetAccel(CQWgvwgl.getZPos(), 0, CQfPWm3jtJW, 400, false);
		sq_setCurrentAxisPos(CQWgvwgl, 2, CQMUICtoUm);
	}
}

function onProcCon_Brionac(CQF6LnL1)
{
	if(!CQF6LnL1) return;
	
	sq_SetKeyxEnable(CQF6LnL1, E_JUMP_COMMAND, true);
	if(sq_IsEnterCommand(CQF6LnL1, E_JUMP_COMMAND))
		CQF6LnL1.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);

}



function po_setCustomData_Brionac(CQgCQEEDpu, CQoS3LnyNDXz)
{
	local CQ2ip8dfx = CQoS3LnyNDXz.readDword();
	if(CQ2ip8dfx == 0)
	{
		CQgCQEEDpu.getVar().push_vector(CQoS3LnyNDXz.readDword());	
		CQgCQEEDpu.getVar().push_vector(CQoS3LnyNDXz.readDword());	
		CQgCQEEDpu.getVar("speed").setFloat(0, CQoS3LnyNDXz.readFloat());

		local CQkm3YXV = sq_GetCustomAttackInfo(CQgCQEEDpu, 25);
		sq_SetCurrentAttackPower(CQkm3YXV, CQgCQEEDpu.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQgCQEEDpu, CQkm3YXV);

		if(CQgCQEEDpu.isMyControlObject())
			CQgCQEEDpu.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQ2ip8dfx == 1)	
	{
		CQgCQEEDpu.getVar("speed").setFloat(0, CQoS3LnyNDXz.readFloat());
		local CQaTpiaPfC = CQgCQEEDpu.getTopCharacter();
		if(!CQaTpiaPfC) sq_SendDestroyPacketPassiveObject(CQgCQEEDpu);
		if(!CQgCQEEDpu.isMyControlObject()) return;
		local CQ57hJjcI8dP = sq_GetCustomAni(CQaTpiaPfC, ANI_6_BRIONACADD_BODY04);
		CQ57hJjcI8dP.setSpeedRate(CQgCQEEDpu.getVar("speed").getFloat(0));
		CQgCQEEDpu.setCurrentAnimation(CQ57hJjcI8dP);
		sq_Rewind(CQ57hJjcI8dP);
		sq_ChangeDrawLayer(CQgCQEEDpu, ENUM_DRAWLAYER_COVER);
		
	}
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BRIONAC, po_setCustomData_Brionac);


function po_setState_Brionac(CQwVF5M73, CQZDbxAZbLT, CQzoNyee)
{
    switch(CQZDbxAZbLT)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQwVF5M73, 36);
		CQwVF5M73.getCurrentAnimation().setSpeedRate(CQwVF5M73.getVar("speed").getFloat(0));
        break;
    case 11:
        setCurrentAnimationFromCutomIndex(CQwVF5M73, 37);
		CQwVF5M73.getCurrentAnimation().setSpeedRate(CQwVF5M73.getVar("speed").getFloat(0));
		local CQOqyFklkQ = sq_GetCustomAttackInfo(CQwVF5M73, 26);
		sq_SetCurrentAttackPower(CQOqyFklkQ, CQwVF5M73.getVar().get_vector(1));
		sq_SetCurrentAttackInfo(CQwVF5M73, CQOqyFklkQ);
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BRIONAC, po_setState_Brionac);


function po_onTimeEvent_Brionac(CQ8ld324iJBR, CQW9tTia8, CQVN9rYqQm5)
{
    switch(CQW9tTia8)
    {
    case 0:
        if(CQ8ld324iJBR.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQ8ld324iJBR);
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BRIONAC, po_onTimeEvent_Brionac);


function po_onKeyFrameFlag_Brionac(CQYMPS73, CQSHxMKHcR)
{
	switch(CQSHxMKHcR)
	{
	case 401:
		if(CQYMPS73.isMyControlObject())
			sq_SetMyShake(CQYMPS73, 6, 300);
		local CQfaZjooaySw = "passiveobject/changqing_751675335_new/atpriest/animation/atbrionac/brionaclancefloor_eff01.ani";
		destroyObjectByVar(CQYMPS73, "Brionac");
		CQYMPS73.getVar("Brionac").push_obj_vector(sq_CreateDrawOnlyObject(CQYMPS73, CQfaZjooaySw, 2, true));
		return true;
	case 0:
		if(CQYMPS73.isMyControlObject())
			sq_SetMyShake(CQYMPS73, 6, 300);
		return true;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BRIONAC,po_onKeyFrameFlag_Brionac);


function po_onEndCurrentAni_Brionac(CQuewwvgR)
{
    local CQMc5OVMWdL = CQuewwvgR.getState();
    switch(CQMc5OVMWdL)
    {
    case 10:
        if(CQuewwvgR.isMyControlObject())
            CQuewwvgR.addSetStatePacket(CQMc5OVMWdL + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    default:
        if(CQuewwvgR.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQuewwvgR);
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BRIONAC, po_onEndCurrentAni_Brionac);


function po_destroy_Brionac(CQnfaBID)
{
	if(CQnfaBID.getState() == 11)
		destroyObjectByVar(CQnfaBID, "Brionac");
}
destroy_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BRIONAC,po_destroy_Brionac);

















