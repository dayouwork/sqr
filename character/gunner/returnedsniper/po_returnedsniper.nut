Scope_STATE_Prepare <- 0;
Scope_STATE_Attack <- 5;// 1 cant work
Scope_STATE_ExAttack <- 2;
Scope_STATE_MoveBack <- 3;
Scope_STATE_WithDraw <- 4;

function setCustomData_po_ReturnedSniperScope(obj, receiveData)
{
	if(!obj) return;
	local lifeTime = receiveData.readWord();
	obj.getVar().push_ct_vector();
	local timer = obj.getVar().get_ct_vector(0);
	timer.Reset();
	obj.setTimeEvent(0,lifeTime,1,false);

	local bulletCount = receiveData.readWord();
	local gunner = obj.getTopCharacter();
	gunner = sq_ObjectToSQRCharacter(gunner);
	gunner.getVar("bullet").clear_vector();
	gunner.getVar("bullet").push_vector(bulletCount);
}

function setState_po_ReturnedSniperScope(obj, state, datas)
{
	if(!obj) return;
	local gunner = obj.getTopCharacter();
	gunner = sq_ObjectToSQRCharacter(gunner);

	switch(state)
	{
		case Scope_STATE_Prepare :
			gunner.sq_IntVectClear();
			gunner.sq_IntVectPush(11);
			gunner.sq_AddSetStatePacket(119, STATE_PRIORITY_USER, true);

			local ani = obj.getCustomAnimation(0);//loop
			obj.setCurrentAnimation(ani);
			break;
		case Scope_STATE_Attack :
			gunner.sq_IntVectClear();
			gunner.sq_IntVectPush(12);
			gunner.sq_AddSetStatePacket(119, STATE_PRIORITY_USER, true);

			obj.getVar("orgZpos").clear_vector();
			obj.getVar("orgZpos").push_vector(obj.getZPos());
			obj.getVar("targetMaxZpos").clear_vector();
			obj.getVar("targetMaxZpos").push_vector(obj.getZPos() + 25);
			obj.getVar("targetLowZpos").clear_vector();
			obj.getVar("targetLowZpos").push_vector(obj.getZPos() - 10);

			obj.getVar("AtkMove").clear_vector();
			obj.getVar("AtkMove").push_vector(0);

			break;
		case Scope_STATE_ExAttack :
			gunner.sq_IntVectClear();
			gunner.sq_IntVectPush(13);
			gunner.sq_AddSetStatePacket(119, STATE_PRIORITY_USER, true);
			break;
		case Scope_STATE_MoveBack :
			gunner.sq_IntVectClear();
			gunner.sq_IntVectPush(14);
			gunner.sq_AddSetStatePacket(119, STATE_PRIORITY_USER, true);
			local crackpath = "passiveobject/new_skill/new_gunner/animation/returnedsniper/hiteffect/hit_07.ani"; 
			local pooledobj = sq_CreateDrawOnlyObject(obj, crackpath, ENUM_DRAWLAYER_NORMAL, true); 
			local currentani = pooledobj.getCurrentAnimation();
			currentani.setSpeedRate(70.0);
			local sizeRate = 2.0;
			currentani.setImageRateFromOriginal(sizeRate, sizeRate); 
			currentani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			break;	
		case Scope_STATE_WithDraw :
			local closeani = obj.getCustomAnimation(1);
			obj.setCurrentAnimation(closeani);
			break;
	}
}

function procAppend_po_ReturnedSniperScope(obj)
{
	if(!obj) return;
	local gunner = obj.getTopCharacter();
	local substate = gunner.getVar("substate").get_vector(0);
	if(substate == 11 || substate == 10)
	{
		gunner = sq_ObjectToSQRCharacter(gunner);
		if(sq_IsKeyDown(OPTION_HOTKEY_JUMP, ENUM_SUBKEY_TYPE_ALL))
		{
			obj.sendStateOnlyPacket(Scope_STATE_MoveBack);
		}
		else if(sq_IsKeyDown(OPTION_HOTKEY_SKILL, ENUM_SUBKEY_TYPE_ALL))
		{
			obj.sendStateOnlyPacket(Scope_STATE_ExAttack);
		}
		else if(sq_IsKeyDown(OPTION_HOTKEY_ATTACK, ENUM_SUBKEY_TYPE_ALL))
		{		
			obj.sendStateOnlyPacket(Scope_STATE_ExAttack);
		}

		local x = obj.getXPos();
		local y = obj.getYPos();
		local xoff = 0;
		local yoff = 0;
		if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_UP, ENUM_SUBKEY_TYPE_ALL))
		{
			yoff -= 5;
		}
		else if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_DOWN, ENUM_SUBKEY_TYPE_ALL))
		{
			yoff += 5;
		}
		if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL))
		{
			xoff -= 5;
		}
		else if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL))
		{
			xoff += 5;
		}
		// local z = obj.getZPos();
		sq_SetCurrentPos(obj, x+xoff, y+yoff, 0);
		
	}

	if(substate == 12)
	{
		local atkMoveState = obj.getVar("AtkMove").get_vector(0);
		local xPos = obj.getXPos();
		local yPos = obj.getYPos();
		local zPos = obj.getZPos();
		local moveScale = 1;
		if(atkMoveState == 0)//up
		{
			if(obj.getZPos() < obj.getVar("targetMaxZpos").get_vector(0))
			{
				sq_SetCurrentPos(obj, xPos, yPos, zPos + moveScale);
			}
			else
			{
				obj.getVar("AtkMove").clear_vector();
				obj.getVar("AtkMove").push_vector(1);
			}
		}
		else if(atkMoveState == 1)//down
		{
			if(obj.getZPos() > obj.getVar("targetLowZpos").get_vector(0))
			{
				sq_SetCurrentPos(obj, xPos, yPos, zPos - moveScale);
			}
			else
			{
				obj.getVar("AtkMove").clear_vector();
				obj.getVar("AtkMove").push_vector(2);
			}
		}
		else	//return normal
		{
			if(obj.getZPos() < obj.getVar("orgZpos").get_vector(0))
			{
				sq_SetCurrentPos(obj, xPos, yPos, zPos + moveScale);
			}
			else
			{
				local bullet = gunner.getVar("bullet").get_vector(0);
				if(bullet == 0)
				{
					gunner.getMyPassiveObject(24343,0).sendStateOnlyPacket(Scope_STATE_MoveBack);
				}
			}
		}
	}
}

function onEndCurrentAni_po_ReturnedSniperScope(obj)
{
	if(!obj) return;
	local gunner = obj.getTopCharacter();
	local substate = gunner.getVar("substate").get_vector(0);
	if(obj.isMyControlObject())
	{
		if(substate == 10)
		{
			obj.sendStateOnlyPacket(Scope_STATE_Prepare);
		}
		// else if(substate == 11)
		// {
		// 	local ani = obj.getCustomAnimation(0);//loop
		// 	// obj.setCurrentAnimation(ani);
		// }
		else if (substate == 15) 
		{
			sq_SendDestroyPacketPassiveObject(obj);
		}
	}

}

function onTimeEvent_po_ReturnedSniperScope(obj, timeEventIndex, timeEventCount)
{	
	if(!obj)
		return false;
	
	local gunner = obj.getTopCharacter();
	local substate = gunner.getVar("substate").get_vector(0);

	if(obj.isMyControlObject() && timeEventIndex == 0)
	{	
		if(substate != 13)
		{
			obj.sendStateOnlyPacket(Scope_STATE_MoveBack);
		}
		return true;
	}

	return false;
} 