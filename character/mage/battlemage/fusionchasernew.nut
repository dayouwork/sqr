function onSetState_fusionchasernew(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(203);
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/mage/animation/precencia/fusionchaser/precencia/pp_cast.ani", 0, 0, 170, 0, 150, 0, 1, speed, 0);
			local AP_path = "character/mage/battlemage/ap_fusionchasernew.nut";
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 123, false, AP_path , true);
			if(appendage)
			{
				local BUFF = sq_GetSkillLevel(obj, 123);
				local BUFFDAT1 = sq_GetLevelData(obj, 123, 3, BUFF);
				local BUFFDAT2 = sq_GetLevelData(obj, 123, 1, BUFF);
				appendage.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(obj), 123, BUFF);
				appendage.sq_SetValidTime(BUFFDAT1);
				local change_appendage = appendage.sq_getChangeStatus("fusionchasernew");
				if(!change_appendage)
				{
					change_appendage = appendage.sq_AddChangeStatus("fusionchasernew",obj, obj, 0, CHANGE_STATUS_TYPE_PHYSICAL_ATTACK  , false, BUFFDAT2 );
					
				}
				else if(change_appendage)
				{
					change_appendage.clearParameter();
					change_appendage.addParameter(CHANGE_STATUS_TYPE_PHYSICAL_ATTACK, false, BUFFDAT2.tofloat());
				}
			}
	}
}

function onEndCurrentAni_fusionchasernew(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}

function onKeyFrameFlag_fusionchasernew(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(110);
			obj.sq_SendCreatePassiveObjectPacket(24336, 0, 0, 0, 95);
		}
	}
	return true;
}