

function onSetState_ReturnedSniper(obj, state, datas, isResetTimer)
{
	if (!obj)
		return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.getVar("substate").clear_vector();
	obj.getVar("substate").push_vector(substate);
	obj.setSkillSubState(substate);

    local rgb = sq_RGB(0, 255, 0);

    if(substate == 10)
    {
		local level	= sq_GetSkillLevel(obj, 78);
		local lifeTime = sq_GetIntData(obj, 78, 3);
		local bulletCount = sq_GetIntData(obj, 78, 1);

		createRadioAppearfront(obj,-16,-1,0);
		createRadioAppearEffect(obj,-16,-1,0);
		obj.sq_StartWrite();
		obj.sq_WriteWord(lifeTime);
		obj.sq_WriteWord(bulletCount);
		obj.sq_SendCreatePassiveObjectPacket(24343, 0, 0, -55, 0);
    }
	else if(substate == 11)//move
	{

	}
	else if(substate == 12)//normal atk
	{
		local attackBonusRate = obj.sq_GetBonusRateWithPassive(78, -1, 0, 1.0);
		local bulletspeed = sq_GetIntData(obj, 78, 2);

		local bullet = obj.getVar("bullet").get_vector(0);
		bullet = bullet - 1;
		obj.getVar("bullet").set_vector(0, bullet);

		obj.sq_StartWrite();
		obj.sq_WriteDword(0);// 24328 % attackbonus
		obj.sq_WriteDword(119);// id
		obj.sq_WriteDword(attackBonusRate);
		obj.sq_WriteDword(bullet);
		obj.sq_WriteDword(bulletspeed);
		// sqx_send_notice(bulletspeed.tostring(),sq_RGB(0,0,0),14);
		local hitXOff =  obj.getXPos() - obj.getMyPassiveObject(24343,0).getXPos();
		hitXOff = obj.getDirection() == ENUM_DIRECTION_RIGHT ? -hitXOff : hitXOff;
		local hitYOff = - obj.getYPos() + obj.getMyPassiveObject(24343,0).getYPos();
		obj.sq_SendCreatePassiveObjectPacket(24328, 0, hitXOff, hitYOff, 0);
	}
	else if(substate == 13)//ex atk
	{
		local attackBonusRate = obj.sq_GetBonusRateWithPassive(78, -1, 0, 1.0);
		local bullet = obj.getVar("bullet").get_vector(0);

		obj.sq_StartWrite();
		obj.sq_WriteDword(0);// 24328 % attackbonus
		obj.sq_WriteDword(120);// id
		obj.sq_WriteDword(attackBonusRate * bullet);
		local hitXOff =  obj.getXPos() - obj.getMyPassiveObject(24343,0).getXPos() ;
		hitXOff = obj.getDirection() == ENUM_DIRECTION_RIGHT ? -hitXOff : hitXOff;
		local hitYOff = - obj.getYPos() + obj.getMyPassiveObject(24343,0).getYPos();
		obj.sq_SendCreatePassiveObjectPacket(24328, 0, hitXOff - 170, hitYOff, -400);

		obj.getVar("bullet").set_vector(0, 0);
	}
	else if(substate == 14)// camera move back
	{

	}
	else if(substate == 15) 
	{
		local scopeobj = obj.getMyPassiveObject(24343, 0);
			scopeobj.sendStateOnlyPacket(Scope_STATE_WithDraw);
		local effectObj = obj.getVar("RadioAppear_front").get_obj_vector(0);
		if(effectObj)
		{
			effectObj.setValid(false);
		}
		obj.sq_SetShake(obj,30,300);
		createRadioDisappear(obj, -16, -1, 0);
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false); 
	}
}

function onProc_ReturnedSniper(obj)
{
	if(!obj) return;
}

function onEndState_ReturnedSniper(obj, new_state)
{
	if(!obj) return;
	
	local substate = obj.getVar("substate").get_vector(0);
	if(substate == 15)
	{
		sq_SendMessage(obj, OBJECT_MESSAGE_UNBREAKABLE, 0, 0);
	}
}

function onEndCurrentAni_ReturnedSniper(obj)
{
	if(!obj) return;
 }       
 
 function getScrollBasisPos_ReturnedSniper(obj)
 {
	if(!obj) return;
	
	local substate = obj.getVar("substate").get_vector(0);
	if (obj.isMyControlObject())
	{
		if(substate == 10 || substate == 11 || substate == 12 || substate == 13)
		{
			local xPos = obj.getMyPassiveObject(24343,0).getXPos();
			// local xoff = 0;

			obj.sq_SetCameraScrollPosition(xPos, obj.getYPos(), 0);
			return true;
			
		}
		else if(substate == 14)
		{
			local myPos = obj.getXPos();
			local scopeobj = obj.getMyPassiveObject(24343, 0);
			local xPos =  scopeobj.getXPos();
			local stateTimer = obj.sq_GetStateTimer();
			xPos = sq_GetUniformVelocity(xPos, myPos, stateTimer, 300);
			obj.sq_SetCameraScrollPosition(xPos, obj.getYPos(), 0);
			// end move set 15
			if(xPos == myPos)
			{
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(15);
				obj.sq_AddSetStatePacket(119, STATE_PRIORITY_USER, true);
			}
			return true;
		}
	}
	return false;
 }
 
 
function createRadioAppearfront(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("", "character/gunner/effect/animation/returnedsniper/returnedsniper_radioappear1.ani");
	local pooledObj = sq_CreatePooledObject(ani, false);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX, obj.getYPos() + disY, obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj, pooledObj, 0, false);
	obj.getVar("RadioAppear_front").clear_obj_vector();
	obj.getVar("RadioAppear_front").push_obj_vector(pooledObj);
}

function createRadioAppearEffect(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("", "character/gunner/effect/animation/returnedsniper/returnedsniper_radioappear2.ani");
	local pooledObj = sq_CreatePooledObject(ani, true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX, obj.getYPos() + disY, obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj, pooledObj, 0, false);
	obj.getVar("RadioAppear_effect").clear_obj_vector();
	obj.getVar("RadioAppear_effect").push_obj_vector(pooledObj);
}

function createRadioDisappear(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("", "character/gunner/effect/animation/returnedsniper/returnedsniper_radiodisappear1.ani");
	local pooledObj = sq_CreatePooledObject(ani, true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX, obj.getYPos() + disY, obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj, pooledObj, 0, false);
	obj.getVar("RadioDisappear_effect").clear_obj_vector();
	obj.getVar("RadioDisappear_effect").push_obj_vector(pooledObj);
}
