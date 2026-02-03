
function setCustomData_po_thief_skill(obj, receiveData)
{
	if(!obj) return;
	local Id = receiveData.readDword();
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	obj.getVar("po_thief_skill_Id").clear_vector();
	obj.getVar("po_thief_skill_Id").push_vector(Id);
	switch (Id)
	{
		case 1:
			local Attackrate = receiveData.readDword();
			print(Attackrate)
			local attackInfo = sq_GetCustomAttackInfo(obj, 0);
			sq_SetCurrentAttackInfo(obj, attackInfo);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackBonusRate(attackInfo, Attackrate);
			local MyPassiveObject = parentChr.getMyPassiveObject(25012, 0);
			local ani = sq_GetCurrentAnimation(MyPassiveObject);
			sq_Rewind(ani);
			obj.getVar("len").clear_vector();
			obj.getVar("len").push_vector(obj.getXPos());
			obj.getVar("len").push_vector(receiveData.readDword());
			obj.getVar("len").push_vector(receiveData.readDword());
			obj.getVar("len").push_vector(receiveData.readDword());
			obj.getVar("len").push_vector(receiveData.readDword());
			obj.sendStateOnlyPacket(10);
			obj.flushSetStatePacket();
		break;
		case 2:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/thief/animation/blameofdeadex/talisman/blameofdeadex_talisman_torment_start_effc05.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 1);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 49);
			local attackBonusRate =  sq_GetLevelData(parentChr, 49, 0, level)*15;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(49, 0)+50;
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 5, 300);
			obj.setTimeEvent(1, 50, 9999, true);
		break;
		case 3:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/thief/animation/hatefulghost/hatefulbodysmallend_00.ani"));
			local level = sq_GetSkillLevel(parentChr, 13);
			local size = parentChr.sq_GetIntData(13, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 5, 300);
			obj.setTimeEvent(2, 200, 1, false);
			als_ani(obj, "passiveobject/skillre/thief/animation/hatefulghost/hatefulbodysmallendfront_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			local movesize = parentChr.sq_GetIntData(49, 0)-100;
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(200+movesize);
			obj.getVar("pos").push_vector(200);
		break;
		case 4:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/thief/animation/hatefulghost/dummyattackbox.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 2);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 39);
			local attackBonusRate =  sq_GetLevelData(parentChr, 39, 2, level)/2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(39, 2);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/thief/animation/hatefulghost/attack1/hatefulbodyattack1hand_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/thief/animation/hatefulghost/attack1/hatefulbodyattack1effect_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/thief/animation/hatefulghost/attack1/hatefulbodyattack1bottom_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			sq_SetMyShake(obj, 5, 300);
			obj.setTimeEvent(3, 660, 1, false)
		break;
		case 5:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/thief/animation/hatefulghost/attack1/hatefulbodyattack1handend_00.ani"));
			local level = sq_GetSkillLevel(parentChr, 13);
			local size = parentChr.sq_GetIntData(13, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/thief/animation/hatefulghost/attack1/hatefulbodyattack1bottomend_01.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
		break;
		case 6:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/thief/animation/hatefulghost/hatefulbodysmallend_00.ani"));
			local level = sq_GetSkillLevel(parentChr, 39);
			local size = parentChr.sq_GetIntData(39, 2);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 5, 300);
			obj.setTimeEvent(4, 200, 1, false);
			als_ani(obj, "passiveobject/skillre/thief/animation/hatefulghost/hatefulbodysmallendfront_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			local movesize = parentChr.sq_GetIntData(49, 0)-100;
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(200+movesize);
			obj.getVar("pos").push_vector(200);
		break;
		case 7:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/thief/animation/hatefulghost/dummyattackbox.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 2);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 39);
			local attackBonusRate =  sq_GetLevelData(parentChr, 39, 2, level)/2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(39, 2);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/thief/animation/hatefulghost/attack2/hatefulbodyattack2ahand_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/thief/animation/hatefulghost/attack2/hatefulbodyattack2aeffect_03.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/thief/animation/hatefulghost/attack2/hatefulbodyattack2abottom_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			obj.setTimeEvent(5, 660, 1, false);
			sq_SetMyShake(obj, 5, 300);
		break;
		case 8:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/thief/animation/hatefulghost/attack2/hatefulbodyattack2handend_01.ani"));
			local level = sq_GetSkillLevel(parentChr, 39);
			local size = parentChr.sq_GetIntData(39, 2);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/thief/animation/hatefulghost/attack2/hatefulbodyattack2bottomend_01.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
		break;
		case 9:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/thief/animation/hatefulghost/hatefulbodysmallend_00.ani"));
			local level = sq_GetSkillLevel(parentChr, 40);
			local size = parentChr.sq_GetIntData(40, 3);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 6, 300);
			obj.setTimeEvent(6, 200, 1, false);
			als_ani(obj, "passiveobject/skillre/thief/animation/hatefulghost/hatefulbodysmallendfront_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			local movesize = parentChr.sq_GetIntData(49, 0)-100;
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(200+movesize);
			obj.getVar("pos").push_vector(200);
		break;
		case 10:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/thief/animation/hatefulghost/dummyattackbox.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 2);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 40);
			local attackBonusRate =  sq_GetLevelData(parentChr, 40, 5, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(40, 3);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/thief/animation/hatefulghost/attack3/hatefulbodyattack3hand_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/thief/animation/hatefulghost/attack3/hatefulbodyattack3effect_05.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/thief/animation/hatefulghost/attack3/hatefulbodyattack3bottom_01.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			sq_SetMyShake(obj, 5, 300);
		break;
		case 11:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/thief/animation/nicolasblackarachnia/talisman/black_last.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 3);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 36);
			local attackBonusRate =  sq_GetLevelData(parentChr, 36, 0, level)*15;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(36, 3);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/thief/animation/nicolasblackarachnia/talisman/black_attack_webgrounddodge1.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			sq_SetMyShake(obj, 5, 300);
			obj.setTimeEvent(7, 30, 9999, false);
		break;
		case 12:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/thief/animation/livingdead/110lvepicweapona/boom_05.ani"));
			obj.setTimeEvent(8, 1500, 1, false);
		break;
		case 13:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/thief/animation/livingdead/110lvepicweapona/boomeffect_15.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 4);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 233);
			local attackBonusRate =  sq_GetLevelData(parentChr, 233, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(233, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/thief/animation/livingdead/110lvepicweapona/boombottom_exp.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			sq_SetMyShake(obj, 8, 400);
			obj.setTimeEvent(9, 30, 15, false);
		break;
		case 14:
			obj.setTimeEvent(10, 200, 1, false);
		break;
		case 15:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/thief/animation/ballacre/strong_attack_ground01.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 0);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 13);
			local attackBonusRate =  sq_GetLevelData(parentChr, 13, 0, level)*10;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(13, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/thief/animation/ballacre/strong_attack_up01.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			sq_SetMyShake(obj, 5, 300);
		break;
	}
}

function setState_po_thief_skill(obj, state, datas)
{
	if(!obj) return;
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	if(!parentChr) 
	{
		sq_SendDestroyPacketPassiveObject(obj);
		return;
	}
	local Id = obj.getVar("po_thief_skill_Id").get_vector(0);
	switch(Id)
	{
		case 1:
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(state);
			switch(state)
			{
				case 10:
				break;
				case 11:
					obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/character/thief/animation/ballacre/talisman/ballacretalismanswordloop_00.ani"));
					local maxT = obj.getVar("len").get_vector(1);
					local hitcount = obj.getVar("len").get_vector(3);
					obj.setTimeEvent(0, maxT / hitcount, hitcount, true);
					local currentAni = obj.getCurrentAnimation();//ÔðÓð?îñani
					local sizeRate = obj.getVar("len").get_vector(4);//??Ý©ïÃ??ß©
					sizeRate = sizeRate.tofloat() / 100.0;
					currentAni.setImageRateFromOriginal(sizeRate, sizeRate);//ñòÊ¥ani ?Óø?ÍÔÓøáã
					currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//ñòÊ¥ani alsÝ¾Ê¥ aniÓÞá³ÝïÖÇ
					sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);//Íô??£¬x y zÝïáã
				break;
				case 12:
					obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/character/thief/animation/ballacre/talisman/ballacretalismanswordend_00.ani"));
					local currentAni = obj.getCurrentAnimation();//ÔðÓð?îñani
					local sizeRate = obj.getVar("len").get_vector(4);//??Ý©ïÃ??ß©
					sizeRate = sizeRate.tofloat() / 100.0;
					currentAni.setImageRateFromOriginal(sizeRate, sizeRate);//ñòÊ¥ani ?Óø?ÍÔÓøáã
					currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//ñòÊ¥ani alsÝ¾Ê¥ aniÓÞá³ÝïÖÇ
					sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);//Íô??£¬x y zÝïáã
				break;
			}
		break;
	}
}

function onTimeEvent_po_thief_skill(obj, timeEventIndex, timeEventCount)
{
	if(!obj) return;
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	if(timeEventIndex == 0)
	{
		obj.resetHitObjectList();
	}
	if(timeEventIndex == 1)
	{
		obj.resetHitObjectList();
	}
	if(timeEventIndex == 2)
	{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(4);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24344, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 3)
	{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(5);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24344, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 4)
	{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(7);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24344, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 5)
	{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(8);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24344, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 6)
	{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(10);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24344, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 7)
	{
		obj.resetHitObjectList();
	}
	if(timeEventIndex == 8)
	{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(13);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24344, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 9)
	{
		obj.resetHitObjectList();
	}
	if(timeEventIndex == 10)
	{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(15);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24344, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
	}
}

function procAppend_po_thief_skill(obj)
{
	if(!obj) return;
	local Id = obj.getVar("po_thief_skill_Id").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local pAni = obj.getCurrentAnimation();
	local currentT = sq_GetCurrentTime(pAni);
	local frameindex = sq_GetCurrentFrameIndex(obj);
	local time = sq_GetObjectTime(obj);
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	switch (Id)
	{
		case 1:
			if(obj.getVar("state").get_vector(0) == 10)
			{
				local MyPassiveObject = parentChr.getMyPassiveObject(25012, 0);
				local ani = sq_GetCurrentAnimation(MyPassiveObject);
				local frmIndex = sq_GetAnimationFrameIndex(ani);
				if(MyPassiveObject && sq_GetCurrentFrameIndex(MyPassiveObject) >= 3)
				{
					obj.sendStateOnlyPacket(11);
					obj.flushSetStatePacket();
				}
			}
			if(obj.getVar("state").get_vector(0) == 11)
			{
				local startX = obj.getVar("len").get_vector(0);
				local maxT = obj.getVar("len").get_vector(1);
				local maxD = obj.getVar("len").get_vector(2);
				local pAni = obj.getCurrentAnimation();
				local currentT = sq_GetCurrentTime(pAni);
				local v = sq_GetUniformVelocity(0, maxD, currentT, maxT);
				local dstX = sq_GetDistancePos(startX, obj.getDirection(), v);
				sq_setCurrentAxisPos(obj, 0, dstX);
				if(currentT >= maxT)
					obj.sendStateOnlyPacket(12);
			}
		break;
		case 3:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
		break;
		case 6:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
		break
		case 9:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
		break;
	}
}

function onAttack_po_thief_skill(obj, damager, boundingBox, isStuck)
{
	if(!obj) return;
	local Id = obj.getVar("po_thief_skill_Id").get_vector(0);
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	switch (Id)
	{
		case 11:
		if(!damager.isObjectType(OBJECTTYPE_ACTIVE)) return;
		local masterAppendage = CNSquirrelAppendage.sq_AppendAppendage(damager, obj, 36, false, "character/thief/necromancer/darklure/ap_darklure.nut", true);
		if(masterAppendage)
		{
			sq_HoldAndDelayDie(damager, obj, true, false, false, 0, 0, ENUM_DIRECTION_NEUTRAL, masterAppendage);
			masterAppendage.sq_SetValidTime(3000);
		}
		break;
	}
}

function onEndCurrentAni_po_thief_skill(obj)
{
	if(!obj) return;
	local Id = obj.getVar("po_thief_skill_Id").get_vector(0);
	local state = obj.getVar("state").get_vector(0);
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	switch (Id)
	{
		case 1:
			if(obj.getVar("state").get_vector(0) == 12)
			{
					sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 5:
				sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 8:
				sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 10:
				sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 11:
				sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 13:
				sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 15:
				sq_SendDestroyPacketPassiveObject(obj);
		break;
	}
}



