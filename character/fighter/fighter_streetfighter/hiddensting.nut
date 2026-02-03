function onAfterSetState_hiddensting(obj, state, datas, isResetTimer)
{
	if (!obj) return;
	local level = sq_GetSkillLevel(obj, 123);
	if(level > 0)
	{
		sq_IntVectorClear(sq_GetGlobalIntVector());
		sq_IntVectorPush(sq_GetGlobalIntVector(), 0);
		sq_AddSetStatePacketActiveObject(obj, 120, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
	}
}

function onAfterSetState_Mount(obj, state, datas, isResetTimer)
{
	if (!obj) return;
	local level = sq_GetSkillLevel(obj, 123);
	if(level > 0)
	{
		sq_IntVectorClear(sq_GetGlobalIntVector());
		sq_IntVectorPush(sq_GetGlobalIntVector(), 5);
		sq_AddSetStatePacketActiveObject(obj, 120, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
	}
}

function onSetState_skill_new(obj, state, datas, isResetTimer)
{
	if (!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	local pAni = obj.sq_GetCurrentAni();
	obj.setSkillSubState(substate);
	switch (substate)
	{
		case 0:
			local ani = obj.sq_GetThrowChargeAni(0);
			obj.setCurrentAnimation(ani);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
		break;
		case 1:
			local ani = obj.sq_GetThrowShootAni(0);
			obj.setCurrentAnimation(ani);
			obj.sq_StartWrite();
			obj.sq_WriteDword(0);
			obj.sq_WriteDword(-13);
			obj.sq_SendCreatePassiveObjectPacket(24201, 0, 0, 1, 0);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			sq_SetMyShake(obj, 5, 300);
		break;
		case 5:
			obj.getVar("flag").clear_vector();
			obj.getVar("flag").push_vector(0);
			obj.sq_SetCurrentAnimation(34);
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "passiveobject/skillre/fighter/animation/mount/110lvepicweapona/mountpoisonreadyfront_00.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			locakonhit(obj, "passiveobject/skillre/fighter/animation/mount/110lvepicweapona/mountpoisonreadyback_00.ani", 0, -1, 0, 0, 100, 0, 1, speed, 0);
		break;
	}
}

function onProcCon_skill_new(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	local ani = obj.getCurrentAnimation();
	local frameIndex = sq_GetAnimationFrameIndex(ani);
	switch (substate)
	{
		case 0:
			local currentT = sq_GetCurrentTime(ani);
			if (currentT >= 100)
			{
				sq_IntVectorClear(sq_GetGlobalIntVector());
				sq_IntVectorPush(sq_GetGlobalIntVector(), 1);
				sq_AddSetStatePacketActiveObject(obj, 120, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
			}
		break;
		case 5:
			if(frameIndex >= 4 && obj.getVar("flag").get_vector(0) <= 0)
			{
				obj.sq_StartWrite();
				obj.sq_WriteDword(0);
				obj.sq_SendCreatePassiveObjectPacket(24333, 0, 0, 0, 0);
				sq_SetMyShake(obj, 8, 300);
				obj.getVar("flag").set_vector(0, 1);
			}
		break;
	}
}

function onEndCurrentAni_skill_new(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	switch (substate)
	{
		case 0:
			sq_IntVectorClear(sq_GetGlobalIntVector());
			sq_IntVectorPush(sq_GetGlobalIntVector(), 1);
			sq_AddSetStatePacketActiveObject(obj, 120, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
		break;
		case 1:
		case 5:
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
		break;
	}
}