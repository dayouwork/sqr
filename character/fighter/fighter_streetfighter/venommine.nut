

function onSetState_venommine(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
			obj.sq_PlaySound("FT_THROW_MINE");
			obj.sq_SetCurrentAnimation(236);
			obj.sq_StartWrite();
			obj.sq_WriteDword(303);
			obj.sq_SendCreatePassiveObjectPacket(24333, 0, 0, 0, 60);
			obj.sq_StartWrite();
			obj.sq_WriteDword(313);
			obj.sq_SendCreatePassiveObjectPacket(24333, 0, -50, 30, 60);
			obj.sq_StartWrite();
			obj.sq_WriteDword(323);
			obj.sq_SendCreatePassiveObjectPacket(24333, 0, -50, -30, 60);
			obj.sq_StartWrite();
			obj.sq_WriteDword(333);
			obj.sq_SendCreatePassiveObjectPacket(24333, 0, 0, 0, 60);
			obj.sq_StartWrite();
			obj.sq_WriteDword(343);
			obj.sq_SendCreatePassiveObjectPacket(24333, 0, 50, 30, 60);
			obj.sq_StartWrite();
			obj.sq_WriteDword(353);
			obj.sq_SendCreatePassiveObjectPacket(24333, 0, 50, -30, 60);
	}
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
	SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onEndCurrentAni_venommine(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}
