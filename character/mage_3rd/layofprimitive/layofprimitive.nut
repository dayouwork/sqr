function checkExecutableSkill_layofprimitive(obj)  
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_layofprimitive);
	if (isUse) 
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/appendage/ap_bellatrix.nut") == true)
		{
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(1);
		obj.sq_AddSetStatePacket(STATE_layofprimitive , STATE_PRIORITY_USER, false);
		}
		else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/appendage/ap_bellatrix.nut") == false)
		{
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(0);
		obj.sq_AddSetStatePacket(STATE_layofprimitive , STATE_PRIORITY_USER, false);
		}
		return true;
	}
	return false;
}



function checkCommandEnable_layofprimitive(obj)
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


function onSetState_layofprimitive(obj, state, datas, isResetTimer)
{	
	if(!obj) return;
local state = obj.getVar("state").get_vector(0);
obj.sq_StopMove();
	if(state == 0)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_layofprimitive_start_body_01);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
		SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	}
	if(state == 1)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_layofprimitive_summon_attack_05);
	local ani = obj.getCurrentAnimation();
	local delay = ani.getDelaySum(false);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
		SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	local ndelay = ani.getDelaySum(false);
	local speed = delay.tofloat() / ndelay.tofloat();
	locakonhit(obj, "character/mage/effect/animation/layofprimitive/layofprimitive_summon_attack_12.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
	locakonhit(obj, "character/mage/effect/animation/layofprimitive/layofprimitive_summon_attack_16.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
	}
	if(state == 2)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_layofprimitive_loop_body_00);
	local ani = obj.getCurrentAnimation();
	local delay = ani.getDelaySum(false);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
		SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	local ndelay = ani.getDelaySum(false);
	local speed = delay.tofloat() / ndelay.tofloat();
	locakonhit(obj, "character/mage/effect/animation/layofprimitive/layofprimitive_loop_rune_00.ani", 178, -1, 80, 0, 150, 0, 1, speed, 0);
	}
	if(state == 3)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_layofprimitive_end_attack_02);
	local ani = obj.getCurrentAnimation();
	local delay = ani.getDelaySum(false);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
		SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	local ndelay = ani.getDelaySum(false);
	local speed = delay.tofloat() / ndelay.tofloat();
	locakonhit(obj, "character/mage/effect/animation/layofprimitive/layofprimitive_end_rune_06.ani", 178, -1, 80, 0, 150, 0, 1, speed, 0);
	obj.sq_SetShake(obj,7,500);
	}
	if(state == 4)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_layofprimitive_dissolution_body_01);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
		SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	}
}



function onEndCurrentAni_layofprimitive(obj)
{
	local state = obj.getVar("state").get_vector(0);
	if(state == 0)
	{
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(1);
		obj.sq_AddSetStatePacket(STATE_layofprimitive, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 1)
	{
	
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(2);
		obj.sq_AddSetStatePacket(STATE_layofprimitive, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 2)
	{
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(3);
		obj.sq_AddSetStatePacket(STATE_layofprimitive, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 3)
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/appendage/ap_bellatrix.nut") == true)
		{
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
		}
		else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/appendage/ap_bellatrix.nut") == false)
		{
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(4);
			obj.sq_AddSetStatePacket(STATE_layofprimitive, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	if(state == 4)
	{
		local dellalionofpredationattackbackground_00 ="character/mage/effect/animation/layofprimitive/layofprimitive_dissolution_back_08.ani";
			image_Create(obj,dellalionofpredationattackbackground_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"noto5");//??????
		local dellalionofpredationattackbackground_00 ="character/mage/effect/animation/layofprimitive/layofprimitive_dissolution_front_03.ani";
			image_Create(obj,dellalionofpredationattackbackground_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"noto5");//??????
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}


function onKeyFrameFlag_layofprimitive(obj,flagIndex)
{
	if(!obj)
		return false;
	local state = obj.getVar("state").get_vector(0);
		if (state == 2)
		{
		if (flagIndex == 5)
			{
		obj.sq_StartWrite();
		obj.sq_WriteDword(9);
		obj.sq_WriteDword(0);
		obj.sq_SendCreatePassiveObjectPacket(24399, 0, 20, -60, 1);
			}
	}
	return true;
}




