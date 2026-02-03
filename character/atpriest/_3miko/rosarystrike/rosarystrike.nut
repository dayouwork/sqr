
function checkExecutableSkill_RosaryStrike(CQnEfuP7)
{
	if (!CQnEfuP7) return false;
	local CQAtcnKRT = CQnEfuP7.sq_IsUseSkill(SKILL_ROSARYSTRIKE);
	
	if (CQAtcnKRT)
	{
		CQnEfuP7.sq_AddSetStatePacket(STATE_ROSARYSTRIKE, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_RosaryStrike(CQueyLVMv3)
{
	if (!CQueyLVMv3) return false;
	return true;
}

function onSetState_RosaryStrike(CQOEIlNb, CQ8wTrPdXlBD, CQWxKSwSm, CQVdq14tD36)
{
	if(!CQOEIlNb) return;
	CQOEIlNb.sq_StopMove();
	CQOEIlNb.sq_SetCurrentAnimation(157);
	CQOEIlNb.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_RosaryStrike(CQYM3jGx)
{
	if(!CQYM3jGx) return;
	if(!CQYM3jGx.isMyControlObject()) return;
	CQYM3jGx.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_RosaryStrike(CQuHowyCEpgb, CQMs2PxOM, CQnroB5xrbc)
{
	if(!CQuHowyCEpgb) return;
	if(CQMs2PxOM != SKILL_ROSARYSTRIKE) return;
	local CQGYggJ6 = CQnroB5xrbc.readDword();
	
}

function onKeyFrameFlag_RosaryStrike(CQhRFmiLgN, CQp2vsfwPY1s)
{
	if (!CQhRFmiLgN) return false;
	local CQ3KBCCk4 = sq_GetSkillLevel(CQhRFmiLgN, SKILL_ROSARYSTRIKE);
	switch(CQp2vsfwPY1s)
	{
	case 407:	
		if(CQhRFmiLgN.isMyControlObject())
		{
			local CQqItds3n79 = CQhRFmiLgN.sq_GetBonusRateWithPassive(SKILL_ROSARYSTRIKE, STATE_ROSARYSTRIKE, 0,1.0);
			CQhRFmiLgN.sq_StartWrite();
			CQhRFmiLgN.sq_WriteDword(SKILL_ROSARYSTRIKE);
			CQhRFmiLgN.sq_WriteDword(CQqItds3n79);
			CQhRFmiLgN.sq_SendCreatePassiveObjectPacket(24382, 0, -70, -1, 171);
		}
		return true;
	case 408:	
		if(CQhRFmiLgN.isMyControlObject())
		{
			local CQqItds3n79 = CQhRFmiLgN.sq_GetBonusRateWithPassive(SKILL_ROSARYSTRIKE, STATE_ROSARYSTRIKE, 0,1.0);
			CQhRFmiLgN.sq_StartWrite();
			CQhRFmiLgN.sq_WriteDword(SKILL_ROSARYSTRIKE);
			CQhRFmiLgN.sq_WriteDword(CQqItds3n79);
			CQhRFmiLgN.sq_SendCreatePassiveObjectPacket(24382, 0, -82, 1, 142);
			CQhRFmiLgN.sq_StartWrite();
			CQhRFmiLgN.sq_WriteDword(SKILL_ROSARYSTRIKE);
			CQhRFmiLgN.sq_WriteDword(CQqItds3n79);
			CQhRFmiLgN.sq_SendCreatePassiveObjectPacket(24382, 0, -27, 0, 182);
		}
		return true;
	case 409:	
		if(CQhRFmiLgN.isMyControlObject())
		{
			local CQqItds3n79 = CQhRFmiLgN.sq_GetBonusRateWithPassive(SKILL_ROSARYSTRIKE, STATE_ROSARYSTRIKE, 0,1.0);
			CQhRFmiLgN.sq_StartWrite();
			CQhRFmiLgN.sq_WriteDword(SKILL_ROSARYSTRIKE);
			CQhRFmiLgN.sq_WriteDword(CQqItds3n79);
			CQhRFmiLgN.sq_SendCreatePassiveObjectPacket(24382, 0, -54, 2, 114);
		}
		return true;
	case 410:	
		if(CQhRFmiLgN.isMyControlObject())
		{
			local CQqItds3n79 = CQhRFmiLgN.sq_GetBonusRateWithPassive(SKILL_ROSARYSTRIKE, STATE_ROSARYSTRIKE, 0,1.0);
			CQhRFmiLgN.sq_StartWrite();
			CQhRFmiLgN.sq_WriteDword(SKILL_ROSARYSTRIKE);
			CQhRFmiLgN.sq_WriteDword(CQqItds3n79);
			CQhRFmiLgN.sq_SendCreatePassiveObjectPacket(24382, 0, -3, 0, 145);
		}
		return true;
	case 411:	
		if(CQhRFmiLgN.isMyControlObject())
		{
			local CQqItds3n79 = CQhRFmiLgN.sq_GetBonusRateWithPassive(SKILL_ROSARYSTRIKE, STATE_ROSARYSTRIKE, 0,1.0);
			CQhRFmiLgN.sq_StartWrite();
			CQhRFmiLgN.sq_WriteDword(SKILL_ROSARYSTRIKE);
			CQhRFmiLgN.sq_WriteDword(CQqItds3n79);
			CQhRFmiLgN.sq_SendCreatePassiveObjectPacket(24382, 0, -19, -1, 116);
		}
		return true;
	}
	return true;
}



function po_setCustomData_RosaryStrike(CQe4zvTiwaV, CQXZZi3v)
{
    local CQxPwJFNYU = sq_GetCustomAttackInfo(CQe4zvTiwaV, 57);
    sq_SetCurrentAttackBonusRate(CQxPwJFNYU, CQXZZi3v.readDword());
    sq_SetCurrentAttackInfo(CQe4zvTiwaV, CQxPwJFNYU);

    CQe4zvTiwaV.getVar().push_vector(CQe4zvTiwaV.getXPos());
    CQe4zvTiwaV.getVar().push_vector(sq_GetDistancePos(CQe4zvTiwaV.getXPos(), CQe4zvTiwaV.getDirection(), 350));
    CQe4zvTiwaV.getVar().push_vector(CQe4zvTiwaV.getZPos());
	
	setCurrentAnimationFromCutomIndex(CQe4zvTiwaV, 83);
	sq_SetfRotateAngle(CQe4zvTiwaV.getCurrentAnimation(), sq_ToRadian(-30.0));
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYSTRIKE, po_setCustomData_RosaryStrike);


function po_onEndCurrentAni_RosaryStrike(CQPu45tSIppm)
{
    if(CQPu45tSIppm.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQPu45tSIppm);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYSTRIKE, po_onEndCurrentAni_RosaryStrike);


function po_procAppend_RosaryStrike(CQ9UExzYh)
{
    local CQtk4yL9ybA = CQ9UExzYh.getVar().get_vector(0);
	local CQB6EFpC = CQ9UExzYh.getVar().get_vector(1);
	local CQRCh3brUN = CQ9UExzYh.getVar().get_vector(2);

	local CQiSGl9zS = sq_GetCurrentAnimation(CQ9UExzYh);
	local CQ1inrZ6lPM = sq_GetDelaySum(CQiSGl9zS);
	local CQUmMVEs = sq_GetObjectTime(CQ9UExzYh);
	
	local CQHTuRjQNx = sq_GetAccel(CQtk4yL9ybA, CQB6EFpC, CQUmMVEs, CQ1inrZ6lPM, false);
	local CQj7NUMkeIsd = sq_GetAccel(CQRCh3brUN, 0, CQUmMVEs, CQ1inrZ6lPM, false);
	sq_setCurrentAxisPos(CQ9UExzYh, 0, CQHTuRjQNx);
	sq_setCurrentAxisPos(CQ9UExzYh, 2, CQj7NUMkeIsd);
	if(CQ9UExzYh.getZPos() == 0)
	{
		sq_AddDrawOnlyAniFromParent(CQ9UExzYh, "passiveobject/changqing_751675335_new/atpriest/animation/atrosarystrike/rosarystrikeend.ani", 0 ,0 ,0);
		if(CQ9UExzYh.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQ9UExzYh);
	}
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYSTRIKE, po_procAppend_RosaryStrike);


function po_onAttack_RosaryStrike(CQEVyaAKJ, CQ4DdZepRqF, CQQoA9kU, CQLqcb1243)
{
	onAttack_TalismanChange(CQEVyaAKJ, CQ4DdZepRqF, CQQoA9kU, CQLqcb1243);
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYSTRIKE, po_onAttack_RosaryStrike);

