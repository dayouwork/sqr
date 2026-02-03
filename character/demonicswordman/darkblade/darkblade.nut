function checkCommandEnable_DarkBlade(obj)
{
	if(!obj)
		return false;

	return true;
}

function checkExecutableSkill_DarkBlade(obj)
{
	if(!obj)
		return false;

	local isUse = obj.sq_IsUseSkill(SKILL_DARK_BLADE);

	if(isUse)
	{
		obj.sq_AddSetStatePacket(STATE_DARK_BLADE, STATE_PRIORITY_USER, false);

		return true;
	}

	return false;
}


function onSetState_DarkBlade(obj, state, datas, isResetTimer)
{
	if(!obj)
		return;

	obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(146);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}


function onKeyFrameFlag_DarkBlade(obj, flagIndex)
{
	if(!obj)
		return false;

	if(obj.isMyControlObject() && flagIndex == 10001)
	{
		local skillLevel = sq_GetSkillLevel(obj, SKILL_DARK_BLADE);
		local skillTime = sq_GetLevelData(obj, SKILL_DARK_BLADE, 0, skillLevel);
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, SKILL_DARK_BLADE, false, "Character/DemonicSwordman/DarkBlade/ap_DarkBlade.nut", false);

		appendage.sq_SetValidTime(skillTime);
		appendage.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(obj), SKILL_DARK_BLADE, skillLevel);
		CNSquirrelAppendage.sq_Append(appendage, obj, obj);
	}

	return true;
}


function onEndCurrentAni_DarkBlade(obj)
{
	obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
}