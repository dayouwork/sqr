
function checkExecutableSkill_goddessofwar(obj)  
{
	if (!obj) return false;
	
	local isUse = obj.sq_IsUseSkill(220);
	
	if (isUse) 
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/appendage/ap_bellatrix.nut") == true)
		{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(1);
		obj.sq_AddSetStatePacket(220 , STATE_PRIORITY_IGNORE_FORCE, true);
		obj.sq_PlaySound("R_WZ_PRECENCIA_GODDNESSOFWAR");
		}
		else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/appendage/ap_bellatrix.nut") == false)
		{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(220 , STATE_PRIORITY_IGNORE_FORCE, true);
		obj.sq_PlaySound("R_WZ_GODDNESSOFWAR");
		}
		return true;
	}
	return false;
}

function checkCommandEnable_goddessofwar(obj)
{
	if (!obj) return false;
	local state = obj.sq_GetState();
	
	if (state == STATE_STAND)
	
		return true;
	
	return true;
}

function onSetState_goddessofwar(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();

	if(substate == 0)
	{
		obj.sq_SetCurrentAnimation(145);

		local skill_level = sq_GetSkillLevel(obj, 220);
		local change_time = sq_GetLevelData(obj, 220, SKL_STATIC_INT_IDX_0, skill_level);
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 220, false,"character/mage/goddessofwar/ap_goddessofwar.nut", false);
		appendage.sq_SetValidTime(change_time);
		appendage.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(obj), 220, skill_level);
		CNSquirrelAppendage.sq_Append(appendage, obj, obj);
		appendage.setEnableIsBuff(true);
		appendage.setBuffIconImage(220);
		local PHYSICAL= sq_GetLevelData(obj, 220, SKL_STATIC_INT_IDX_1, skill_level);
		local MAGICAL= sq_GetLevelData(obj, 220, SKL_STATIC_INT_IDX_2, skill_level);
		local PHYSICAL_ATTACK= sq_GetLevelData(obj, 220, SKL_STATIC_INT_IDX_3, skill_level);
		local MAGICAL_ATTACK= sq_GetLevelData(obj, 220, SKL_STATIC_INT_IDX_3, skill_level);
		local GENUINE_ATTACK= sq_GetLevelData(obj, 220, SKL_STATIC_INT_IDX_3, skill_level);
		appendage = obj.GetSquirrelAppendage("character/mage/goddessofwar/ap_goddessofwar.nut");
		if(appendage)
		{
			local change_appendage = appendage.sq_getChangeStatus("goddessofwar");
			if(!change_appendage)
			{
				change_appendage = appendage.sq_AddChangeStatus("goddessofwar",obj, obj, 0, CHANGE_STATUS_TYPE_PHYSICAL_CRITICAL_HIT_RATE, false, PHYSICAL);
			}
			if(change_appendage) 
			{
				change_appendage.clearParameter();

				change_appendage.addParameter(CHANGE_STATUS_TYPE_PHYSICAL_CRITICAL_HIT_RATE, false, 	PHYSICAL.tofloat());
				change_appendage.addParameter(CHANGE_STATUS_TYPE_MAGICAL_CRITICAL_HIT_RATE, false, 	MAGICAL.tofloat());
				change_appendage.addParameter(CHANGE_STATUS_TYPE_PHYSICAL_ATTACK, false, 	PHYSICAL_ATTACK.tofloat());
				change_appendage.addParameter(CHANGE_STATUS_TYPE_MAGICAL_ATTACK, false, 	MAGICAL_ATTACK.tofloat());
				change_appendage.addParameter(CHANGE_STATUS_TYPE_ADDITIONAL_PHYSICAL_GENUINE_ATTACK, false, 	GENUINE_ATTACK.tofloat());
			}
		}
	}
	if(substate == 1)
	{
		obj.sq_SetCurrentAnimation(204);

		local skill_level = sq_GetSkillLevel(obj, 220);
		local change_time = sq_GetLevelData(obj, 220, SKL_STATIC_INT_IDX_0, skill_level);
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 220, false,"character/mage/goddessofwar/ap_goddessofwar.nut", false);
		appendage.sq_SetValidTime(change_time);
		appendage.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(obj), 220, skill_level);
		CNSquirrelAppendage.sq_Append(appendage, obj, obj);
		appendage.setEnableIsBuff(true);
		appendage.setBuffIconImage(220);
		local PHYSICAL= sq_GetLevelData(obj, 220, SKL_STATIC_INT_IDX_1, skill_level);
		local MAGICAL= sq_GetLevelData(obj, 220, SKL_STATIC_INT_IDX_2, skill_level);
		local PHYSICAL_ATTACK= sq_GetLevelData(obj, 220, SKL_STATIC_INT_IDX_3, skill_level);
		local MAGICAL_ATTACK= sq_GetLevelData(obj, 220, SKL_STATIC_INT_IDX_3, skill_level);
		local GENUINE_ATTACK= sq_GetLevelData(obj, 220, SKL_STATIC_INT_IDX_3, skill_level);
		appendage = obj.GetSquirrelAppendage("character/mage/goddessofwar/ap_goddessofwar.nut");
		if(appendage)
		{
			local change_appendage = appendage.sq_getChangeStatus("goddessofwar");
			if(!change_appendage)
			{
				change_appendage = appendage.sq_AddChangeStatus("goddessofwar",obj, obj, 0, CHANGE_STATUS_TYPE_PHYSICAL_CRITICAL_HIT_RATE, false, PHYSICAL);
			}
			if(change_appendage) 
			{
				change_appendage.clearParameter();

				change_appendage.addParameter(CHANGE_STATUS_TYPE_PHYSICAL_CRITICAL_HIT_RATE, false, 	PHYSICAL.tofloat());
				change_appendage.addParameter(CHANGE_STATUS_TYPE_MAGICAL_CRITICAL_HIT_RATE, false, 	MAGICAL.tofloat());
				change_appendage.addParameter(CHANGE_STATUS_TYPE_PHYSICAL_ATTACK, false, 	PHYSICAL_ATTACK.tofloat());
				change_appendage.addParameter(CHANGE_STATUS_TYPE_MAGICAL_ATTACK, false, 	MAGICAL_ATTACK.tofloat());
				change_appendage.addParameter(CHANGE_STATUS_TYPE_ADDITIONAL_PHYSICAL_GENUINE_ATTACK, false, 	GENUINE_ATTACK.tofloat());
			}
		}
	}
}

function onEndCurrentAni_goddessofwar(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();

	if(substate == 0)
	{
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, true);
	}
	if(substate == 1)
	{
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, true);
	}
}