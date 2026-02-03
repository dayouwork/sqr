
function checkExecutableSkill_NewPhantomstrom(obj)
{
	if (!obj) return false;

	
	local isUseSkill = obj.sq_IsUseSkill(SKILL_PHANTOMSTROM);

	if (isUseSkill)
	{
		obj.sq_AddSetStatePacket(STATE_PHANTOMSTROM, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}	

	return false;
}

function checkCommandEnable_NewPhantomstrom(obj)
{
	if(!obj) return false;
	
	if (CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/thief/phantomstrom/ap_phantomstromedtimer.nut") )
	{
		return true;
	} else {
		return false;
	}

}

function onSetState_NewPhantomstrom(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();

		obj.sq_SetCurrentAnimation(102);
		obj.sq_PlaySound("BALAC_FANTOM");
		local appendage = sq_AttractToMe(obj, 1000, 265, 3000);//1£∫Œ¸∏Ω∑∂á˙ 2£∫x?∆´“∆µƒŒ¸∏Ω÷––ƒµ„  3£∫Œ¸∏Ω«ø∂»
		obj.getVar("Phantomstrom").setAppendage(0,appendage);
}

function onEndState_NewPhantomstrom(obj, new_state)
{
	if(!obj) return;
	if(new_state != STATE_PHANTOMSTROM)
	{
		local appendage = obj.getVar("Phantomstrom").getAppendage(0);
		if(appendage)
			appendage.setValid(false);
	}
}

function onProc_NewPhantomstrom(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	local pAni = obj.sq_GetCurrentAni();
	local frmIndex = obj.sq_GetCurrentFrameIndex(pAni);
	local currentT = sq_GetCurrentTime(pAni);
		if( frmIndex >= 6)
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
}

function onEndCurrentAni_NewPhantomstrom(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
}


function onKeyFrameFlag_NewPhantomstrom(obj, flagIndex)
{
	if(!obj) return false;
	local substate = obj.getSkillSubState();

		if(flagIndex == 0) {
		local FirstattackRate = obj.sq_GetBonusRateWithPassive( SKILL_PHANTOMSTROM, STATE_PHANTOMSTROM, 0, 1.0);//Êº©Ê∂°?ªÂáª??
		local SecondattackRate = obj.sq_GetBonusRateWithPassive( SKILL_PHANTOMSTROM, STATE_PHANTOMSTROM, 1, 1.0);//Ê≠ªÁÅµ?õÂõ¢?ªÂáª??
		local FinalattackRate = obj.sq_GetBonusRateWithPassive( SKILL_PHANTOMSTROM, STATE_PHANTOMSTROM, 2, 1.0);//?ÜÁÇ∏?ªÂáª??
		local FirstInterval = obj.sq_GetIntData(SKILL_PHANTOMSTROM, 8);//Êº©Ê∂°?ªÂáª?¥Èöî
		local FirstLoopTime = obj.sq_GetIntData(SKILL_PHANTOMSTROM, 0);//Êº©Ê∂°?ªÂáª?ÅÁª≠?∂Èó¥
		local SecondInterval = obj.sq_GetIntData(SKILL_PHANTOMSTROM, 9);//Ê≠ªÁÅµ?õÂõ¢?ìÂáª?¥Èöî
		local SecondLoopTime = obj.sq_GetIntData(SKILL_PHANTOMSTROM, 1);//Ê≠ªÁÅµ?õÂõ¢?ªÂáª?ÅÁª≠?∂Èó¥
		obj.sq_StartWrite();
		obj.sq_WriteDword(4);
		obj.sq_WriteDword(FirstattackRate);
		obj.sq_WriteDword(SecondattackRate);
		obj.sq_WriteDword(FinalattackRate);
		obj.sq_WriteDword(FirstLoopTime);
		obj.sq_WriteDword(FirstInterval);
		obj.sq_WriteDword(SecondLoopTime);
		obj.sq_WriteDword(SecondInterval);
		obj.sq_SendCreatePassiveObjectPacket(24341, 0, 150, -1, 0);
		}
	return true;
}