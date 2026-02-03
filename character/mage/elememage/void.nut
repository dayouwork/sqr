function onSetState_void(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
				local Ani = obj.sq_GetBuffAni();
				obj.setCurrentAnimation(Ani);
				local movesize = sq_GetLevelData(obj, 26, 5, sq_GetSkillLevel(obj, 26))-1600;
				obj.sq_StartWrite();
				obj.sq_WriteDword(300);
				obj.sq_SendCreatePassiveObjectPacket(24336, 0, 200+movesize/20, 0, 50+movesize/100);
	}
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED,
	SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onEndCurrentAni_void(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}
