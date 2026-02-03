function setCustomData_po_New_Gunner(obj, receiveData)
{
	if(!obj)
	return;

	local attackBonusRate = receiveData.readDword();
	local id = receiveData.readDword();
	obj.getVar("id").clear_vector();
	obj.getVar("id").push_vector(id);//?ID?????
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	if (id == 8)
	{
	local attackBonusRate2 = receiveData.readDword();
	local attackBonusRate3 = receiveData.readDword();
	local atkCount = receiveData.readDword();
	local atkCount2 = receiveData.readDword();

		local ani = obj.getCustomAnimation(11);
		obj.setCurrentAnimation(ani);


		obj.getVar().clear_vector();
		obj.getVar().push_vector(attackBonusRate);
		obj.getVar().push_vector(attackBonusRate2);
		obj.getVar().push_vector(attackBonusRate3);
		obj.getVar().push_vector(atkCount);
		obj.getVar().push_vector(atkCount2);


	}

	if (id == 0)
	{
		local hitT = receiveData.readDword();
		local attackSpeedRate = receiveData.readDword();

		obj.getVar().clear_vector();
		obj.getVar().push_vector(attackBonusRate);
		obj.getVar().push_vector(attackSpeedRate);

		local ani = obj.getCustomAnimation(0);
		obj.setCurrentAnimation(ani);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_BOTTOM);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(0,1320 / hitT,hitT,true);

		local attackInfo = sq_GetCustomAttackInfo(obj, 0);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		if(attackSpeedRate != 100) 
		{
		local ani = sq_GetCurrentAnimation(obj);
		if(ani)
			{
			ani.setSpeedRate(attackSpeedRate.tofloat());
			}
		}
	}

	if (id == 1)
	{

		local ani = obj.getCustomAnimation(1);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 0);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		local attackSpeedRate = 200;
		if(attackSpeedRate != 100) 
		{
		local ani = sq_GetCurrentAnimation(obj);
		if(ani)
			{
			ani.setSpeedRate(attackSpeedRate.tofloat());
			}
		}
	}
	if (id == 2)
	{

		local ani = obj.getCustomAnimation(2);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 0);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		local attackSpeedRate = 200;
		if(attackSpeedRate != 100) 
		{
		local ani = sq_GetCurrentAnimation(obj);
		if(ani)
			{
			ani.setSpeedRate(attackSpeedRate.tofloat());
			}
		}
	}
	if (id == 3)
	{

		local ani = obj.getCustomAnimation(3);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 0);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		local attackSpeedRate = 200;
		if(attackSpeedRate != 100) 
		{
		local ani = sq_GetCurrentAnimation(obj);
		if(ani)
			{
			ani.setSpeedRate(attackSpeedRate.tofloat());
			}
		}
	}
	if (id == 4)
	{
		local ani = obj.getCustomAnimation(4);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);

	}
	if (id == 5)
	{
		local ani = obj.getCustomAnimation(5);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 2);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);

	}
	if (id == 6)
	{
	local attackBonusRate2 = receiveData.readDword();
	obj.getVar().clear_vector();
	obj.getVar().push_vector(attackBonusRate2);
	obj.sq_PlaySound("G5_G1_EXP");
		local ani = obj.getCustomAnimation(9);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 3);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);

	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	obj.getVar("pos").clear_vector();
	obj.getVar("pos").push_vector(x);
	obj.getVar("pos").push_vector(y);
	obj.getVar("pos").push_vector(z);
	}

	if (id == 7)
	{
		local ani = obj.getCustomAnimation(10);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 4);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local level = sq_GetSkillLevel(pChrOBJ, 116);
			local size = pChrOBJ.sq_GetIntData(116, 5);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
	}

	local id = obj.getVar("id").get_vector(0);

	if(id == 119)
	{
		local attackBonusRate = receiveData.readDword();
		local bullet = receiveData.readDword();
		local bulletspeed = receiveData.readDword();
		obj.getVar("bullet").clear_vector();
		obj.getVar("bullet").push_vector(bullet);

		local ani = obj.getCustomAnimation(15);
		obj.setCurrentAnimation(ani);

		obj.sq_PlaySound("R_SNIPING_RETURNED_SNIPER_SHOT"); 
		obj.sq_PlaySound("R_SNIPING_RETURNED_SNIPER_SHOT_ITEM"); 
		local crackindex = sq_getRandom(0, 2);
		local crackpath = "character/gunner/effect/animation/returnedsniper/hiteffect/crack1_00.ani";
		if(crackindex == 1)
		{
			crackpath = "character/gunner/effect/animation/returnedsniper/hiteffect/crack2_00.ani";
		}
		else if(crackindex == 2)
		{
			crackpath = "character/gunner/effect/animation/returnedsniper/hiteffect/crack3_00.ani";
		}
		sq_CreateDrawOnlyObject(obj,crackpath,ENUM_DRAWLAYER_NORMAL,true);
		sq_flashScreen(obj, 0, 100, 100, 100, sq_RGB(180, 180, 180), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		// obj.sq_SetShake(obj,30,300);
		local attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);

		ani.setSpeedRate(bulletspeed.tofloat());
	}	
	else if(id == 120)
	{
		local attackBonusRate = receiveData.readDword();

		local ani = obj.getCustomAnimation(16);
		obj.setCurrentAnimation(ani);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);

		obj.sq_PlaySound("SNIPING_RETURNED_SHELL_EJECT_TALISMAN");

		obj.getVar("ExtraState").clear_vector();
		obj.getVar("ExtraState").push_vector(0);

		obj.getVar("orgZpos").clear_vector();
		obj.getVar("orgZpos").push_vector(obj.getZPos() + 400);

		local attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
	}
}


function setState_po_New_Gunner(obj, state, datas)
{
	local id = obj.getVar("id").get_vector(0);

	if (id == 6)
	{
	}
}

function onKeyFrameFlag_po_New_Gunner(obj,flagIndex)
{
	local id = obj.getVar("id").get_vector(0);
	local gunner = obj.getTopCharacter();
	gunner = sq_ObjectToSQRCharacter(gunner);

	if(id == 8)
	{
		if(flagIndex == 19 )
		{
		local atkCount = obj.getVar().get_vector(3);

        obj.setTimeEvent(0,60 / atkCount,atkCount,false);
        obj.setTimeEvent(1,10,0,true);

		local attack = obj.getVar().get_vector(0);
		local attackInfo = sq_GetCustomAttackInfo(obj, 7);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attack);
		sq_SetMyShake(obj,10,100);
		return true;
		}else if(flagIndex == 22)
		{
		local atkCount2 = obj.getVar().get_vector(4);
        obj.setTimeEvent(0,1320 / atkCount2,atkCount2 ,false);
        obj.setTimeEvent(1,10,0,true);

		local attack = obj.getVar().get_vector(1);
		local attackInfo = sq_GetCustomAttackInfo(obj, 6);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attack);
		sq_SetMyShake(obj,5,1080);
		return true;
		}else if(flagIndex == 23 )
		{
		local attack = obj.getVar().get_vector(2);
		local attackInfo = sq_GetCustomAttackInfo(obj, 5);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attack);
		sq_SetMyShake(obj,12,300);
		return true;
		}
		return true;
	}

	if(id == 7)
	{
		if(flagIndex == 0 )
		{
		CreateBottomEffect(obj, 49, 0, 0);
		}else if(flagIndex == 1 )
		{
		sq_SetMyShake(obj,10,650);
		return true;
		}else if(flagIndex == 17 )
		{
		sq_SetMyShake(obj,5,100);
		return true;
		}
		return true;
	}
	if(id == 0 )
	{
		if(flagIndex == 0 )
		{
		sq_SetMyShake(obj,1,200);
		createShootGround(obj , 249, 0 , 6);
		createDustBottom0(obj , 249, 0 , 6);
		createMoveDustFront(obj, 50, 1, 50);
		local offset = sq_GetDistancePos(0, obj.getDirection(), 100);
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(obj.getVar().get_vector(0) );
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(obj.getVar().get_vector(1) );
		sq_SendCreatePassiveObjectPacketPos(obj,24328, 0, obj.getXPos() + offset, obj.getYPos() , obj.getZPos() + 70);
		obj.resetHitObjectList();
		return true;
		}else if(flagIndex == 1)
		{
		createShootGround(obj , 164, 0 , 43);
		createShootGround(obj , 8, 0 , -20);
		return true;
		}else if(flagIndex == 2)
		{

		sq_SetMyShake(obj,1,200);
		createShootGround(obj , 250, 0 , 50);
		createShootGround(obj , 252, 0 , -13);
		local offset = sq_GetDistancePos(0, obj.getDirection(), 180);
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(obj.getVar().get_vector(0) );
		sq_BinaryWriteDword(2);
		sq_BinaryWriteDword(obj.getVar().get_vector(1) );
		sq_SendCreatePassiveObjectPacketPos(obj,24328, 0, obj.getXPos() + offset, obj.getYPos() , obj.getZPos() + 100);
		obj.resetHitObjectList();
		return true;
		}else if(flagIndex == 3)
		{
		createShootGround(obj , 352, 0 , -8);
		createMoveDustBack(obj ,180 ,-1 ,70 );
		return true;
		}else if(flagIndex == 4)
		{
		sq_SetMyShake(obj,1,200);
		createShootGround(obj , 44, 0 , -4);
		createShootGround(obj , 221, 0 , 31);
		local offset = sq_GetDistancePos(0, obj.getDirection(), 251);
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(obj.getVar().get_vector(0) );
		sq_BinaryWriteDword(3);
		sq_BinaryWriteDword(obj.getVar().get_vector(1) );
		sq_SendCreatePassiveObjectPacketPos(obj,24328, 0, obj.getXPos() + offset, obj.getYPos() , obj.getZPos() + 30);
		obj.resetHitObjectList();
		return true;
		}else if(flagIndex == 5)
		{
		createShootGround(obj , 106, 0 , -19);
		return true;
		}else if(flagIndex == 6)
		{
		sq_SetMyShake(obj,1,200);
		createShootGround(obj , 398, 0 , -4);
		createDustBottom1(obj , 330, 0, 0);
		createMoveDustFront(obj, 225, 1, 70);
		local offset = sq_GetDistancePos(0, obj.getDirection(), 330);
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(obj.getVar().get_vector(0) );
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(obj.getVar().get_vector(1) );
		sq_SendCreatePassiveObjectPacketPos(obj,24328, 0, obj.getXPos() + offset, obj.getYPos() , obj.getZPos() + 70);
		obj.resetHitObjectList();
		return true;
		}else if(flagIndex == 8)
		{
		createShootGround(obj , 499, 0 , 16);
		return true;
		}else if(flagIndex == 9)
		{
		createShootGround(obj , 111, 0 , 1);
		createDustBottom2(obj , 380, 0, 0);
		createMoveDustBack(obj, 380, -1, 100);
		local offset = sq_GetDistancePos(0, obj.getDirection(), 380);
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(obj.getVar().get_vector(0) );
		sq_BinaryWriteDword(2);
		sq_BinaryWriteDword(obj.getVar().get_vector(1) );
		sq_SendCreatePassiveObjectPacketPos(obj,24328, 0, obj.getXPos() + offset, obj.getYPos() , obj.getZPos() + 80);
		obj.resetHitObjectList();
		return true;
		}else if(flagIndex == 10)
		{
		createShootGround(obj , 311, 0 , -27);
		return true;
		}else if(flagIndex == 11)
		{

		createShootGround(obj , 393, 0 , -60);
		return true;
		}else if(flagIndex == 12)
		{
		sq_SetMyShake(obj,1,200);
		createShootGround(obj , 519, 0 , -21);
		createShootGround(obj , 299, 0 , 24);
		createMoveDustFront(obj, 420, 1, 51);
		local offset = sq_GetDistancePos(0, obj.getDirection(), 420);
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(obj.getVar().get_vector(0) );
		sq_BinaryWriteDword(3);
		sq_BinaryWriteDword(obj.getVar().get_vector(1) );
		sq_SendCreatePassiveObjectPacketPos(obj,24328, 0, obj.getXPos() + offset, obj.getYPos() , obj.getZPos() + 16);
		obj.resetHitObjectList();
		return true;
		}else if(flagIndex == 13)
		{
		createDustBottom2(obj , 420, 0, 0);
		createShootGround(obj , 176, 0 , -23);
		return true;
		}
	}
		return true;
}

function onAttack_po_New_Gunner(obj, damager, boundingBox, isStuck)
{

	local id = obj.getVar("id").get_vector(0);
	local pChr = obj.getTopCharacter();

	if(id == 6)
	{

	}
}

function procAppend_po_New_Gunner(obj)
{
    local id = obj.getVar("id").get_vector(0);
	local pChr = obj.getTopCharacter();
	local pAni = obj.getCurrentAnimation();
	local currentT = sq_GetCurrentTime(pAni);
	if(id == 5 )
	{

	}
	if(id == 6 )
	{
		local delayT = pAni.getDelaySum(false);
		local srcX = obj.getVar("pos").get_vector(0);
		local srcY = obj.getVar("pos").get_vector(1);
		//local v = sq_GetAccel(0, 250, currentT * 5 , delayT, true);
		local v = sq_GetUniformVelocity(0, 250, currentT, delayT);
		local dstX = sq_GetDistancePos(srcX, obj.getDirection(), v);
		local dstY = srcY;
		sq_setCurrentAxisPos(obj, 0, dstX);
	}

	if(pChr.getState() == STATE_STAND)
	{
		if(obj.isMyControlObject())
		{
			//sq_SendDestroyPacketPassiveObject(obj);
		}
	}

	local id = obj.getVar("id").get_vector(0);
	local pChr = obj.getTopCharacter();
	local cani = obj.getCurrentAnimation();
	if(id == 120)
	{
		if(obj.getVar("ExtraState").get_vector(0) == 0)
		{
			if(obj.getZPos() < obj.getVar("orgZpos").get_vector(0))
			{
				sq_SetCurrentPos(obj, obj.getXPos(), obj.getYPos(), obj.getZPos() + 20);
			}

			if(cani.IsEnd())
			{
				local ani = obj.getCustomAnimation(17);
				obj.setCurrentAnimation(ani);
				sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);

				obj.getVar("ExtraState").clear_vector();
				obj.getVar("ExtraState").push_vector(1);
			}
		}
		else if(obj.getVar("ExtraState").get_vector(0) == 1)
		{
			if(cani.IsEnd())
			{
				local ani = obj.getCustomAnimation(18);
				obj.setCurrentAnimation(ani);
				sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);

				sq_SetCurrentPos(obj, obj.getXPos(), obj.getYPos(), obj.getZPos() + 100);

				obj.getVar("ExtraState").clear_vector();
				obj.getVar("ExtraState").push_vector(2);
			}
		}
		else if(obj.getVar("ExtraState").get_vector(0) == 2)
		{
			sq_SetCurrentPos(obj, obj.getXPos(), obj.getYPos(), obj.getZPos() + 10);

			if(cani.IsEnd())
			{
				local ani = obj.getCustomAnimation(19);
				obj.setCurrentAnimation(ani);
				sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);

				local xoff = pChr.getDirection() == ENUM_DIRECTION_RIGHT ? 170 : -170;

				sq_SetCurrentPos(obj, obj.getXPos() + xoff, obj.getYPos(), obj.getVar("orgZpos").get_vector(0));
				obj.sq_PlaySound("SNIPING_RETURNED_SHOT_TALISMAN");
				obj.sq_PlaySound("SNIPING_RETURNED_GLASS_CRACK_TALISMAN");

				pChr.getMyPassiveObject(24343,0).sendStateOnlyPacket(Scope_STATE_MoveBack);
				obj.getVar("ExtraState").clear_vector();
				obj.getVar("ExtraState").push_vector(3);
			}
		}
		else
		{
			if(cani.IsEnd())
			{
				sq_SendDestroyPacketPassiveObject(obj);
			}
		}
	}

}

function onTimeEvent_po_New_Gunner(obj, timeEventIndex, timeEventCount)
{
    local id = obj.getVar("id").get_vector(0);

    if (id == 8)
    {
		if (timeEventIndex == 0)
		{
		obj.resetHitObjectList();
        }else if (timeEventIndex == 2)
		{
            sq_SendDestroyPacketPassiveObject(obj);	
        }

    }else if(id == 0)
		{
		if (timeEventIndex == 0)
		{
		obj.resetHitObjectList();
        }
		}
}


function onEndCurrentAni_po_New_Gunner(obj)
{
	local id = obj.getVar("id").get_vector(0);
	local pChr = obj.getTopCharacter();

	if (id == 0)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (id == 1)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (id == 2)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (id == 3)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (id == 4)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (id == 5)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (id == 6)
	{
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(obj.getVar().get_vector(0));
		sq_BinaryWriteDword(7);
		sq_SendCreatePassiveObjectPacketPos(obj,24328, 0, obj.getXPos(), obj.getYPos() , obj.getZPos() );
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (id == 7)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (id == 8)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if(id == 119)
	{
		local bullet = obj.getVar("bullet").get_vector(0);
		if(bullet != 0)
		{
			pChr.getMyPassiveObject(24343,0).sendStateOnlyPacket(Scope_STATE_Prepare);
		}
		sq_SendDestroyPacketPassiveObject(obj);
	}
	else if(id == 120)
	{

	}
}


function createShootGround(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/animation/accelationtrigger/accelationtriggershootground_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);	
}

function createDustBottom0(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/animation/accelationtrigger/accelationtriggermovedustbottom_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);	

}
function createDustBottom1(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/animation/accelationtrigger/accelationtriggermovedustbottom_01.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);	

}
function createDustBottom2(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/animation/accelationtrigger/accelationtriggermovedustbottom_02.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);	

}
function createDustBottom3(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/animation/accelationtrigger/accelationtriggermovedustbottom_03.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);	

}
function createMoveDustFront(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/animation/accelationtrigger/accelationtriggermovedustfront_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);	

}
function createMoveDustBack(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/animation/accelationtrigger/accelationtriggermovedustback_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);	

}

function createAShoot(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/animation/accelationtrigger/accelationtriggershoota_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);	

}
function createBShoot(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/animation/accelationtrigger/accelationtriggershootb_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);	

}
function createCShoot(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/animation/accelationtrigger/accelationtriggershootc_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);	

}
function CreateBottomEffect(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/animation/mldrs-95/mldrs-95missilebboombottom_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);	

}

