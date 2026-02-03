

function onSetState_closepunch(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();

	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(15);
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			local skill_level = sq_GetSkillLevel(obj, 19);
			local size = sq_GetLevelData(obj, 19, 4, skill_level);
			locakonhit(obj, "character/fighter/effect/animation/closepunch/closepunch_05.ani", 30, -40, 0, 0, size, 0, 1, speed, 0);
	}
}

function onEndCurrentAni_closepunch(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}


function onKeyFrameFlag_closepunch(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		if (flagIndex == 10001)
		{
			local skill_level = sq_GetSkillLevel(obj, 19);
			local size = sq_GetLevelData(obj, 19, 4, skill_level) - 100;
			obj.sq_StartWrite();
			obj.sq_WriteDword(102);
			obj.sq_SendCreatePassiveObjectPacket(24333, 0, 100 + size / 2, 0, 50);
		}
	}
	return true;
}
