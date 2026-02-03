function onSetState_BladeSpirit(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();
	switch(subState)
	{
		case 44:
			local ani = obj.sq_GetThrowChargeAni(1);
			obj.setCurrentAnimation(ani);
			local skill_level = sq_GetSkillLevel(obj, 44);
			local castTime = sq_GetCastTime(obj, 44, skill_level);
			local animation = sq_GetCurrentAnimation(obj);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local setdelay = animation.getDelaySum(2, 2);
			obj.getVar("throwdelay").clear_vector();
			obj.getVar("throwdelay").push_vector(setdelay);
			if (setdelay != obj.getVar("throwdelay").get_vector(0))
			{
				animation.setFrameDelay(2, setdelay, true);
			}
			local maxTime = castTime - animation.getDelaySum(0, 1);
			animation.setFrameDelay(2, maxTime, true);
			sq_StartDrawCastGauge(obj, castTime, true);
			obj.sq_PlaySound("SM_STONE_SHOWER");
			obj.sq_SetSuperArmor(POD_VAR_SUPERARMOR);
		break;
		case 45:
			local leftPress = sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL);
			local rightPress = sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL);
			local aniindex = 1;
			if(sq_GetDirection(obj) == ENUM_DIRECTION_RIGHT && rightPress) aniindex = 0;
			if(sq_GetDirection(obj) == ENUM_DIRECTION_LEFT && leftPress) aniindex = 0;
			local ani = obj.sq_GetThrowShootAni(aniindex);
			obj.setCurrentAnimation(ani);
			local len = 0;
			if(sq_GetDirection(obj) == ENUM_DIRECTION_RIGHT && rightPress) len = 300;
			if(sq_GetDirection(obj) == ENUM_DIRECTION_LEFT && leftPress) len = 300;
			obj.sq_StartWrite();
			obj.sq_WriteDword(0);
			obj.sq_SendCreatePassiveObjectPacket(24398, 0, 0 + len, 0, 0);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
		break;
	}
}

function onEndState_BladeSpirit(obj, new_state)
{
	if(!obj) return;
	local subState = obj.getSkillSubState();
	if(new_state != 101)
	{
		sq_EndDrawCastGauge(obj);
		obj.sq_RemoveSuperArmor(POD_VAR_SUPERARMOR);
	}
}

function onEndCurrentAni_BladeSpirit(obj)
{
	if(!obj) return;
	if(!obj.isMyControlObject()) return;
	local subState = obj.getSkillSubState();
	switch(subState)
	{
		case 45:
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
		case 44:
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(45);
			obj.sq_AddSetStatePacket(101, STATE_PRIORITY_USER, true);
		break;
	}
}

function AddaAni_Als(obj, VarName, aniFilename, disX, disY, disZ, imgangle, imgRate, SpeedRate, layer, Parent)
{
	local angle = imgangle;
	local ani = sq_CreateAnimation("", aniFilename);
	sq_SetfRotateAngle(ani, sq_ToRadian(-angle.tofloat()));
	local sizeRate = imgRate;
	local size = sizeRate.tofloat() / 100.0;
	ani.setImageRateFromOriginal(size, size);
	ani.setAutoLayerWorkAnimationAddSizeRate(size);
	ani.setSpeedRate(100.0 * SpeedRate);
	local pooledObj = sq_CreatePooledObject(ani, true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX, obj.getYPos() + disY, obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	if(Parent == 1)
	{
		sq_moveWithParent(obj, pooledObj);
	}
	sq_SetEnumDrawLayer(pooledObj, layer);
	sq_AddObject(obj, pooledObj, 2, false);
	obj.getVar(VarName).push_obj_vector(pooledObj);
}