function checkExecutableSkill_fighter_absorbenergyball(obj)
{
	if(!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_FIGHTER_ABSORBENERGYBALL);
	if(isUse)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(STATE_FIGHTER_ABSORBENERGYBALL, STATE_PRIORITY_USER, true);
		return true;
	}
	return false;
}

function checkCommandEnable_fighter_absorbenergyball(obj)
{
	if(!obj) return false;
	local state = obj.sq_GetState();
	if(state == STATE_STAND)
		return true;
	if(state == STATE_ATTACK)
	{
		return obj.sq_IsCommandEnable(SKILL_FIGHTER_ABSORBENERGYBALL);
	}
	return true;
}

function onSetState_fighter_absorbenergyball(obj, state, datas, isResetTimer)
{
	if(!obj) return false;
	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	switch (subState)
	{
		case 0:
			obj.sq_StopMove();
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_inhaledenergyshottalisman);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			icewaveEX(obj, "character/fighter/effect/animation/inhaledenergyshot/absorbenergyball_charge_dust_front.ani", 0, 0, 0, 0, 100, 1, 2, 1.0, "dust");
			if(obj.sq_IsMyControlObject())
			{
				local ani = obj.getCurrentAnimation();
				local delay = ani.getDelaySum(false);
				local flashScreenObj = sq_flashScreen(obj, 200, delay, 200, 150, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			}
			obj.getVar("flag").clear_vector();
			obj.getVar("flag").push_vector(0);
		break;
	}
}

function onProcCon_fighter_absorbenergyball(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	local ani = obj.getCurrentAnimation();
	local frameIndex = sq_GetAnimationFrameIndex(ani);
	switch (substate)
	{
		case 0:
			local currentT = sq_GetCurrentTime(ani);
			if(frameIndex >= 3 && obj.getVar("flag").get_vector(0) == 0)
			{
				if(obj.sq_IsMyControlObject())
				{
					obj.sq_StartWrite();
					obj.sq_WriteDword(3);
					obj.sq_SendCreatePassiveObjectPacket(24333, 0, -60, 0, 60);
					obj.sq_StartWrite();
					obj.sq_WriteDword(2);
					obj.sq_WriteDword(0);
					obj.sq_SendCreatePassiveObjectPacket(24333, 0, -100, 50, 0);
					obj.sq_StartWrite();
					obj.sq_WriteDword(2);
					obj.sq_WriteDword(1);
					obj.sq_SendCreatePassiveObjectPacket(24333, 0, -100, -50, 0);
					obj.getVar("flag").set_vector(0, 1);
				}
			}
		break;
	}
}

function onEndCurrentAni_fighter_absorbenergyball(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	switch (substate)
	{
		case 0:
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
		break;
	}
}

function onEndState_fighter_absorbenergyball(obj, new_state)
{
	if(!obj) return;
	if(new_state != STATE_FIGHTER_ABSORBENERGYBALL)
	{
		RemoveicewaveEX(obj, "dust");
	}
}