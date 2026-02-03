function checkExecutableSkill_thunderrage(obj)  
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_thunderrage);

	if (isUse) {
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(0);
		obj.sq_IsEnterSkillLastKeyUnits(SKILL_thunderrage);
		obj.sq_AddSetStatePacket(STATE_thunderrage , STATE_PRIORITY_USER, false);
		return true;
	}

	return false;
}



function checkCommandEnable_thunderrage(obj)
{
	if (!obj) return false;
	local state = obj.sq_GetState();
	

	if (state == STATE_STAND)
		return true;
		
	if(state == STATE_ATTACK)
	{

	return true;
	}	
	
	
	return true;
}


function onSetState_thunderrage(obj, state, datas, isResetTimer)
{	
	if(!obj) return;
local state = obj.getVar("state").get_vector(0);
//obj.setSkillSubState(substate);

	if(state == 0)
	{
obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_thunderrage_cast_start_00);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
			SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	}
	else if(state == 1)
	{
		obj.getVar("isOk").clear_vector();
		obj.getVar("isOk").push_vector(0);
		obj.getVar("isEnd").clear_vector();
		obj.getVar("isEnd").push_vector(0);
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_thunderrage_cast_loop_00);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
			SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
		obj.setTimeEvent(0, obj.sq_GetIntData(SKILL_thunderrage,0), 1, false);		
		obj.setTimeEvent(1, obj.sq_GetIntData(SKILL_thunderrage,1), 1, false);

	}
	else if(state == 2)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_thunderrage_cast_end_body);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
			SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	}	

//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);

}


function onProc_thunderrage(obj)
{

    local state = obj.getVar("state").get_vector(0);

	if (state == 0 || state == 1)
    {
		if(obj.isDownSkillLastKey())
        {
			pass;

        }else{

//            if (obj.getVar("isEnd").get_vector(0) == 1)
//            {
				obj.getVar("state").clear_vector();
                obj.getVar("state").push_vector(2);
                obj.sq_AddSetStatePacket(STATE_thunderrage, STATE_PRIORITY_USER, true);
				
//            }
		}
	}
}

function onTimeEvent_thunderrage(obj, timeEventIndex, timeEventCount)
{
	local state = obj.getVar("state").get_vector(0);
	
	if (state == 1)
	{
		if (timeEventIndex == 0)
		{

		}
		if (timeEventIndex == 1)
		{
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(2);
			obj.sq_AddSetStatePacket(STATE_thunderrage, STATE_PRIORITY_USER, true);
		}
	}
}

function onEndCurrentAni_thunderrage(obj)
{
	local state = obj.getVar("state").get_vector(0);
	if(state == 0){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(1);
		obj.sq_AddSetStatePacket(STATE_thunderrage, STATE_PRIORITY_IGNORE_FORCE, true);
//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
	}

	if(state == 2)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, true);
	}

}


function onKeyFrameFlag_thunderrage(obj,flagIndex)
{
	local state = obj.getVar("state").get_vector(0);
	

	
	if(state == 2)
	{
		
		if (flagIndex == 0)	
		{
		local hit =obj.sq_GetIntData(SKILL_thunderrage,2)
		obj.sq_StartWrite();
		obj.sq_WriteDword(1);	// id
		obj.sq_WriteDword(hit);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);


		}
	}

	return true;
}


function getScrollBasisPos_thunderrage(obj)
{
	
	if(!obj) return;

	local substate = obj.getSkillSubState();//??????????????SUB????
	if (obj.isMyControlObject())//
	{
		local xPos = obj.getXPos();//?????????????x?????

if (obj.getDirection() == 0) 
			{
		obj.sq_SetCameraScrollPosition(xPos-350, obj.getYPos(), 0);//?????????????????????????????????????????é¡???????Ð²??????????????????????????????
			}
else
		{
		obj.sq_SetCameraScrollPosition(xPos+350, obj.getYPos(), 0);//?????????????????????????????????????????é¡???????Ð²??????????????????????????????
		}


		
		return true;
	}
	
	return false;
}

