

function onSetState_dashpunchex(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();

	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(234);
	}
	if(substate == 1)
	{
			obj.sq_SetCurrentAnimation(235);
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			local skill_level = sq_GetSkillLevel(obj, 102);
			local size = sq_GetLevelData(obj, 102, 10, skill_level);
			locakonhit(obj, "character/fighter/effect/animation/dashpunchex/attackfaila_01.ani", 0, 0, 0, 0, size, 0, 1, speed, 0);
			obj.sq_StartWrite();
			obj.sq_WriteDword(103);
			obj.sq_SendCreatePassiveObjectPacket(24333, 0, 70, -67, 0);
	}
}

function onEndCurrentAni_dashpunchex(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(1);
		obj.sq_AddSetStatePacket(150, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(substate == 1)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}



function onKeyFrameFlag_dashpunchex(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		if (flagIndex == 10001)
		{

		}
	}
	return true;
}
