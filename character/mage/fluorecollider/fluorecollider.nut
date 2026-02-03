function onSetState_FluoreCollider_Creat(obj, state, datas, isResetTimer) 
{
	if(!obj) return;
	obj.sq_StopMove();
	local subState = obj.sq_GetVectorData(datas, 0);
	switch (subState)
	{
		case 1:
			local skillLevel = sq_GetSkillLevel(obj, 70);
			if (skillLevel > 0) 
			{
				local skilllevel = obj.sq_GetSkillLevel(105);
				local subState = obj.getSkillSubState();
				local power = obj.sq_GetPowerWithPassive(105, 41, 4, -1, 1.0);
				local power1 = obj.sq_GetPowerWithPassive(105, 41, 5, -1, 3.0);
				obj.sq_StartWrite();
				obj.sq_WriteDword(0);
				obj.sq_WriteDword(power);
				obj.sq_WriteDword(power1);
				obj.sq_SendCreatePassiveObjectPacket(24339, 0, 100, -1, 0);
				obj.sq_AddSetStatePacket(3, STATE_PRIORITY_USER, false);
			}
		break;
	}
}