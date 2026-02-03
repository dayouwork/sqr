
APPEND_FILE_JACKET_100090755 <- "custom/equipment/appendage/jacket/ap_jacket_100090755.nut"
APPEND_FILE_BELT_100240654 <- "custom/equipment/appendage/belt/ap_belt_100240654.nut" 
APPEND_FILE_WRIST_100313202 <- "custom/equipment/appendage/wrist/ap_wrist_100313202.nut" 
APPEND_FILE_JACKET_100060982 <- "custom/equipment/appendage/jacket/ap_jacket_100060982.nut" 


APPEND_FILE_SHOULDER_100170866 <- "custom/equipment/appendage/shoulder/ap_shoulder_100170866.nut"
APPEND_FILE_SHOES_100270879 <- "custom/equipment/appendage/shoes/ap_shoes_100270879.nut"
APPEND_FILE_JACKET_100070920 <- "custom/equipment/appendage/jacket/ap_jacket_100070920.nut" 
APPEND_FILE_BELT_100220841 <- "custom/equipment/appendage/belt/ap_belt_100220841.nut" 


GiantStartBottom_04 <- "PassiveObject/EquipmentPassiveObject/105Lv_Equipment/Giant/GiantStartBottom_04.ani" 
GiantStartFront_00 <- "PassiveObject/EquipmentPassiveObject/105Lv_Equipment/Giant/GiantStartFront_00.ani" 
GiantDashBottom01_00 <- "PassiveObject/EquipmentPassiveObject/105Lv_Equipment/Giant/GiantDashBottom01_00.ani" 
GiantDashBottom02_00 <- "PassiveObject/EquipmentPassiveObject/105Lv_Equipment/Giant/GiantDashBottom02_00.ani" 
GiantDashDust01_00 <- "PassiveObject/EquipmentPassiveObject/105Lv_Equipment/Giant/GiantDashDust01_00.ani" 
GiantDashDust02_00 <- "PassiveObject/EquipmentPassiveObject/105Lv_Equipment/Giant/GiantDashDust02_00.ani" 
GiantJumpBottom_00 <- "PassiveObject/EquipmentPassiveObject/105Lv_Equipment/Giant/GiantJumpBottom_00.ani" 
GiantJumpFront_00 <- "PassiveObject/EquipmentPassiveObject/105Lv_Equipment/Giant/GiantJumpFront_00.ani" 
GiantBodyRoofBack_00 <- "PassiveObject/EquipmentPassiveObject/105Lv_Equipment/Giant/GiantBodyRoofBack_00.ani" 
GiantBodyRoofFront_00 <- "PassiveObject/EquipmentPassiveObject/105Lv_Equipment/Giant/GiantBodyRoofFront_00.ani" 
GiantEnd_00 <- "PassiveObject/EquipmentPassiveObject/105Lv_Equipment/Giant/GiantEnd_00.ani"

function procAppend_SetEquipmentEfficeMain(obj)
{
	if(!obj) return;
	switch(sq_GetIntData(obj, 174, 25))
	{
		case 4 : SetEquipmentAppendageEfffice(obj, 174, 25, 4, APPEND_FILE_WRIST_100313202, 0); break;
	}
	switch(sq_GetIntData(obj, 174, 27))
	{
		case 17 : SetEquipmentAppendageEfffice(obj, 174, 27, 17, APPEND_FILE_JACKET_100090755, 0); break;
	}
	switch(sq_GetIntData(obj, 174, 33))
	{
		case 6 : SetEquipmentAppendageEfffice(obj, 174, 33, 6, APPEND_FILE_BELT_100220841, 0); break;
		case 14 : SetEquipmentAppendageEfffice(obj, 174, 33, 14, APPEND_FILE_BELT_100240654, 0); break;
	}
	switch(sq_GetIntData(obj, 174, 35))
	{
		case 7 : SetEquipmentAppendageEfffice(obj, 174, 35, 7, APPEND_FILE_JACKET_100070920, 0); break;
		case 11 : SetEquipmentAppendageEfffice(obj, 174, 35, 11, APPEND_FILE_JACKET_100060982, 0); break;
	}
	switch(sq_GetIntData(obj, 174, 39))
	{
		case 8 : SetEquipmentAppendageEfffice(obj, 174, 39, 8, APPEND_FILE_SHOES_100270879, 0); break;
		case 13 : SetEquipmentAppendageEfffice(obj, 174, 39, 13, APPEND_FILE_SHOES_100260967, 0); break;
	}
	switch(sq_GetIntData(obj, 174, 41))
	{
		case 9 : SetEquipmentAppendageEfffice(obj, 174, 41, 9, APPEND_FILE_SHOULDER_100170866, 0); break;
	}
}

function onStartAppend_jacket_100090755(appendage)
{
	if(!appendage) return;
}

function getImmuneTypeDamageRateAppend_jacket_100090755(appendage, damageRate, attacker)
{
	if (!appendage) return damageRate;
	local parentObj = appendage.getParent();
	local Number = 0;
	if(appendage.getVar("giant").getBool(0))
		Number = - 20;
	damageRate = damageRate + Number;
	
	return damageRate;
}

function procAppend_jacket_100090755(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	if(!parentObj || sq_GetIntData(obj, 174, 27) != 17) {
		appendage.setValid(false);
		return;
	}
	local timer = appendage.getVar("jacket_100090755").get_ct_vector(0);
	if(!timer)
	{
		appendage.getVar("jacket_100090755").clear_ct_vector();
		appendage.getVar("jacket_100090755").push_ct_vector();
		timer = appendage.getVar("jacket_100090755").get_ct_vector(0);
		timer.Reset();
	}
	if(obj.getState() == 0 || obj.getState() == 14)
	{
		if(sq_IsKeyDown(OPTION_HOTKEY_QUICK_CHAT_9, ENUM_SUBKEY_TYPE_ALL) && setEquipmentCoolTime(appendage, 35000, "subspace"))
		{
			timer.Start(10000, 0);
			obj.setObjectHeight(220);
			setEquipmentEfficeAnimation(obj, GiantStartBottom_04, ENUM_DRAWLAYER_BOTTOM, 0, 0, 0);
			setEquipmentEfficeAnimation(obj, GiantStartFront_00, ENUM_DRAWLAYER_NORMAL, 0, 0, 0);
			sq_SendCreatePassiveObjectPacketPos(obj, 109082977, 0, sq_GetXPos(obj), sq_GetYPos(obj), 0);
			appendage.getVar("giant").setBool(0, true);
		}
	}
	local MoveSpeed = 0;
	local currentT = timer.Get();
	if(currentT >= 25000)
	{
		obj.setObjectHeight(110);
		sq_SetAllCommandEnable(obj, true);
		sq_SetKeyxEnable(obj, E_ATTACK_COMMAND, true);
		appendage.getVar("giant").setBool(0, false);
		DestroyEquipmentEfficeAnimation(obj, "GiantBody");
		setEquipmentEfficeAnimation(obj, GiantEnd_00, ENUM_DRAWLAYER_NORMAL, 0, 0, 0);
		sq_SendCreatePassiveObjectPacketPos(obj, 109082977, 0, sq_GetXPos(obj), sq_GetYPos(obj), 0);
		timer.Reset();
	}
	if(appendage.getVar("giant").getBool(0))
	{
		MoveSpeed = 200;
		if(setEquipmentCoolTime(appendage, 10, "Refresh"))
		{
			sq_SetCustomDamageType(obj, true, 1);
			sq_SetKeyxEnable(obj, E_ATTACK_COMMAND, true);
			sq_SetAllCommandEnable(obj, true);
			local size = 200;
			local sizeRate = size.tofloat() / 100.0;
			sq_GetCurrentAnimation(obj).setImageRateFromOriginal(sizeRate, sizeRate);
			sq_GetCurrentAnimation(obj).setAutoLayerWorkAnimationAddSizeRate(sizeRate);
		}
		if(currentT >= 3000 && sq_IsKeyDown(OPTION_HOTKEY_QUICK_CHAT_9, ENUM_SUBKEY_TYPE_ALL) && (obj.getState() == 0 || obj.getState() == 14))
		{
			obj.setObjectHeight(110);
			sq_SetAllCommandEnable(obj, true);
			sq_SetKeyxEnable(obj, E_ATTACK_COMMAND, true);
			appendage.getVar("giant").setBool(0, false);
			DestroyEquipmentEfficeAnimation(obj, "GiantBody");
			setEquipmentEfficeAnimation(obj, GiantEnd_00, ENUM_DRAWLAYER_NORMAL, 0, 0, 0);
			sq_SendCreatePassiveObjectPacketPos(obj, 109082977, 0, sq_GetXPos(obj), sq_GetYPos(obj), 0);
			timer.Reset();
		}
		else if(obj.getState() == STATE_DASH && setEquipmentCoolTime(appendage, 300, "GiantDash"))
		{
			setEquipmentEfficeAnimation(obj, GiantDashBottom01_00, ENUM_DRAWLAYER_BOTTOM, 0, 0, 0);
			setEquipmentEfficeAnimation(obj, GiantDashBottom02_00, ENUM_DRAWLAYER_BOTTOM, 0, 0, 0);
			setEquipmentEfficeAnimation(obj, GiantDashDust01_00, ENUM_DRAWLAYER_NORMAL, 0, 0, 0);
			setEquipmentEfficeAnimation(obj, GiantDashDust02_00, ENUM_DRAWLAYER_NORMAL, 0, 0, 0);
			sq_SendCreatePassiveObjectPacketPos(obj, 109082977, 0, sq_GetXPos(obj), sq_GetYPos(obj), 0);
		}
		else if(obj.getState() == STATE_JUMP)
		{
			local Ani = sq_GetCurrentAnimation(obj);
			local AniT = sq_GetCurrentTime(Ani);
			if(sq_GetZPos(obj) <= 1 && AniT >= 500 && setEquipmentCoolTime(appendage, 900, "GiantJump"))
			{
				sq_SendCreatePassiveObjectPacketPos(obj, 109082978, 0, sq_GetXPos(obj), sq_GetYPos(obj), 0);
				setEquipmentEfficeAnimation(obj, GiantJumpBottom_00, ENUM_DRAWLAYER_BOTTOM, 0, 0, 0);
				setEquipmentEfficeAnimation(obj, GiantJumpFront_00, ENUM_DRAWLAYER_NORMAL, 0, 0, 0);
			}
		}
		if(setEquipmentCoolTime(appendage, 1500, "GiantBodyRoof"))
		{
			setEquipmentEfficeAnimationEx(obj, GiantBodyRoofBack_00, ENUM_DRAWLAYER_NORMAL, 0, 20, 0, "GiantBody")
			setEquipmentEfficeAnimationEx(obj, GiantBodyRoofFront_00, ENUM_DRAWLAYER_NORMAL, 0, 20, 0, "GiantBody")
		}
		for(local i = 0; i < obj.getVar("GiantBody").get_obj_vector_size(); ++i)
		{
			local effect = obj.getVar("GiantBody").get_obj_vector(i);
			if(effect)
			{
				effect.setCurrentPos(obj.getXPos(),obj.getYPos()+20, obj.getZPos());
				effect.setCurrentDirection(obj.getDirection());
			}
		}
	} else {
		if(setEquipmentCoolTime(appendage, 10, "Refresh"))
		{
			sq_SetCustomDamageType(obj, false, 0);
			local size = 100;
			local sizeRate = size.tofloat() / 100.0;
			sq_GetCurrentAnimation(obj).setImageRateFromOriginal(sizeRate, sizeRate);
			sq_GetCurrentAnimation(obj).setAutoLayerWorkAnimationAddSizeRate(sizeRate);
		}
	}
	if(setEquipmentCoolTime(appendage, 200, "RefreshInterval"))
	{
		
		local change_appendage = appendage.sq_getChangeStatus("100090736");
		if (!change_appendage) {
			change_appendage = appendage.sq_AddChangeStatus("100090736", obj, obj, 0, CHANGE_STATUS_TYPE_MP_MAX, false, 0);
		}
		if (change_appendage) {
			change_appendage.clearParameter();
			change_appendage.addParameter(CHANGE_STATUS_TYPE_MOVE_SPEED, false, MoveSpeed.tofloat());
		}
	}
}

function onEndAppend_jacket_100090755(appendage)
{
	if(!appendage) return;
	appendage.getVar("giant").setBool(0, false);
	appendage.getVar("jacket_100090755").clear_ct_vector();
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	DestroyEquipmentEfficeAnimation(obj, "GiantBody");
	obj.setObjectHeight(110);
	sq_SetAllCommandEnable(obj, true);
	sq_SetKeyxEnable(obj, E_ATTACK_COMMAND, true);
	sq_SetCustomDamageType(obj, false, 0);
	local size = 100;
	local sizeRate = size.tofloat() / 100.0;
	sq_GetCurrentAnimation(obj).setImageRateFromOriginal(sizeRate, sizeRate);
	sq_GetCurrentAnimation(obj).setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetRestAni().setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetRestAni().setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetMoveAni().setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetMoveAni().setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetStayAni().setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetStayAni().setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetDashAni().setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetDashAni().setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetAttackAni(0).setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetAttackAni(0).setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetAttackAni(1).setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetAttackAni(1).setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetAttackAni(2).setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetAttackAni(2).setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetOverturnAni().setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetOverturnAni().setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetSitAni().setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetSitAni().setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetDownAni().setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetDownAni().setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetDamageAni(0).setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetDamageAni(0).setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetDamageAni(1).setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetDamageAni(1).setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetGetItemAni().setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetGetItemAni().setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetJumpAni().setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetJumpAni().setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetDashAttackAni().setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetDashAttackAni().setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	obj.sq_GetJumpAttackAni().setImageRateFromOriginal(sizeRate, sizeRate);
	obj.sq_GetJumpAttackAni().setAutoLayerWorkAnimationAddSizeRate(sizeRate);
}

function setEquipmentEfficeAnimation(obj, aniFile, Layer, x, y, z)
{
	local ani = sq_CreateAnimation("",aniFile);
	local pooledObj = sq_CreatePooledObject(ani,true);
	local xPos = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), x);
	pooledObj.setCurrentPos(xPos, obj.getYPos() + y, z);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, Layer);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}


function DestroyEquipmentEfficeAnimation(obj, name)
{
	local size = obj.getVar(name).get_obj_vector_size();
	for(local i = 0; i < size; ++i) {
		local Animation = obj.getVar(name).get_obj_vector(i);
		if(Animation) {
			Animation.setValid(false);
		}
	}
}

function setEquipmentCoolTime(obj, CoolTime, name)
{
	if (!obj) return false;
	local timer = obj.getVar(name).get_ct_vector(0);
	if (!timer)
	{
		obj.getVar(name).clear_ct_vector();
		obj.getVar(name).push_ct_vector();
		timer = obj.getVar(name).get_ct_vector(0);
		timer.Reset();
		timer.Start(10000,0);
		return true;
	}
	local currentT = timer.Get();
	if(currentT > CoolTime)
	{
		timer.Reset();
		timer.Start(10000,0);
		return true;
	}
	return false;
}

function setEquipmentEfficeAnimationEx(obj, aniFile, Layer, x, y, z, name)
{
	local ani = sq_CreateAnimation("",aniFile);
	local pooledObj = sq_CreatePooledObject(ani,true);
	local xPos = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), x);
	pooledObj.setCurrentPos(xPos, obj.getYPos() + y, z);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, Layer);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
	obj.getVar(name).push_obj_vector(pooledObj);
}



function SetEquipmentAppendageEfffice(obj, index, data, Value, AppendFile, Time)
{
	local IsAppend = CNSquirrelAppendage.sq_IsAppendAppendage(obj, AppendFile);
	if(!IsAppend && sq_GetIntData(obj, index, data) == Value)
	{
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, -1, false, AppendFile, true);
		appendage.sq_SetValidTime(Time);
		
	}
	else if(IsAppend && sq_GetIntData(obj, index, data) != Value)
	{
		CNSquirrelAppendage.sq_RemoveAppendage(obj, AppendFile);
		
	}
}

function procAppend_Common(obj)
{
	procAppend_SetEquipmentEfficeMain(obj);
}


//--------------------------------------------------------------------------------------------


function onStartAppend_belt_100240654(appendage)
{
	if(!appendage) return;
}

function procAppend_belt_100240654(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	if(!parentObj || sq_GetIntData(obj, 174, 33) != 14) {
		appendage.setValid(false);
		return;
	}
	local timer = appendage.getVar("belt_100240654").get_ct_vector(0);
	if(!timer)
	{
		appendage.getVar("belt_100240654").clear_ct_vector();
		appendage.getVar("belt_100240654").push_ct_vector();
		timer = appendage.getVar("belt_100240654").get_ct_vector(0);
		timer.Reset();
	}
	if(sq_IsKeyDown(OPTION_HOTKEY_QUICK_CHAT_9, ENUM_SUBKEY_TYPE_ALL)
	&& setEquipmentCoolTime(appendage, 60000, "SummonsCoolTime") && !isInMapPresenceSummons(obj, 61249))
	{
		timer.Reset();
		timer.Start(10000, 0);
		sq_SetMonstersSummons(obj, 61249, 110, 30000, 150, 0, 0);
	}
	if(setEquipmentCoolTime(appendage, 1000, "RefreshInterval"))
	{
		if(isTargetStayDistanceWithin(obj, 250))
		{
			
			appendage.sq_AddCNChangeHp("100240654", obj, obj, 0, (100).tofloat(), 100);
		}
		local currentT = timer.Get();
		if(isInMapPresenceSummons(obj, 61249) && currentT >= 40000)
		{
			timer.Reset();
			sq_SetMonstersKill(obj, 61249);
		}
		
	}
}

function onEndAppend_belt_100240654(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	sq_SetMonstersKill(obj, 61249);
	appendage.getVar("belt_100240654").clear_ct_vector();
}


function sq_SetMonstersKill(obj, Index)
{
	local objectManager = obj.getObjectManager();
	for (local i = 0; i < objectManager.getCollisionObjectNumber(); ++i)
	{
		local object = objectManager.getCollisionObject(i);
		if (object && object.isObjectType(OBJECTTYPE_ACTIVE) && object.getCollisionObjectIndex() == Index)
		{
			local activeObj = sq_GetCNRDObjectToActiveObject(object);
			sq_IntVectorClear(sq_GetGlobalIntVector());
			sq_IntVectorPush(sq_GetGlobalIntVector(),0);
			sq_AddSetStatePacketActiveObject(activeObj, STATE_DIE, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
		}
	}
}
function isMeOfTargetDistance(obj, target, distance)
{
	local objX = obj.getXPos();
	local objY = obj.getYPos();
	local tarX = target.getXPos();
	local tarY = target.getYPos();

	local lenX = objX - tarX;
	local lenY = objY - tarY;

	if (lenX * lenX + lenY * lenY <= distance * distance)
		return true;
	return false;
}

function isInMapPresenceSummons(obj, Index)
{
	local objectManager = obj.getObjectManager();
	for (local i = 0; i < objectManager.getCollisionObjectNumber(); ++i)
	{
		local object = objectManager.getCollisionObject(i);
		if (object && object.isObjectType(OBJECTTYPE_ACTIVE) && object.getCollisionObjectIndex() == Index)
			return true;
	}
	return false;
}

function isTargetStayDistanceWithin(obj, distance)
{
	local objectManager = obj.getObjectManager();
	for (local i = 0; i < objectManager.getCollisionObjectNumber(); i++)
	{
		local object = objectManager.getCollisionObject(i);
		if (object && object.isObjectType(OBJECTTYPE_MONSTER) && 
		obj.isEnemy(object) && isMeOfTargetDistance(obj, object, distance))
		{
			return true;
		}
	}
	return false;
}


function sq_SetMonstersSummons(obj, Index, level, Time, posx, posy, posz)
{
	this.sq_BinaryStartWrite();
	this.sq_BinaryWriteByte(0);
	this.sq_BinaryWriteDword(Index);
	this.sq_BinaryWriteWord(1);
	this.sq_BinaryWriteByte(level);
	this.sq_BinaryWriteWord(-1);
	this.sq_BinaryWriteWord(0);
	this.sq_BinaryWriteByte(1);
	this.sq_BinaryWriteByte(2);
	this.sq_BinaryWriteByte(0);
	this.sq_BinaryWriteDword(Time);
	this.sq_BinaryWriteDword(-1);
	this.sq_BinaryWriteByte(1);
	obj.sq_SendCreatePassiveObjectPacket(48024, 0, posx, posy, posz);
}


//--------------------------------------------------------------------------------------------


function onStartAppend_wrist_100313202(appendage)
{
	if(!appendage) return;
}

function onSetHpAppend_wrist_100313202(appendage, hp, attacker)
{
	if(!appendage) return hp;
	local parentObj = appendage.getParent();
	local newHp = parentObj.getHp() - hp;
	if(parentObj.getMp() >= newHp)
	{
		local Mp = parentObj.getMp() - newHp.tofloat();
		parentObj.sendSetMpPacket(Mp.tointeger())
		local GetValue = 10 + parentObj.getHpMax().tointeger() * (1).tofloat() / 100.0;
		return GetValue.tointeger();
	}
	return hp;
}

function procAppend_wrist_100313202(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	if(!parentObj || sq_GetIntData(obj, 174, 25) != 4) {
		appendage.setValid(false);
		return;
	}
}

function onEndAppend_wrist_100313202(appendage)
{
	if(!appendage) return;
}


//--------------------------------------------------------------------------------------------


function onStartAppend_jacket_100060982(appendage)
{
	if(!appendage) return;
}



function procAppend_jacket_100060982(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	if(!parentObj || sq_GetIntData(obj, 174, 35) != 11) {
		appendage.setValid(false);
		return;
	}

		local x1 = obj.getXPos();
		local y1 = obj.getYPos();
		local num1 = obj.getMyPassiveObjectCount(444451);
		for(local i=0;i<num1;++i)
		{
			local object1 = obj.getMyPassiveObject(444451, i);
			if(!object1) continue;
				local z1 = object1.getZPos();
				object1.setCurrentPos(x1, y1, z1);
				object1.setMapFollowType(1);
				object1.setMapFollowParent(obj);
		}
		local x2 = obj.getXPos();
		local y2 = obj.getYPos();
		local num2 = obj.getMyPassiveObjectCount(444450);
		for(local i=0;i<num2;++i)
		{
			local object2 = obj.getMyPassiveObject(444450, i);
			if(!object2) continue;
				local z2 = object2.getZPos();
				object2.setCurrentPos(x2, y2, z2);
				object2.setMapFollowType(1);
				object2.setMapFollowParent(obj);
		}
	local CoolTime = 0;
	if(obj.getMyPassiveObjectCount(444451) > 0)
	{
		local Scarecrow = obj.getMyPassiveObject(444451, 0);
		if(obj.getXDistance(Scarecrow) <= 500 && obj.getYDistance(Scarecrow) <= 500 / (40 / 10))
			CoolTime = 20;
		if(setEquipmentCoolTime(appendage, 10, "StatusInterval"))
		{
			local objectManager = obj.getObjectManager();
			for (local i = 0; i < objectManager.getCollisionObjectNumber(); i++)
			{
				local object = objectManager.getCollisionObject(i);
				if(object.getXDistance(Scarecrow) <= 500 && object.getYDistance(Scarecrow) <= 500 / (40 / 10))
				{
					if(object && object.isObjectType(OBJECTTYPE_MONSTER) && obj.isEnemy(object))
					{
						local actObj = sq_GetCNRDObjectToActiveObject(object);
						if(!sq_IsValidActiveStatus(actObj,ACTIVESTATUS_CURSE))
							sq_sendSetActiveStatusPacket(actObj, obj, ACTIVESTATUS_CURSE, (100).tofloat(), 111, false, 5000);
					}
				}
			}
		}
	}
	if(setEquipmentCoolTime(appendage, 200, "RefreshInterval"))
	{
		
		local change_appendage = appendage.sq_getChangeStatus("100060982");
		if (!change_appendage) {
			change_appendage = appendage.sq_AddChangeStatus("100060982", obj, obj, 0, CHANGE_STATUS_TYPE_MP_MAX, false, 0);
		}
		if (change_appendage) {
			change_appendage.clearParameter();
			change_appendage.addParameter(CHANGE_STATUS_TYPE_COOLTIME_DECLINE, true, - CoolTime.tofloat());
		}
		local ActiveStatusTargeCount = sq_GetActiveStatusTargeCountNet(obj, 500, ACTIVESTATUS_CURSE, 10);
		obj.getVar("Jacket_CurseTargeCount").setInt(0, ActiveStatusTargeCount);
		
	}
}

function onEndAppend_jacket_100060982(appendage)
{
	if(!appendage) return;
}


//--------------------------------------------------------------------------------------------


function onStartAppend_shoulder_100170866(appendage)
{
	if(!appendage) return;
}

function onAttackParentAppend_shoulder_100170866(appendage, realAttacker, damager, boundingBox, isStuck)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	local probability = sq_getRandom(1, 100);
	if(probability <= 50 && setEquipmentCoolTime(appendage, 5200, "AtkInterval"))
	{
		local actObj = sq_GetCNRDObjectToActiveObject(damager);
		if(setEquipmentCoolTime(appendage, 30000, "StatusInterval"))
		{
			shoulder100170866_ElementWater(appendage);
			sq_SendCreatePassiveObjectPacketPos(obj, 444452, 0, sq_GetXPos(actObj), sq_GetYPos(actObj), 0);
		} 
	}
}

function shoulder100170866_ElementWater(appendage)
{
	local obj = appendage.getParent();
	local change_appendage = appendage.sq_getChangeStatus("100170866");
	if(!change_appendage){
		change_appendage = appendage.sq_AddChangeStatus("100170866",obj, obj, 30000, CHANGE_STATUS_TYPE_ELEMENT_TOLERANCE_WATER, false, 20);
	}
}

function procAppend_shoulder_100170866(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	if(!parentObj || sq_GetIntData(obj, 174, 41) != 9) {
		appendage.setValid(false);
		return;
	}
	if(setEquipmentCoolTime(appendage, 200, "RefreshInterval"))
	{
		local ActiveStatusTargeCount = sq_GetActiveStatusTargeCountNet(obj, 500, ACTIVESTATUS_FREEZE, 10);
		obj.getVar("Shoulder_FpeezeTargeCount").setInt(0, ActiveStatusTargeCount);
		
	}
}

function onEndAppend_shoulder_100170866(appendage)
{
	if(!appendage) return;
}

//--------------------------------------------------------------------------------------------

function onStartAppend_shoes_100270879(appendage)
{
	if(!appendage) return;
}

function onAttackParentAppend_shoes_100270879(appendage, realAttacker, damager, boundingBox, isStuck)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	local probability = sq_getRandom(1, 100);
	if(probability <= 50 && setEquipmentCoolTime(appendage, 5400, "AtkInterval"))
	{
		local actObj = sq_GetCNRDObjectToActiveObject(damager);
		if(setEquipmentCoolTime(appendage, 30000, "StatusInterval"))
		{
			Shoes100270879_ElementDark(appendage);

			sq_SendCreatePassiveObjectPacketPos(obj, 444455, 0, sq_GetXPos(actObj), sq_GetYPos(actObj), 0);
		}
	}
}

function Shoes100270879_ElementDark(appendage)
{
	local obj = appendage.getParent();
	local change_appendage = appendage.sq_getChangeStatus("100270879");
	if(!change_appendage){
		change_appendage = appendage.sq_AddChangeStatus("100270879",obj, obj, 30000, CHANGE_STATUS_TYPE_ELEMENT_TOLERANCE_DARK, false, 20);
	}
}

function procAppend_shoes_100270879(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	if(!parentObj || sq_GetIntData(obj, 174, 39) != 8) {
		appendage.setValid(false);
		return;
	}
	if(setEquipmentCoolTime(appendage, 200, "RefreshInterval"))
	{
		local ActiveStatusTargeCount = sq_GetActiveStatusTargeCountNet(obj, 500, ACTIVESTATUS_BLIND, 10);
		obj.getVar("Shoes_BlindTargeCount").setInt(0, ActiveStatusTargeCount);
		
	}
}

function onEndAppend_shoes_100270879(appendage)
{
	if(!appendage) return;
}
//--------------------------------------------------------------------------------------------

function onStartAppend_jacket_100070920(appendage)
{
	if(!appendage) return;
}

function onAttackParentAppend_jacket_100070920(appendage, realAttacker, damager, boundingBox, isStuck)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	local probability = sq_getRandom(1, 100);
	if(probability <= 50 && setEquipmentCoolTime(appendage, 5600, "AtkInterval"))
	{
		local actObj = sq_GetCNRDObjectToActiveObject(damager);
		if(setEquipmentCoolTime(appendage, 15000, "StatusInterval"))
		{
			Jacket100070920_ElementFire(appendage);
			sq_SendCreatePassiveObjectPacketPos(obj, 444454, 0, sq_GetXPos(actObj), sq_GetYPos(actObj), 0);
		}
	}
}

function Jacket100070920_ElementFire(appendage)
{
	local obj = appendage.getParent();
	local change_appendage = appendage.sq_getChangeStatus("100070920");
	if(!change_appendage){
		change_appendage = appendage.sq_AddChangeStatus("100070920",obj, obj, 30000, CHANGE_STATUS_TYPE_ELEMENT_TOLERANCE_FIRE, false, 20);
	}
}

function procAppend_jacket_100070920(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	if(!parentObj || sq_GetIntData(obj, 174, 35) != 7) {
		appendage.setValid(false);
		return;
	}
	if(setEquipmentCoolTime(appendage, 200, "RefreshInterval"))
	{
		local ActiveStatusTargeCount = sq_GetActiveStatusTargeCountNet(obj, 500, ACTIVESTATUS_BURN, 10);
		obj.getVar("Jacket_BurnTargeCount").setInt(0, ActiveStatusTargeCount);
		
	}
}

function onEndAppend_jacket_100070920(appendage)
{
	if(!appendage) return;
}
//--------------------------------------------------------------------------------------------

function onStartAppend_belt_100220841(appendage)
{
	if(!appendage) return;
}

function onAttackParentAppend_belt_100220841(appendage, realAttacker, damager, boundingBox, isStuck)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	local probability = sq_getRandom(1, 100);
	if(probability <= 50 && setEquipmentCoolTime(appendage, 5800, "AtkInterval"))
	{
		local actObj = sq_GetCNRDObjectToActiveObject(damager);
		if(setEquipmentCoolTime(appendage, 15000, "Interval"))
		{
			Belt100220841_ElementLight(appendage);
			sq_SendCreatePassiveObjectPacketPos(obj, 444453, 0, sq_GetXPos(actObj), sq_GetYPos(actObj), sq_GetZPos(actObj));
		}
	}
}

function Belt100220841_ElementLight(appendage)
{
	local obj = appendage.getParent();
	local change_appendage = appendage.sq_getChangeStatus("100220841");
	if(!change_appendage){
		change_appendage = appendage.sq_AddChangeStatus("100220841",obj, obj, 30000, CHANGE_STATUS_TYPE_ELEMENT_TOLERANCE_LIGHT, false, 20);
	}
}

function procAppend_belt_100220841(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	if(!parentObj || sq_GetIntData(obj, 174, 33) != 6) {
		appendage.setValid(false);
		return;
	}
	if(setEquipmentCoolTime(appendage, 200, "RefreshInterval"))
	{
		local ActiveStatusTargeCount = sq_GetActiveStatusTargeCountNet(obj, 500, ACTIVESTATUS_LIGHTNING, 10);
		obj.getVar("Belt_LightningTargeCount").setInt(0, ActiveStatusTargeCount);
		
	}
}

function onEndAppend_belt_100220841(appendage)
{
	if(!appendage) return;
}
//--------------------------------------------------------------------------------------------

//--------------------------------------------------------------------------------------------

//--------------------------------------------------------------------------------------------

function sq_GetActiveStatusTargeCountNet(obj, range, status, number)
{
	local Count = 0;
	local objectManager = obj.getObjectManager();
	for (local i = 0; i < objectManager.getCollisionObjectNumber(); i++) {
		local object = objectManager.getCollisionObject(i);
		local actObj = sq_GetCNRDObjectToActiveObject(object);
		if (actObj && obj.isEnemy(actObj) && sq_IsValidActiveStatus(actObj, status) && isMeOfTargetDistance(obj, actObj, range)) {
			if(Count < number)
				Count = Count + 1;
		}
	}
	return Count;
}