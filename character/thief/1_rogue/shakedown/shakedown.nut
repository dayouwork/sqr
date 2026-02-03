//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////








function checkCommandEnable_shakedown(obj)
{
	return true;
}



function checkExecutableSkill_shakedown(obj)
{
	if(!obj) return false;

	local isUse = obj.sq_IsUseSkill(SKILL_SHAKEDOWN);
	local state = obj.sq_GetState();
	if(isUse)
	{
		if(state == 0 || state == 8 || state == 14)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(0);
			obj.sq_AddSetStatePacket(STATE_SHAKEDOWN, STATE_PRIORITY_IGNORE_FORCE, true);
			return true;
		}
		else if(state == 6 || state == 7)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1);
			obj.sq_AddSetStatePacket(STATE_SHAKEDOWN, STATE_PRIORITY_IGNORE_FORCE, true);
			return true;
		}
	}
	return false;
}



function onSetState_shakedown(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();

	switch(subState)
	{
		case 0:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_SHAKEDOWN1);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			obj.sq_PlaySound("TF_ACCEL_LINKS");
		break;
		case 1:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_SHAKEDOWN2);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
		break;
	}
}



function onEndCurrentAni_shakedown(obj)
{
	if(!obj) return;

	if(!obj.isMyControlObject())
	{
		return;
	}

	local subState = obj.getSkillSubState();
	switch(subState)
	{
		case 0:
			obj.sq_IntVectClear();
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
		case 1:
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1);
			obj.sq_IntVectPush(0);
			obj.sq_IntVectPush(0);
			obj.sq_AddSetStatePacket(STATE_JUMP, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}



function onEndState_shakedown(obj, new_state)
{
	if(!obj) return;

	local new_state = obj.getSkillSubState();
	switch(new_state)
	{
		case 0:
		case 1:
			local skill_level = sq_GetSkillLevel(obj, SKILL_SHAKEDOWN);
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, SKILL_SHAKEDOWN, false, "character/thief/1_rogue/shakedown/ap_shakedown.nut", false);
			appendage.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(obj), SKILL_SHAKEDOWN, skill_level);
			CNSquirrelAppendage.sq_AppendAppendageID(appendage, obj, obj, APID_SHAKEDOWN, true);
			appendage = obj.GetSquirrelAppendage("character/thief/1_rogue/shakedown/ap_shakedown.nut");
			if(appendage)
			{
				local chargeTime = sq_GetLevelData(obj, SKILL_SHAKEDOWN, 1, skill_level);
				appendage.sq_SetValidTime(chargeTime);
				appendage.setBuffIconImage(136);

				local PHYSICAL_CRITICAL_DAMAGE_RATE = sq_GetLevelData(obj, SKILL_SHAKEDOWN, 0, skill_level);			
				local change_appendage = appendage.sq_getChangeStatus("shakedown");
				if(!change_appendage)
				{
					change_appendage = appendage.sq_AddChangeStatus("shakedown",obj, obj, 0, CHANGE_STATUS_TYPE_PHYSICAL_CRITICAL_DAMAGE_RATE, false, PHYSICAL_CRITICAL_DAMAGE_RATE);
				}
				if(change_appendage)
				{
					change_appendage.clearParameter();
					change_appendage.addParameter(CHANGE_STATUS_TYPE_PHYSICAL_CRITICAL_DAMAGE_RATE, false, PHYSICAL_CRITICAL_DAMAGE_RATE.tofloat());
				}
			}
		break;
	}
}


