function onAfterSetState_gunner_throw(obj, state, datas, isResetTimer)
{
	if (!obj) return;
	local index = obj.getThrowIndex();
	local throwState = obj.getThrowState();
	local subState0 = obj.sq_GetVectorData(datas, 0);
	local subState1 = obj.sq_GetVectorData(datas, 1);
	local subState2 = obj.sq_GetVectorData(datas, 2);
	switch (index)
	{
		case 50:
			obj.getVar("substate").clear_vector();
			obj.getVar("substate").push_vector(subState0);
			obj.getVar("substate").push_vector(subState1);
			obj.getVar("substate").push_vector(subState2);
			if(obj.sq_GetSkillLevel(123) > 0)
			{
				local ani = obj.getCurrentAnimation();
				ani.setSpeedRate(100.0);
				local delay = ani.getDelaySum(false);
				obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
				local ndelay = ani.getDelaySum(false);
				local turedelay = delay.tofloat() / ndelay.tofloat();
				local movespeedadd = 50 / turedelay;
				obj.getVar("50delay").clear_vector();
				obj.getVar("50delay").push_vector(ndelay + movespeedadd.tointeger());
				obj.getVar("50delay").setFloat(0, turedelay);
				if(throwState == 0)
				{
					obj.getVar("exppointmark").clear_vector();
					obj.getVar("exppointmark").push_vector(0);
					obj.getVar("exppointmark").push_vector(0);
					obj.getVar("exppointmark").push_vector(0);
				}
				obj.sq_IsEnterSkillLastKeyUnits(50);
			}
		break;
	}
}



function onSetState_gunner_throw(obj, state, datas, isResetTimer)
{
	if (!obj) return;
	local index = obj.getThrowIndex();
	local throwState = obj.getThrowState();
	local subState0 = obj.sq_GetVectorData(datas, 0);
	local subState1 = obj.sq_GetVectorData(datas, 1);
	local subState2 = obj.sq_GetVectorData(datas, 2);
	obj.getVar("substate").clear_vector();
	obj.getVar("substate").push_vector(subState0);
	obj.getVar("substate").push_vector(subState1);
	obj.getVar("substate").push_vector(subState2);
	switch (index)
	{
		case 45:
			if(throwState == 0)
			{
				obj.getVar("exppointmark45").clear_vector();
				obj.getVar("exppointmark45").push_vector(0);
				obj.getVar("exppointmark45").push_vector(0);
				obj.getVar("exppointmark45").push_vector(0);
			}
		break;
	}
	local state = obj.sq_GetVectorData(datas, 0);
	local skillIndex = obj.getCurrentSkillIndex();
	if(skillIndex == 78 && state == 0)
	{
		sq_SendMessage(obj, OBJECT_MESSAGE_UNBREAKABLE, 1, 0);
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(10);
		obj.sq_AddSetStatePacket(119, STATE_PRIORITY_USER, true);
	}
	if(skillIndex == 76 && obj.sq_GetSkillLevel(243) > 0)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(154, STATE_PRIORITY_USER, true);
	}
	if(skillIndex == 103 && obj.sq_GetSkillLevel(243) > 0)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(155, STATE_PRIORITY_USER, true);
	}
}

function onProc_gunner_throw(obj)
{
	if (!obj) return;
	local index = obj.getThrowIndex();
	local throwState = obj.getThrowState();
	switch (index)
	{
		case 50:
			if(throwState == 0 && obj.sq_GetSkillLevel(123) > 0)
			{
				local pAni = obj.getCurrentAnimation();
				local frame = sq_GetAnimationFrameIndex(pAni);
				local currentT = sq_GetCurrentTime(pAni);
				local stateTime = obj.sq_GetStateTimer();
				if(obj.getVar("exppointmark").get_vector(0) == 0 && currentT >= obj.getVar("50delay").get_vector(0) && obj.isDownSkillLastKey())
				{
					local posX = obj.getXPos();
					local posY = obj.getYPos();
					local offsetX = 130;
					offsetX = obj.sq_GetDistancePos(posX, obj.sq_GetDirection(), offsetX);
					local vx = obj.sq_GetIntData(50, 2) * obj.getVar("50delay").getFloat(0);
					local vy = obj.sq_GetIntData(50, 3) * obj.getVar("50delay").getFloat(0);
					obj.sq_AddAimPointMark(offsetX, posY, vx.tointeger(), vy.tointeger());
					obj.getVar("exppointmark").set_vector(0, 1);
				}
			}
		break;
		case 45:
			if(obj.sq_GetSkillLevel(249) > 0)
			{
				local Object = obj.getMyPassiveObject(48012, obj.getMyPassiveObjectCount(48012)-1);
				if(Object)
				{
					local posX = Object.getXPos();
					local posY = Object.getYPos();
					if(Object.getXPos() > obj.getXPos())
						sq_SetCurrentDirection(Object, 0);
					else if(Object.getXPos() < obj.getXPos())
						sq_SetCurrentDirection(Object, 1);
					if(obj.getVar("exppointmark45").get_vector(2) == 0)
					{
						local count = sq_GetIntData(obj, 45, 7);
						for (local i = 0; i < count; i++)
						{
							if (obj.isMyControlObject())
							{
								obj.sq_StartWrite();
								obj.sq_WriteDword(0);
								obj.sq_WriteDword(-15);
								obj.sq_WriteWord(600 + i * 30 + sq_getRandom(30, 65) * i);
								obj.sq_WriteWord(400 + sq_getRandom(-180, 180));
								obj.sq_WriteWord(posY + sq_getRandom(-50, 50));
								sq_SendCreatePassiveObjectPacketPos(obj, 24201, 0, sq_GetDistancePos(posX, obj.getDirection(), -400) + sq_getRandom(-50, 50), posY + sq_getRandom(-50, 50), 400);
							}
						}
						obj.getVar("exppointmark45").set_vector(2, 1);
					}
				}
			}
		break;
	}
}


function onCreateObject_gunner_throw(obj, createObject)
{
	if(!obj) return;
	local object = sq_GetCNRDObjectToCollisionObject(createObject);
	if(!object) return;
	local objectindex = object.getCollisionObjectIndex();
	local index = obj.getThrowIndex();
	if(obj.sq_GetSkillLevel(249) > 0)
	{
		if(objectindex == 48012)
		{
			obj.sq_PlaySound("STINGER_SHOT_FALL_TP");
			object.sendDestroyPacket(true);
		}
	}
}


function onEndState_gunner_throw(obj, new_state)
{
	if (!obj) return;
	local index = obj.getThrowIndex();
	local throwState = obj.getThrowState();
	if(obj.sq_GetSkillLevel(123) > 0)
	{
		if(throwState == 1 && obj.getVar("exppointmark").get_vector(0) == 1)
		{
			local posX = obj.getXPos();
			local posY = obj.getYPos();
			local aimPosX = obj.sq_GetAimPosX(posX, posY, false);
			local aimPosY = obj.sq_GetAimPosY(posX, posY, false);
			obj.getVar("exppointmark").set_vector(1, aimPosX);
			obj.getVar("exppointmark").set_vector(2, aimPosY);
		}
		obj.sq_RemoveAimPointMark();
	}
}