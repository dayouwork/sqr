GatlingpointmarkXspeed <- 600
GatlingpointmarkYspeed <- 600

function checkExecutableSkill_Gatling(obj)
{
	if(!obj) return;
	local useskill = obj.sq_IsUseSkill(12);
	if (useskill)
	{
		local level = sq_GetSkillLevel(obj, 249);
		if (level > 0)
		{
			sq_IntVectorClear(sq_GetGlobalIntVector());
			sq_IntVectorPush(sq_GetGlobalIntVector(), 0);
			sq_AddSetStatePacketActiveObject(obj, 120, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
		}
		return true;
	}
	return false;
}


function onCreateObject_Gatling(obj, createObject)
{
	if(!obj) return;
	local object = sq_GetCNRDObjectToCollisionObject(createObject);
	if(!object) return;
	local objectindex = object.getCollisionObjectIndex();
	local level = sq_GetSkillLevel(obj, 249);
	if (level > 0)
	{
		if(objectindex == 22203)
		{
			object.sendDestroyPacket(true);
			obj.sq_StartWrite();
			obj.sq_WriteDword(1);
			obj.sq_SendCreatePassiveObjectPacket(24334, 0, 130, 0, 63);
		}
		if(objectindex == 22240)
		{
			object.sendDestroyPacket(true);
			obj.sq_StartWrite();
			obj.sq_WriteDword(100);
			obj.sq_SendCreatePassiveObjectPacket(24334, 0, 123, 0, 170);
		}
		if(objectindex == 22287)
		{
			object.sendDestroyPacket(true);
			obj.sq_StartWrite();
			obj.sq_WriteDword(103);
			obj.sq_SendCreatePassiveObjectPacket(24334, 0, 123, 0, 170);
		}
	}
}

function onSetState_Gatling(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local subState = obj.sq_GetVectorData(datas, 0);
	local subState1 = obj.sq_GetVectorData(datas, 1);
	local subState2 = obj.sq_GetVectorData(datas, 2);
	local skillIndex = obj.getCurrentSkillIndex();
	switch (skillIndex)
	{
		case 40:
			if(obj.isCurrentCutomAniIndex(18) && sq_GetSkillLevel(obj, 249) > 0)
			{
				local ani = obj.getCurrentAnimation();
				ani.setSpeedRate(100.0);
				local delay = ani.getDelaySum(false);
				obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
					SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
				local ndelay = ani.getDelaySum(false);
				local speed = delay.tofloat() / ndelay.tofloat();
				gunner_als(obj, "character/gunner/effect/animation/interlocksatellite/steyrheavyrifle/bullet_shot_export.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
		break;
	}
}

function onSetState_gunner_skill_new(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();
	switch (subState)
	{
		case 0:
			obj.sq_PlaySound("GN_GATLING_01");
			local ani = obj.sq_GetThrowChargeAni(1);
			obj.setCurrentAnimation(ani);
			obj.sq_IsEnterSkillLastKeyUnits(121);
			obj.getVar("flag").clear_vector();
			obj.getVar("flag").push_vector(0);
			obj.getVar("Gatlingpointmark").clear_vector();
			obj.getVar("Gatlingpointmark").push_vector(sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 180));
			obj.getVar("Gatlingpointmark").push_vector(obj.getYPos());
		break;
		case 1:
			local ani = obj.sq_GetThrowShootAni(1);
			obj.setCurrentAnimation(ani);
			if(obj.sq_IsMyControlObject())
			{
				obj.sq_StartWrite();
				obj.sq_WriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, obj.getVar("Gatlingpointmark").get_vector(0), obj.getVar("Gatlingpointmark").get_vector(1), 0);
			}
		break;
	}
}

function onProcCon_gunner_skill_new(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	local pAni = obj.getCurrentAnimation();
	local frmIndex = obj.sq_GetCurrentFrameIndex(pAni);
	local currentT = sq_GetCurrentTime(pAni);
	switch (substate)
	{
		case 0:
			if(obj.isDownSkillLastKey() && frmIndex >= 3 && obj.getVar("flag").get_vector(0) == 0)
			{
				local posX = obj.getXPos();
				local posY = obj.getYPos();
				local offsetX = 180;
				offsetX = obj.sq_GetDistancePos(posX, obj.sq_GetDirection(), offsetX);
				local vx = GatlingpointmarkXspeed;
				local vy = GatlingpointmarkYspeed;
				obj.sq_AddAimPointMark(offsetX, posY, vx.tointeger(), vy.tointeger());
				obj.getVar("flag").set_vector(0, 1);
			}
			if(!obj.isDownSkillLastKey() && frmIndex >= 3 || obj.getVar("flag").get_vector(0) == 1 && currentT >= 900)
			{
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(1);
				obj.sq_AddSetStatePacket(120, STATE_PRIORITY_USER, true);
			}
		break;
	}
}

function onEndState_gunner_skill_new(obj, new_state)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	switch (substate)
	{
		case 0:
			if(obj.getVar("flag").get_vector(0) == 1)
			{
				local posX = obj.getXPos();
				local posY = obj.getYPos();
				local aimPosX = obj.sq_GetAimPosX(posX, posY, false);
				local aimPosY = obj.sq_GetAimPosY(posX, posY, false);
				obj.getVar("Gatlingpointmark").set_vector(0, aimPosX);
				obj.getVar("Gatlingpointmark").set_vector(1, aimPosY);
				GunnerTargetWarning(obj, obj.getVar("Gatlingpointmark").get_vector(0), obj.getVar("Gatlingpointmark").get_vector(1), 2.5);
			}
			obj.sq_RemoveAimPointMark();
		break;
	}
}

function onEndCurrentAni_gunner_skill_new(obj)
{
	if(!obj) return;
	if(!obj.sq_IsMyControlObject()) return;
	local subState = obj.getSkillSubState();
	switch (subState)
	{
		case 1:
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
		break;
	}
}

function GunnerTargetWarning(obj, x, y, speed)
{
	local ani = sq_CreateAnimation("", "passiveobject/common/animation/gunnertargetwarningterribledodge.ani");
	ani.setSpeedRate(speed.tofloat() * 100);
	local pooledObj = sq_CreatePooledObject(ani, true);
	sq_SetCurrentDirection(pooledObj, sq_GetDirection(obj));
	pooledObj.setCurrentPos(x - 1, y, 0);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	sq_AddObject(obj, pooledObj, OBJECTTYPE_DRAWONLY, false);
	local ani = sq_CreateAnimation("", "passiveobject/common/animation/gunnertargetwarningterribledodge.ani");
	ani.setSpeedRate(speed.tofloat() * 100);
	ani.setImageRateFromOriginal(-1.0, 1.0);
	local pooledObj = sq_CreatePooledObject(ani, true);
	sq_SetCurrentDirection(pooledObj, sq_GetDirection(obj));
	pooledObj.setCurrentPos(x + 1, y, 0);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, 2);
	sq_AddObject(obj, pooledObj, OBJECTTYPE_DRAWONLY, false);
}