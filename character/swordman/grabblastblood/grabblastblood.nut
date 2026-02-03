function onSetState_grabblastblood(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();

	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(10);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			obj.sq_StartWrite();
			obj.sq_WriteDword(201);
			obj.sq_SendCreatePassiveObjectPacket(24398, 0, 55, 0, 85);
			local AP_path = "character/swordman/grabblastblood/ap_grabblastblood.nut";
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 31, false, AP_path , true);
			if(appendage)
			{
				local BUFF = sq_GetSkillLevel(obj, 31);
				local BUFFDAT1 = sq_GetLevelData(obj, 31, 5, BUFF);
				local BUFFDAT2 = sq_GetLevelData(obj, 31, 3, BUFF);
				appendage.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(obj), 31, BUFF);
				appendage.sq_SetValidTime(BUFFDAT1);
				local change_appendage = appendage.sq_getChangeStatus("grabblastblood");
				if(!change_appendage)
				{
					change_appendage = appendage.sq_AddChangeStatus("grabblastblood",obj, obj, 0, CHANGE_STATUS_TYPE_PHYSICAL_ATTACK  , false, BUFFDAT2 );
					
				}
				else if(change_appendage)
				{
					change_appendage.clearParameter();
					change_appendage.addParameter(CHANGE_STATUS_TYPE_PHYSICAL_ATTACK, false, BUFFDAT2.tofloat());
				}
			}
	}
}

function onEndCurrentAni_grabblastblood(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}