function checkExecutableSkill_lightningshift(obj)
{
	if(!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_lightningshift);
	local posX = obj.getXPos();
	local posY = obj.getYPos();
	obj.getVar("p").clear_obj_vector();
	obj.getVar("pa").clear_obj_vector();
	obj.getVar().setBool(1, false);
	local Target = onGetTarget_lightningshift(obj, obj.sq_GetIntData(SKILL_lightningshift, 1), 2);
	local dir = obj.getDirection();
	local ydis = 0;
	if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL)) dir = ENUM_DIRECTION_LEFT;
	if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL)) dir = ENUM_DIRECTION_RIGHT;
	if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_DOWN , ENUM_SUBKEY_TYPE_ALL)) ydis = 30;
	if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_UP , ENUM_SUBKEY_TYPE_ALL)) ydis = -30;
	if(Target)
	{
		if(isUse)
		{
			if(posX > Target.getXPos())
				obj.setDirection(0);
			else if(posX < Target.getXPos())
				obj.setDirection(1);
			obj.getVar("p").clear_vector();
			obj.getVar("p").push_vector(sq_GetDistancePos(Target.getXPos(), obj.getDirection(), -60));
			obj.getVar("p").push_vector(Target.getYPos());
			obj.getVar("p").push_vector(posX);
			obj.getVar("p").push_vector(posY);
			obj.getVar("p").push_obj_vector(Target);
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(0);
			obj.sq_IntVectPush(sq_GetGroup(Target));
			obj.sq_IntVectPush(sq_GetUniqueId(Target));
			obj.sq_AddSetStatePacket(STATE_lightningshift, STATE_PRIORITY_USER, true);
			locakonhit(obj, "character/fighter/effect/animation/lightningshift/lightningshiftdasheffect01_00.ani", -15, 0, 0, 0, 100, 0, 1, 1.0, 0);
			obj.getVar().setBool(1, true);
			return true;
		}
	}else
	{
		if(isUse)
		{
			obj.getVar("p").clear_vector();
			obj.getVar("p").push_vector(sq_GetDistancePos(posX, obj.getDirection(), 100));
			obj.getVar("p").push_vector(posY + ydis);
			obj.getVar("p").push_vector(posX);
			obj.getVar("p").push_vector(posY);
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(0);
			obj.sq_IntVectPush(-1);
			obj.sq_IntVectPush(-1);
			obj.sq_AddSetStatePacket(STATE_lightningshift, STATE_PRIORITY_USER, true);
			locakonhit(obj, "character/fighter/effect/animation/lightningshift/lightningshiftdasheffect01_00.ani", -15, 0, 0, 0, 100, 0, 1, 1.0, 0);
			return true;
		}
	}
	return false;
}

function onEndCurrentAni_lightningshift(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	local posX = obj.getXPos();
	local posY = obj.getYPos();
	local x = obj.getVar("p").get_vector(0);
	local y = obj.getVar("p").get_vector(1);
	local dir = obj.getDirection();
	local ydis = 0;
	if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL)) dir = ENUM_DIRECTION_LEFT;
	if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL)) dir = ENUM_DIRECTION_RIGHT;
	if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_DOWN , ENUM_SUBKEY_TYPE_ALL)) ydis = 30;
	if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_UP , ENUM_SUBKEY_TYPE_ALL)) ydis = -30;
	switch (substate)
	{
		case 0:
		case 1:
		case 2:
		case 3:
		case 4:
		case 5:
			local Target = onGetTarget_lightningshift(obj, obj.sq_GetIntData(SKILL_lightningshift, 1), 2);
			if(Target)
			{
				x = Target.getXPos();
				y = Target.getYPos();
				obj.getVar().setBool(1, true);
			}else if(Target == null)
			{
				obj.getVar("p").clear_obj_vector();
				Target = onGetTarget_lightningshift(obj, obj.sq_GetIntData(SKILL_lightningshift, 1), 1);
				if(Target)
				{
					x = Target.getXPos();
					y = Target.getYPos();
					obj.getVar().setBool(1, true);
				}else
				if(Target == null)
				{
					Target = sq_GetObject(obj, obj.getVar("pa").get_vector(0), obj.getVar("pa").get_vector(1));
					if(Target)
					{
						x = Target.getXPos();
						y = Target.getYPos();
						obj.getVar().setBool(1, true);
					}
				}
			}
			if(posX > x)
				obj.setDirection(0);
			else if(posX < x)
				obj.setDirection(1);
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(substate + 1);
			if(Target)
			{
				obj.sq_IntVectPush(sq_GetGroup(Target));
				obj.sq_IntVectPush(sq_GetUniqueId(Target));
				obj.getVar("p").set_vector(0, sq_GetDistancePos(x, obj.getDirection(), -60));
				obj.getVar("p").set_vector(1, y);
				obj.getVar("p").push_obj_vector(Target);
			}else if(Target == null)
			{
				obj.sq_IntVectPush(-1);
				obj.sq_IntVectPush(-1);
				obj.setDirection(dir);
				obj.getVar("p").set_vector(0, sq_GetDistancePos(posX, obj.getDirection(), 100));
				obj.getVar("p").set_vector(1, posY + ydis);
				obj.getVar().setBool(1, false);
			}
			obj.sq_AddSetStatePacket(STATE_lightningshift, STATE_PRIORITY_USER, true);
			locakonhit(obj, "character/fighter/effect/animation/lightningshift/lightningshiftdasheffect01_00.ani", -15, 0, 0, 0, 100, 0, 1, 1.0, 0);
			obj.getVar("p").set_vector(2, posX);
			obj.getVar("p").set_vector(3, posY);
		break;
		case 6:
			local targetObj = onEndGetTarget_lightningshift(obj, obj.sq_GetIntData(SKILL_lightningshift, 1));
			if(targetObj != null && !targetObj.isDead())
			{
				x = targetObj.getXPos();
				y = targetObj.getYPos();
				obj.getVar().setBool(1, true);
			}
			if(posX > x)
				obj.setDirection(0);
			else if(posX < x)
				obj.setDirection(1);
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(substate + 1);
			if(targetObj)
			{
				obj.sq_IntVectPush(sq_GetGroup(targetObj));
				obj.sq_IntVectPush(sq_GetUniqueId(targetObj));
				obj.getVar("p").set_vector(0, sq_GetDistancePos(x, obj.getDirection(), -60));
				obj.getVar("p").set_vector(1, y);
			}else if(targetObj == null)
			{
				obj.sq_IntVectPush(-1);
				obj.sq_IntVectPush(-1);
				obj.setDirection(dir);
				obj.getVar("p").set_vector(0, sq_GetDistancePos(posX, obj.getDirection(), 160));
				obj.getVar("p").set_vector(1, posY + ydis);
				obj.getVar().setBool(1, false);
			}
			obj.sq_AddSetStatePacket(STATE_lightningshift, STATE_PRIORITY_USER, true);
			locakonhit(obj, "character/fighter/effect/animation/lightningshift/lightningshiftdasheffect01_00.ani", -15, 0, 0, 0, 100, 0, 1, 1.0, 0);
			obj.getVar("p").set_vector(2, posX);
			obj.getVar("p").set_vector(3, posY);
		break;
		case 7:
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
		break;
	}
}

function checkCommandEnable_lightningshift(obj)
{
	if (!obj) return false;
	return true;
}

function onSetState_lightningshift(obj, state, datas, isResetTimer)
{
	if (!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	local pAni = obj.sq_GetCurrentAni();
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	obj.getVar().setBool(0,false);
	if(!CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/fighter_3rd/lightningshift/ap_lightningshift.nut"))
		CNSquirrelAppendage.sq_AppendAppendage(obj, obj, SKILL_lightningshift, true, "character/fighter_3rd/lightningshift/ap_lightningshift.nut", true);
	if(obj.getVar().getBool(1) == true)
	{
		sq_setCurrentAxisPos(obj, 0, obj.getVar("p").get_vector(0));
		sq_setCurrentAxisPos(obj, 1, obj.getVar("p").get_vector(1));
	}else if(obj.getVar().getBool(1) == false)
	{
		sq_MoveToNearMovablePos(obj, obj.getVar("p").get_vector(0), obj.getVar("p").get_vector(1), 0, obj.getXPos(), obj.getYPos(), 0, 500, -1, 5);
	}
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_lightningshiftattack01_body + substate);
	obj.sq_SetCurrentAttackInfo(CUSTOM_ATK_lightningshiftattack01 + substate);
	obj.getVar("p" + substate).clear_obj_vector();
	obj.getVar("pa").clear_obj_vector();
	obj.getVar("pa").push_obj_vector(sq_GetObject(obj, obj.sq_GetVectorData(datas, 1),  obj.sq_GetVectorData(datas, 2)));
	obj.getVar("pa").clear_vector();
	obj.getVar("pa").push_vector(obj.sq_GetVectorData(datas, 1));
	obj.getVar("pa").push_vector(obj.sq_GetVectorData(datas, 2));
	lightningshiftEffect(obj);
	local attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_lightningshift, STATE_lightningshift, 0, 1.0);
	if(substate < 7)
		obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	local ani = obj.getCurrentAnimation();
	local delay = ani.getDelaySum(false);
	if(substate == 1 || substate == 3 || substate == 5)
	{
		obj.getVar().clear_vector();
		obj.getVar().push_vector(delay);
		obj.getVar().push_vector(obj.getXPos());
		obj.getVar().push_vector(150);
	}
	if(substate == 7)
	{
		local attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_lightningshift, STATE_lightningshift, 1, 1.0);
		obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
		locakonhit(obj, "character/fighter/effect/animation/lightningshift/lightningshiftattack08effect_00.ani", 0, 0, 0, 0, 100, 0, 1, 1.0, 0);
	}
}

function onProc_lightningshift(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	local pAni = obj.getCurrentAnimation();
	local currentT = sq_GetCurrentTime(pAni);
	local frameindex = sq_GetAnimationFrameIndex(pAni);
	switch (substate)
	{
		case 1:
		case 3:
		case 5:
			local delay = obj.getVar().get_vector(0);
			local srcX = obj.getVar().get_vector(1);
			local MoveX  = obj.getVar().get_vector(2);
			local v = sq_GetAccel(0, MoveX, currentT, delay, true);
			local dstX = sq_GetDistancePos(srcX, obj.getDirection(), v);
			if(obj.getVar().getBool(1) == true)
				sq_setCurrentAxisPos(obj, 0, dstX);
			else if(obj.getVar().getBool(1) == false)
				sq_MoveToNearMovablePos(obj, dstX, obj.getYPos(), 0, obj.getXPos(), obj.getYPos(), 0, 500, -1, 5);
		break;
	}
	if(substate < 7 && frameindex >= 1)
	{
		obj.getVar("lightningshift" + substate).setBool(0, true);
	}
}

function onAttack_lightningshift(obj, damager, boundingBox, isStuck)
{
	if(!obj) return;
	local subState = obj.getSkillSubState();
	obj.getVar("p" + subState).push_obj_vector(damager);
	if(obj.getVar().getBool(0) == false)
	{
		obj.sq_StartWrite();
		obj.sq_WriteDword(107);
		obj.sq_SendCreatePassiveObjectPacket(24333, 0, 60, 0, 60);
		locakonhit(damager, "character/fighter/effect/animation/lightningshift/lightningshifthiteffect01_00.ani", 0, 5, 60, 0, 100, 0, 1, 1.0, 0);
		sq_SetMyShake(obj, 4 + subState / 2, 100 + subState * 15);
		if(subState == 7)
		{
			sq_flashScreen(obj, 0, 100, 50, 200, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, 1);
			obj.sq_PlaySound("2ND_STRONG_LOWKICK_HIT");
		}
		else
			obj.sq_PlaySound("1ST_STRONG_LOWKICK_HIT");
		local objectManager = obj.getObjectManager();
		if (objectManager == null) return;
		for (local i = 0; i < objectManager.getCollisionObjectNumber(); i+=1)
		{
			local object = objectManager.getCollisionObject(i);
			if (object && obj.isEnemy(object) && object.isInDamagableState(obj) && object.isObjectType(OBJECTTYPE_ACTIVE))
			{
				if(!obj.getVar("p" + subState).is_obj_vector(object))
				{
					local activeObj = sq_GetCNRDObjectToActiveObject(object);
					if(!activeObj.isDead())
					{
						sq_AddHitObject(obj, activeObj);
					}
				}
			}
		}
		obj.getVar().setBool(0, true);
	}
}

function getScrollBasisPos_lightningshift(obj)
{
	if (!obj) return;
	local subState = obj.getSkillSubState();
	local destX = obj.getVar("p").get_vector(0);
	local xPos = obj.getXPos();
	local pAni = obj.getCurrentAnimation();
	local currentT = sq_GetCurrentTime(pAni);
	if(obj.getVar().getBool(1) == true)
		xPos = sq_GetAccel(xPos, destX, currentT, obj.getVar().get_vector(0), true);
	obj.sq_SetCameraScrollPosition(xPos, obj.getYPos(), 0);
	return true;
}

function onEndState_lightningshift(obj, new_state)
{
	if(!obj) return;
	local subState = obj.getSkillSubState();
	if(new_state != STATE_lightningshift)
	{
		obj.getVar("p").clear_obj_vector();
		obj.getVar("pa").clear_obj_vector();
		sq_SimpleMoveToNearMovablePos(obj, 1000);
	}
}

function lightningshiftEffect(obj)
{
	local lastX = sq_GetDistancePos(obj.getVar("p").get_vector(2), obj.getDirection(), 0);
	local lastY = obj.getVar("p").get_vector(3);
	local StartZ = 60;
	local StartX = sq_GetXPos(obj);
	local StartY = sq_GetYPos(obj);
	local lastZ = 60;
	local distance = sq_GetDistance(StartX, StartY - StartZ, lastX, lastY - lastZ, true);
	local len = 200;
	if(distance > 80)
	{
		local ani = sq_CreateAnimation("","character/fighter/effect/animation/lightningshift/lightningshiftdasheffect02_00.ani");
		local pooledObj = sq_CreatePooledObject(ani, true);
		local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), -10);
		pooledObj.setCurrentPos(posX, StartY, obj.getZPos() + 40);
		sq_AddObject(obj, pooledObj, 2, false);
		if(StartX > lastX)
			pooledObj.setCurrentDirection(1);
		else
			pooledObj.setCurrentDirection(0);
		local angle = GetRorateAngleByCurrentPos_lightningshif(StartX, StartY, StartZ, lastX, lastY, lastZ);
		local pAni = sq_GetCurrentAnimation(pooledObj);
		pAni.setImageRate(1.0, 1.0);
		sq_SetCustomRotate(pooledObj, angle * (distance.tofloat() / len.tofloat()));
		local ani = sq_CreateAnimation("","character/fighter/effect/animation/lightningshift/lightningshiftdasheffect02_01.ani");
		local pooledObj = sq_CreatePooledObject(ani, true);
		local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), -10);
		pooledObj.setCurrentPos(posX, StartY, obj.getZPos() + 40);
		sq_AddObject(obj, pooledObj, 2, false);
		if(StartX > lastX)
			pooledObj.setCurrentDirection(1);
		else
			pooledObj.setCurrentDirection(0);
		local angle = GetRorateAngleByCurrentPos_lightningshif(StartX, StartY, StartZ, lastX, lastY, lastZ);
		local pAni = sq_GetCurrentAnimation(pooledObj);
		pAni.setImageRate(1.0, 1.0);
		sq_SetCustomRotate(pooledObj, angle * (distance.tofloat() / len.tofloat()));
	}
}

function GetRorateAngleByCurrentPos_lightningshif(x1, y1, z1, x2, y2, z2)
{
	local X = x1;
	local Y = y1;
	local Z = z1;
	local posX = x2;
	local posY = y2;
	local posZ = z2;
	local offset = posX - X;
	local distance = sq_GetDistance(X, Y - Z, posX, posY - posZ, true);
	local w = posX - X;
	if(w < 0)
		w = -w;
	local h = (posY - posZ) - (Y - Z);
	local width = sq_Abs(posX - X);
	local angle = sq_Atan2(h.tofloat(), width.tofloat());
	return angle;
}

function onGetTarget_lightningshift(obj, distance, type)
{
	if(!obj) return null;
	local objectManager = obj.getObjectManager();
	if (objectManager == null)
		return null;
	local minDistance = 0;
	local target = null;
	for (local i = 0; i < objectManager.getCollisionObjectNumber(); i+=1)
	{
		local object = objectManager.getCollisionObject(i);
		if (object && obj.isEnemy(object) && object.isInDamagableState(obj) && object.isObjectType(OBJECTTYPE_ACTIVE) && object.getZPos() <= 90)
		{
			if(type == 1)
			{
				if(!obj.getVar("pa").is_obj_vector(object))
				{
					local activeObj = sq_GetCNRDObjectToActiveObject(object);
					if(!activeObj.isDead())
					{
						if(sq_GetDistanceObject(obj, object, false) < distance)
						{
							if (target == null || sq_GetDistanceObject(obj, object, false) < minDistance)
							{
								target = activeObj;
								minDistance = sq_GetDistanceObject(obj, object, false);
							}
						}
					}
				}
			}else if(type == 2)
			{
				if(!obj.getVar("p").is_obj_vector(object) && !obj.getVar("pa").is_obj_vector(object))
				{
					local activeObj = sq_GetCNRDObjectToActiveObject(object);
					if(!activeObj.isDead())
					{
						if(sq_GetDistanceObject(obj, object, false) < distance)
						{
							if (target == null || sq_GetDistanceObject(obj, object, false) < minDistance)
							{
								target = activeObj;
								minDistance = sq_GetDistanceObject(obj, object, false);
							}
						}
					}
				}
			}
		}
	}
	return target;
}

function onEndGetTarget_lightningshift(obj, distance)
{
	local targetObj = null;
	local targetObjLv = -1;
	local targetObjHp = 0;
	local objectManager = obj.getObjectManager();
	for(local i = 0; i < objectManager.getCollisionObjectNumber(); i++)
	{
		local object = objectManager.getCollisionObject(i);
		local dis = sq_GetDistanceObject(object, obj, false);
		if(object && object.isObjectType(OBJECTTYPE_ACTIVE) && obj.isEnemy(object) && object.isInDamagableState(obj) && dis <= distance)
		{
			local activeObj = sq_GetCNRDObjectToActiveObject(object);
			if(activeObj.isDead())continue;
			local isReplace = true;
			switch(targetObjLv)
			{
				case -1:
					if(sq_IsBoss(activeObj))
						targetObjLv = 2;
					else if(sq_IsNamed(activeObj))
						targetObjLv = 1;
					else
						targetObjLv = 0;
				break;
				case 0:
					if(sq_IsBoss(activeObj))
						targetObjLv = 2;
					else if(sq_IsNamed(activeObj))
						targetObjLv = 1;
					else if(targetObjHp > activeObj.getHp())
						isReplace = false;
				break;
				case 1:
					if(sq_IsBoss(activeObj))
						targetObjLv = 2;
					else if(sq_IsNamed(activeObj))
					{
						if(targetObjHp > activeObj.getHp())
							isReplace = false;
					}
					else
						isReplace = false;
					break;
					case 2:
						if(sq_IsBoss(activeObj))
						{  
							if(targetObjHp > activeObj.getHp())
								isReplace = false;
						}
						else
							isReplace = false;
				break;
			}
			if(isReplace)
			{
				targetObj = activeObj;
				targetObjHp = activeObj.getHp();
			}
		}
	}
	return targetObj;
}