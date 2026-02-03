function onSetState_HeatingFurnace(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local index = obj.getThrowIndex();
	local throwState = obj.getThrowState();
	local subState0 = obj.sq_GetVectorData(datas, 0);
	local subState1 = obj.sq_GetVectorData(datas, 1);
	local subState2 = obj.sq_GetVectorData(datas, 2);
	obj.getVar("substate").clear_vector();
	obj.getVar("substate").push_vector(subState0);
	obj.getVar("substate").push_vector(subState1);
	obj.getVar("substate").push_vector(subState2);
	local level = sq_GetSkillLevel(obj, 70);
	if(level > 0)
	{
		sq_IntVectorClear(sq_GetGlobalIntVector());
		sq_IntVectorPush(sq_GetGlobalIntVector(), 5);
		sq_AddSetStatePacketActiveObject(obj, state_newmegadrill, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
	}
}

function onSetState_newmegadrill(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	switch (substate)
	{
		case 0:
			local ani = obj.sq_GetThrowChargeAni(1);
			obj.setCurrentAnimation(ani);
			local skillLevel = sq_GetSkillLevel(obj, 104);
			local castTime = sq_GetCastTime(obj, 104, skillLevel);
			local animation = sq_GetCurrentAnimation(obj);
			sq_SetFrameDelayTime(animation, 0, castTime);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			sq_StartDrawCastGauge(obj, castTime, true);
		break;
		case 1:
			local ani = obj.sq_GetThrowShootAni(1);
			obj.setCurrentAnimation(ani);
			obj.sq_StartWrite();
			obj.sq_WriteDword(0);
			obj.sq_WriteDword(-18);
			obj.sq_SendCreatePassiveObjectPacket(24201, 0, 30, 0, 150);
		break;
		case 5:
			obj.sq_SetCurrentAnimation(47);
			local skillLevel = sq_GetSkillLevel(obj, 106);
			local castTime = sq_GetCastTime(obj, 106, skillLevel);
			local animation = sq_GetCurrentAnimation(obj);
			sq_SetFrameDelayTime(animation, 1, castTime);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			sq_StartDrawCastGauge(obj, castTime, true);
		break;
		case 6:
			obj.sq_SetCurrentAnimation(heatingfurnacenewbody_ani);
			local animation = sq_GetCurrentAnimation(obj);
			local delay1 = animation.getDelaySum(0, 3);
			local delay2 = animation.getDelaySum(4, 6);
			obj.getVar("delay").clear_vector();
			obj.getVar("delay").push_vector(delay1);
			obj.getVar("delay").push_vector(delay2);
			obj.sq_StartWrite();
			obj.sq_WriteDword(0);
			obj.sq_WriteDword(-19);
			obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, -1, 0);
		break;
		case 10:
			obj.sq_PlaySound("WZ_REDCANDY_02");
			local ani = obj.sq_GetThrowChargeAni(2);
			obj.setCurrentAnimation(ani);
			ani.setSpeedRate(100.0);
			local skill_level = sq_GetSkillLevel(obj, 99);
			local castTime = sq_GetCastTime(obj, 99, skill_level);
			local currentAni = obj.getCurrentAnimation();
			local currentDelay = currentAni.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local currentDelayH = currentAni.getDelaySum(false);
			local speedRate = currentDelayH.tofloat() / currentDelay.tofloat();
			local currentCastTime = (castTime.tofloat() * speedRate).tointeger();
			obj.getVar("jackfall").clear_vector();
			obj.getVar("jackfall").push_vector(currentCastTime);
			sq_StartDrawCastGauge(obj, currentCastTime, true);
		break;
		case 11:
			local ani = obj.sq_GetThrowShootAni(2);
			obj.setCurrentAnimation(ani);
			local Skilllevel = sq_GetSkillLevel(obj, 99);
			local lifeTime = sq_GetLevelData(obj, 99, 0, Skilllevel);
			obj.sq_StartWrite();
			obj.sq_WriteDword(0);
			obj.sq_WriteDword(10);
			obj.sq_WriteDword(lifeTime);
			obj.sq_SendCreatePassiveObjectPacket(24336, 0, sq_GetIntData(obj, 99, 7), 0, sq_GetIntData(obj, 99, 9) * 13 / 10);
		break;
	}
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED,
		SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onProcCon_newmegadrill(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	local pAni = obj.getCurrentAnimation();
	local frmIndex = obj.sq_GetCurrentFrameIndex(pAni);
	local currentT = sq_GetCurrentTime(pAni);
	if(substate == 6)
	{
		if(frmIndex == 4)
			sq_setCurrentAxisPos(obj, 2, 80);
		if(frmIndex == 5)
			sq_setCurrentAxisPos(obj, 2, 40);
		if(frmIndex >= 6 && frmIndex < 18)
			sq_setCurrentAxisPos(obj, 2, 15);
		if(frmIndex >= 18)
			sq_setCurrentAxisPos(obj, 2, 0);
	}
	if (substate == 10)
	{
		if(currentT > obj.getVar("jackfall").get_vector(0))
		{
			sq_IntVectorClear(sq_GetGlobalIntVector());
			sq_IntVectorPush(sq_GetGlobalIntVector(), substate + 1);
			sq_AddSetStatePacketActiveObject(obj, state_newmegadrill, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
		}
	}
}

function onEndCurrentAni_newmegadrill(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	switch (substate)
	{
		case 0:
		case 5:
		case 10:
			sq_IntVectorClear(sq_GetGlobalIntVector());
			sq_IntVectorPush(sq_GetGlobalIntVector(), substate + 1);
			sq_AddSetStatePacketActiveObject(obj, state_newmegadrill, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
		break;
		case 1:
		case 6:
		case 11:
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
		break;
	}
}

function onEndState_newmegadrill(obj, new_state)
{
	if(!obj) return;
	sq_EndDrawCastGauge(obj);
}


function onAfterSetState_transformflapperex(obj, state, datas, isResetTimer)
{
    if(!obj) return;
    local subState = obj.sq_GetVectorData(datas, 0);
    obj.getVar("subState1").clear_vector();
    obj.getVar("subState1").push_vector(subState);
}

function onKeyFrameFlag_transformflapper(obj,flagIndex)
{
	if(sq_GetSkillLevel(obj, 70)<1) return false;
	local substate = obj.getVar("subState1").get_vector(0);
	if(substate == 0)
	{
		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(202);
			obj.sq_SendCreatePassiveObjectPacket(24336, 0, 130, -1, -30);
		}
	}
	if(substate == 1)
	{
		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(202);
			obj.sq_SendCreatePassiveObjectPacket(24336, 0, 130, -1, -30);
		}
	}
	if(substate == 2)
	{
		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(202);
			obj.sq_SendCreatePassiveObjectPacket(24336, 0, 130, -1, -30);
		}
	}
	return true;
}


function onAfterSetState_transformflapper(obj, state, datas, isResetTimer)
{
    if(!obj) return;
    local subState = obj.sq_GetVectorData(datas, 0);
    obj.getVar("subState2").clear_vector();
    obj.getVar("subState2").push_vector(subState);
}

function onKeyFrameFlag_transformflapperex(obj,flagIndex)
{
	if(sq_GetSkillLevel(obj, 70)<1) return false;
	local substate = obj.getVar("subState2").get_vector(0);
	if(substate == 0)
	{
		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(203);
			obj.sq_SendCreatePassiveObjectPacket(24336, 0, 230, -1, -30);
		}
	}
	if(substate == 1)
	{
		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(203);
			obj.sq_SendCreatePassiveObjectPacket(24336, 0, 230, -1, -30);
		}
	}
	if(substate == 2)
	{
		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(203);
			obj.sq_SendCreatePassiveObjectPacket(24336, 0, 230, -1, -30);
		}
	}
	return true;
}