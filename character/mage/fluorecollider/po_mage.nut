MAGEOBJ_SUB_STATE_0 <- 10
MAGEOBJ_SUB_STATE_1 <- 11
MAGEOBJ_SUB_STATE_2 <- 12
MAGEOBJ_SUB_STATE_3 <- 13
MAGEOBJ_SUB_STATE_4 <- 14

function setCustomData_po_Mage_Shared(obj, receiveData)
{
	if(!obj) return;
	local pChr = obj.getTopCharacter();
	local id = receiveData.readDword();
	obj.getVar("id").clear_vector();
	obj.getVar("id").push_vector(id);
	if(id == 0)
	{
		local attackBonusRate = receiveData.readDword();
		local attackBonusRate2 = receiveData.readDword();		
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(0);
		obj.getVar("attackrate").clear_vector();
		obj.getVar("attackrate").push_vector(attackBonusRate);
		obj.getVar("attackrate").push_vector(attackBonusRate2);
		obj.getVar("enemy").clear_obj_vector();
		local pIntVec = sq_GetGlobalIntVector();
		sq_IntVectorClear(pIntVec);
		obj.addSetStatePacket(MAGEOBJ_SUB_STATE_0, pIntVec, STATE_PRIORITY_AUTO, false, "");
	}
}

function setState_po_Mage_Shared(obj, state, datas)
{
	local id = obj.getVar("id").get_vector(0);
	local pChr = obj.getTopCharacter();
	local passiveState = state;
	obj.getVar("state").set_vector(0, passiveState);
	if(id == 0)
	{
		if(passiveState == MAGEOBJ_SUB_STATE_0)
		{
			local ani = sq_CreateAnimation("", "passiveobject/character/mage/animation/homonculous/fluorecollider/create_body.ani");
			obj.setCurrentAnimation(ani);
			local Ani = sq_CreateAnimation("", "passiveobject/character/mage/Animation/Homonculous/FluoreCollider/create_body_glow.ani");
			local Ani2 = sq_CreateAnimation("", "passiveobject/character/mage/Animation/Homonculous/FluoreCollider/create_wheel.ani");
			local CurrentAni = sq_GetCurrentAnimation(obj);
			CurrentAni.addLayerAnimation(10001, Ani, true);
			CurrentAni.addLayerAnimation(-1, Ani2, true);
			local size = sq_GetIntData(pChr, 105, 20);
			local sizerate = size.tofloat() / 100;
			local ani = sq_CreateAnimation("", "passiveobject/character/mage/animation/homonculous/fluorecollider/create_area.ani");
			ani.setFrameDelay(1, 9999999, true);
			ani.setImageRateFromOriginal(sizerate * 0.9, sizerate * 0.9);
			ani.setAutoLayerWorkAnimationAddSizeRate(sizerate * 0.9);
			local pooledObj = sq_CreatePooledObject(ani, true);
			local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 0);
			pooledObj.setCurrentPos(posX, obj.getYPos() + 0, obj.getZPos() + 0);
			pooledObj.setCurrentDirection(obj.getDirection());
			sq_moveWithParent(obj, pooledObj);
			sq_SetEnumDrawLayer(pooledObj, 2);
			sq_AddObject(obj, pooledObj, 2, false);
			obj.getVar("hitEffectObj").push_obj_vector(pooledObj);
		}
		else if(passiveState == MAGEOBJ_SUB_STATE_1)
		{
			SetValidpassiveobject(obj);
			obj.sq_PlaySound("THUNDERC_ELEC_LOOP", 10500);
			local ani = sq_CreateAnimation("", "passiveobject/character/mage/animation/homonculous/fluorecollider/stay_body.ani");
			obj.setCurrentAnimation(ani);
			local CurrentAni = obj.getCurrentAnimation();
			local AddAni = sq_CreateAnimation("", "passiveobject/character/mage/animation/homonculous/fluorecollider/fluorerun.ani");
			CurrentAni.addLayerAnimation(10001, AddAni, true);
			local size = sq_GetIntData(pChr, 105, 20);
			local sizerate = size.tofloat() / 100;
			sq_SetAttackBoundingBoxSizeRate(CurrentAni, sizerate * 0.9, sizerate * 0.9, 1.0);
			local ani = sq_CreateAnimation("", "passiveobject/character/mage/animation/homonculous/fluorecollider/create_area1.ani");
			ani.setFrameDelay(0, 9999999, true);
			ani.setImageRateFromOriginal(sizerate * 0.9, sizerate * 0.9);
			ani.setAutoLayerWorkAnimationAddSizeRate(sizerate * 0.9);
			local pooledObj = sq_CreatePooledObject(ani, true);
			local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 0);
			pooledObj.setCurrentPos(posX, obj.getYPos() + 0, obj.getZPos() + 0);
			pooledObj.setCurrentDirection(obj.getDirection());
			sq_moveWithParent(obj, pooledObj);
			sq_SetEnumDrawLayer(pooledObj, 2);
			sq_AddObject(obj, pooledObj, 2, false);
			local AttackTerm = sq_GetIntData(pChr, 105, 6);
			obj.setTimeEvent(0, AttackTerm, 0, false);
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 0);
			local attackBonusRate = obj.getVar("attackrate").get_vector(0);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackPower(attackInfo, attackBonusRate);
			sq_SetCurrentAttackeHitStunTime(attackInfo, 0);
			local objectManager = obj.getObjectManager();
			for (local i = 0; i < objectManager.getCollisionObjectNumber(); i += 1) 
			{
				local object = objectManager.getCollisionObject(i);
				if (object && obj.isEnemy(object) && object.isInDamagableState(obj) && object.isObjectType(OBJECTTYPE_ACTIVE) && object.getZPos() <= 500) 
				{
					local activeObj = sq_GetCNRDObjectToActiveObject(object);
					if (!activeObj.isDead()) 
					{
						local distance = 300 * size.tofloat() / 100;
						if (sq_GetDistanceObject(obj, object, false) < distance && getObjectAngle(obj, object) < 200) 
						{
							thundereffect(obj, object, sq_GetDistanceObject(obj, object, false));
						}
					}
				}
			}	
		}
		else if(passiveState == MAGEOBJ_SUB_STATE_2)
		{
			obj.stopSound(10500);
			obj.sq_PlaySound("FIRE_EXPLOSION_CREATE");
			local ani = sq_CreateAnimation("", "passiveobject/character/mage/animation/homonculous/fluorecollider/exp.ani");
			obj.setCurrentAnimation(ani);
			local attackBonusRate = obj.getVar("attackrate").get_vector(1);
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 1);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackPower(attackInfo, attackBonusRate);
			fluorecolliderparticle(obj, sq_getRandom(-31, 31), sq_getRandom(-18, 18), sq_getRandom(80, 100));
			fluorecolliderparticle(obj, sq_getRandom(-31, 31), sq_getRandom(-18, 18), sq_getRandom(60, 80));
			fluorecolliderparticle(obj, sq_getRandom(-31, 31), sq_getRandom(-18, 18), sq_getRandom(40, 60));
			fluorecolliderparticle(obj, sq_getRandom(-31, 31), sq_getRandom(-18, 18), sq_getRandom(20, 40));
			fluorecolliderparticle(obj, sq_getRandom(-31, 31), sq_getRandom(-18, 18), sq_getRandom(0, 20));
			sq_SetMyShake(obj,6,300);
		}
	}
}

function onTimeEvent_po_Mage_Shared(obj, timeEventIndex, timeEventCount)
{
	local id = obj.getVar("id").get_vector(0);
	local passiveState = obj.getVar("state").get_vector(0);
	local pChr = obj.getTopCharacter();
	if(id == 0)
	{
		if (passiveState == MAGEOBJ_SUB_STATE_1)
		{
			if (timeEventIndex == 0)
			{
				SetValidpassiveobject(obj);
				FindAllEnemy(obj, (300 * (sq_GetIntData(pChr, 105, 20).tofloat())).tointeger() / 100, 200, 500);
				obj.resetHitObjectList();
			}
		}
	}	
}

function onAttack_po_Mage_Shared(obj, damager, boundingBox, isStuck)
{
	local id = obj.getVar("id").get_vector(0);
	local passiveState = obj.getVar("state").get_vector(0);
	local pChr = obj.getTopCharacter();
	if(id == 0 && passiveState == MAGEOBJ_SUB_STATE_1)
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(damager, "character/mage/fluorecollider/ap_fluorecollider.nut")) 
			CNSquirrelAppendage.sq_RemoveAppendage(damager, "character/mage/fluorecollider/ap_fluorecollider.nut");
		local masterAppendage = CNSquirrelAppendage.sq_AppendAppendage(damager, obj, 105, false, "character/mage/fluorecollider/ap_fluorecollider.nut", true);
		if (masterAppendage)
		{
			sq_HoldAndDelayDie(damager, obj, true, false, false, 0, 0, ENUM_DIRECTION_NEUTRAL, masterAppendage);
			masterAppendage.sq_SetValidTime(sq_GetIntData(pChr, 105, 6));
		}
		if(!obj.getVar("enemy").is_obj_vector(damager))
			obj.getVar("enemy").push_obj_vector(damager);
	}
}

function procAppend_po_Mage_Shared(obj)
{
	local id = obj.getVar("id").get_vector(0);
	local passiveState = obj.getVar("state").get_vector(0);
	local pChr = obj.getTopCharacter();
	local pAni = obj.getCurrentAnimation();
	local frmIndex = sq_GetAnimationFrameIndex(pAni);
	local currentT = sq_GetCurrentTime(pAni);
	if(id == 0)
	{
		local Skilllevel = sq_GetSkillLevel(pChr, 105);
		local AttackTime = sq_GetLevelData(pChr, 105, 0, Skilllevel);
		if (passiveState == MAGEOBJ_SUB_STATE_1)
		{
			if(currentT >= AttackTime)
			{
				SetValidpassiveobject(obj);
				local pIntVec = sq_GetGlobalIntVector();
				sq_IntVectorClear(pIntVec);
				sq_IntVectorPush(pIntVec, 0);
				obj.addSetStatePacket(MAGEOBJ_SUB_STATE_2, pIntVec, STATE_PRIORITY_AUTO, false, "");
			}
		}			
	}
}

function onEndCurrentAni_po_Mage_Shared(obj)
{
	local id = obj.getVar("id").get_vector(0);
	local passiveState = obj.getVar("state").get_vector(0);
	local pChr = obj.getTopCharacter();
	if(id == 0)
	{
		if (passiveState == MAGEOBJ_SUB_STATE_0)
		{
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			sq_IntVectorPush(pIntVec, 0);
			obj.addSetStatePacket(MAGEOBJ_SUB_STATE_1, pIntVec, STATE_PRIORITY_AUTO, false, "");
		}
		else if (passiveState == MAGEOBJ_SUB_STATE_2)
		{
			sq_SendDestroyPacketPassiveObject(obj);
		}
	}
}

function thundereffect(obj, object, DistanceObject)
{
	if (obj.isMyControlObject()) 
	{
		local num = "passiveobject/character/mage/animation/homonculous/fluorecollider/thunder6.ani";
		if(DistanceObject >= 30 && DistanceObject < 60)
			num = "passiveobject/character/mage/animation/homonculous/fluorecollider/thunder2.ani";
		if(DistanceObject >= 60 && DistanceObject < 90)
			num = "passiveobject/character/mage/animation/homonculous/fluorecollider/thunder3.ani";
		if(DistanceObject >= 90 && DistanceObject < 12)
			num = "passiveobject/character/mage/animation/homonculous/fluorecollider/thunder4.ani";
		if(DistanceObject >= 12 && DistanceObject < 150)
			num = "passiveobject/character/mage/animation/homonculous/fluorecollider/thunder5.ani";
		local ani = sq_CreateAnimation("", num);
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = 200;
		local Direction = 0;
		if(object.getXPos() > obj.getXPos()) 
			Direction = 1;
		else
			Direction = 0;
		local lastX  = sq_GetDistancePos(object.getXPos(), Direction, 0);
		local lastY = object.getYPos();
		local lastZ = object.getZPos() + object.getObjectHeight();
		local rotateAngle = GetRorateAngleByCurrentPos(obj,startX,startY,startZ,lastX,lastY,lastZ);
		local pooledObj = sq_CreatePooledObject(ani,true);
		local posX = sq_GetDistancePos(obj.getXPos(), Direction, 10);
		pooledObj.setCurrentPos(posX,obj.getYPos(),startZ);
		pooledObj.setCurrentDirection(Direction);
		sq_AddObject(obj,pooledObj,2,false);
		obj.getVar("hitEffectObj").push_obj_vector(pooledObj);
		local distance = sq_GetDistance(startX, startY - startZ, lastX,lastY - lastZ, true);
		local lenX = 300;
		local lenY = 150;
		local pAni = sq_GetCurrentAnimation(pooledObj);
		sq_SetfRotateAngle(pAni, rotateAngle);
		pAni.setImageRate(distance.tofloat() / lenX.tofloat(), lenY.tofloat() / 100.0 );
		local ani = sq_CreateAnimation("", "passiveobject/character/mage/animation/homonculous/fluorecollider/thunder_spark.ani");
		local pooledObj = sq_CreatePooledObject(ani, true);
		pooledObj = sq_SetEnumDrawLayer(pooledObj, 1);
		pooledObj.setCurrentPos(obj.getXPos() , obj.getYPos() + 1, obj.getZPos() + 200);
		pooledObj.setCurrentDirection(Direction);
		sq_AddObject(obj, pooledObj, 2, false);
		obj.getVar("hitEffectObj").push_obj_vector(pooledObj);
		local ani = sq_CreateAnimation("",  "passiveobject/character/mage/animation/homonculous/fluorecollider/thunder1.ani");
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = 200;
		local Direction = 0;
		if(object.getXPos() > obj.getXPos()) 
			Direction = 0;
		else
			Direction = 1;
		local lastX  = sq_GetDistancePos(object.getXPos(), Direction, 0);
		local lastY = object.getYPos();
		local lastZ = object.getZPos() + object.getObjectHeight();
		local rotateAngle = GetRorateAngleByCurrentPos(obj,lastX,lastY,lastZ,startX,startY,startZ);
		local pooledObj = sq_CreatePooledObject(ani,true);
		local posX = sq_GetDistancePos(object.getXPos(), Direction, 10);
		pooledObj.setCurrentPos(posX,object.getYPos(),lastZ);
		pooledObj.setCurrentDirection(Direction);
		sq_AddObject(obj,pooledObj,2,false);
		obj.getVar("hitEffectObj").push_obj_vector(pooledObj);
		local distance = sq_GetDistance(lastX,lastY - lastZ, startX, startY - startZ,true);
		local lenX = 300;
		local lenY = 150;
		local pAni = sq_GetCurrentAnimation(pooledObj);
		sq_SetfRotateAngle(pAni, rotateAngle);
		local ani = sq_CreateAnimation("", "passiveobject/character/mage/animation/homonculous/fluorecollider/thunder_spark.ani");
		local pooledObj = sq_CreatePooledObject(ani, true);
		pooledObj = sq_SetEnumDrawLayer(pooledObj, 1);
		pooledObj.setCurrentPos(object.getXPos(), object.getYPos() + 1, object.getZPos() + object.getObjectHeight());
		pooledObj.setCurrentDirection(Direction);
		sq_AddObject(obj, pooledObj, 2, false);
		obj.getVar("hitEffectObj").push_obj_vector(pooledObj);
	}
}

function FindAllEnemy(obj, distance, angle, targetMaxHeight) 
{
	local pChr = obj.getTopCharacter();
	for(local i = 0; i < obj.getVar("enemy").get_obj_vector_size(); i++)
	{
		local object = obj.getVar("enemy").get_obj_vector(i);
		local size = sq_GetIntData(pChr, 105, 20);
		local distance = 300 * size.tofloat() / 100;
		if (sq_GetDistanceObject(obj, object, false) < distance && getObjectAngle(obj, object) < 200) 
		{
			thundereffect(obj, object, sq_GetDistanceObject(obj, object, false));
		}
	}
}

function FindAngleTarget(obj, distance, angle, targetMaxHeight) 
{
	if (!obj) return null;
	local objectManager = obj.getObjectManager();
	if (objectManager == null) return null;
	local minDistance = 0;
	local target = null;
	for (local i = 0; i < objectManager.getCollisionObjectNumber(); i += 1) 
	{
		local object = objectManager.getCollisionObject(i);
		if (object && obj.isEnemy(object) && object.isInDamagableState(obj) && object.isObjectType(OBJECTTYPE_ACTIVE) && isInFrontObject(obj, object) && object.getZPos() <= targetMaxHeight) 
		{
			local activeObj = sq_GetCNRDObjectToActiveObject(object);

			if (!activeObj.isDead()) 
			{
				if (sq_GetDistanceObject(obj, object, false) < distance && getObjectAngle(obj, object) < angle) 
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
	return target;
}

function fluorecolliderparticle(obj, x, y, z)
{
	local particleCreater = obj.sq_var.GetparticleCreaterMap("fluorecollider1","passiveobject/common/particle/noneexplosionparticle1.ptl", obj);
	particleCreater.Restart(0);
	particleCreater.SetPos(obj.getXPos() + x, obj.getYPos() + y, obj.getZPos() + z);
	sq_AddParticleObject(obj, particleCreater);
	local particleCreater = obj.sq_var.GetparticleCreaterMap("fluorecollider2","passiveobject/common/particle/noneexplosionparticle2.ptl", obj);
	particleCreater.Restart(0);
	particleCreater.SetPos(obj.getXPos() + x, obj.getYPos() + y, obj.getZPos() + z);
	sq_AddParticleObject(obj, particleCreater);
	local particleCreater = obj.sq_var.GetparticleCreaterMap("fluorecollider3","passiveobject/common/particle/noneexplosionparticle3.ptl", obj);
	particleCreater.Restart(0);
	particleCreater.SetPos(obj.getXPos() + x, obj.getYPos() + y, obj.getZPos() + z);
	sq_AddParticleObject(obj, particleCreater);
	local particleCreater = obj.sq_var.GetparticleCreaterMap("fluorecollider4","passiveobject/common/particle/noneexplosionparticle4.ptl", obj);
	particleCreater.Restart(0);
	particleCreater.SetPos(obj.getXPos() + x, obj.getYPos() + y, obj.getZPos() + z);
	sq_AddParticleObject(obj, particleCreater);	
}

function SetValidpassiveobject(obj) 
{
	local var = obj.getVar("hitEffectObj");
	local objectsSize = var.get_obj_vector_size();
	for (local i = 0; i < objectsSize; ++i) 
	{
		local effectObj = var.get_obj_vector(i);
		if (effectObj) 
		{
			effectObj.setValid(false);
		}
	}
}

function GetRorateAngleByCurrentPos(obj,x1,y1,z1,x2,y2,z2)
{
	if(!obj) return;
	local X = x1;
	local Y = y1;
	local Z = z1;
	local posX = x2;
	local posY = y2;
	local posZ = z2;
	local offset = posX - X;
	local distance = sq_GetDistance( X, Y - Z, posX, posY - posZ, true);
	local w = posX - X;
	if(w < 0) w = -w;
	local h = (posY - posZ) - (Y - Z);
	local width = sq_Abs(posX - X);
	local angle = sq_Atan2( h.tofloat(), width.tofloat());
	{
		angle = -angle;
	}
	local nRevision = distance;
	local cos = nRevision.tofloat() * sq_Cos(angle);
	local sin = nRevision.tofloat() * sq_Sin(angle);
	local nX = sq_Abs( cos.tointeger() );
	local nY = sq_Abs( sin.tointeger() );
	return angle;
}

function mage_als(obj, aniFilename, disX, disY, disZ, imgangle, imgRate, Parent, layer, SpeedRate, Direction)
{
	local angle = imgangle;
	local ani = sq_CreateAnimation("", aniFilename);
	sq_SetfRotateAngle(ani, sq_ToRadian(-angle.tofloat() / 100));
	local sizeRate = imgRate;
	local size = sizeRate.tofloat() / 100.0;
	ani.setImageRateFromOriginal(size, size);
	ani.setAutoLayerWorkAnimationAddSizeRate(size);
	ani.setSpeedRate(100.0 * SpeedRate);
	local pooledObj = sq_CreatePooledObject(ani, true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX, obj.getYPos() + disY, obj.getZPos() + disZ);
	if(Direction == 0)
		pooledObj.setCurrentDirection(obj.getDirection());
	if(Direction == 1)
		pooledObj.setCurrentDirection(sq_GetOppositeDirection(sq_GetDirection(obj)));
	if(Parent == 1)
	{
		sq_moveWithParent(obj, pooledObj);
	}
	sq_SetEnumDrawLayer(pooledObj, layer);
	sq_AddObject(obj, pooledObj, 2, false);
}