function onSetState_doubleswingnew(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(205);
	}
	if(substate == 1)
	{
			obj.sq_SetCurrentAnimation(206);

	}
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
	SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onEndCurrentAni_doubleswingnew(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(1)
		obj.sq_AddSetStatePacket(162, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 1)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}

function onKeyFrameFlag_doubleswingnew(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(113);
			obj.sq_SendCreatePassiveObjectPacket(24336, 0, 150, 0, 0);
		}
	}
	if(substate == 1)
	{
		if (flagIndex == 10002)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(114);
			obj.sq_SendCreatePassiveObjectPacket(24336, 0, 150, 0, 0);
		}
	}
	return true;
}
