

function checkExecutableSkill_SwordGhost36(obj)
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_SWORD_GHOST_36);
	
	if (isUse)
	{
		obj.sq_AddSetStatePacket(STATE_SWORD_GHOST_36 , STATE_PRIORITY_USER, false);
		return true;
	}
	
	return false;
}

function checkCommandEnable_SwordGhost36(obj)
{
	if (!obj) return false;
	local state = obj.sq_GetState();
	
	if (state == STATE_STAND)
	
		return true;

		return true;

}

function onSetState_SwordGhost36(obj, state, datas, isResetTimer)
{	
	if(!obj) return;
	
		obj.sq_StopMove();
		obj.sq_SetCurrentAnimation(181);
		obj.setTimeEvent(0, 80, 5,true);
}

function onTimeEvent_SwordGhost36(obj, timeEventIndex, timeEventCount)
{
	if(!obj)
		return false;

	if(timeEventIndex == 0)
	{

	}

}

function onKeyFrameFlag_SwordGhost36(obj,flagIndex)
{
	if(!obj)
		return false;

		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(303);
			obj.sq_SendCreatePassiveObjectPacket(24398, 0, 130, 0, 0);

		}
		return true;
}


function onEndCurrentAni_SwordGhost36(obj)
{

	obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
}