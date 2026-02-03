function checkExecutableSkill_maxwell(obj)  
{
	if (!obj) return false;
		local isUseSkill = obj.sq_IsUseSkill(127);
		if (isUseSkill)
		{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(0)
		obj.sq_AddSetStatePacket(127, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
		}
		return false;
}

function checkCommandEnable_maxwell(obj)
{
	if(!obj) return false;

	local state = obj.sq_GetState();

	if(state == STATE_STAND)
		return true;

	if(state == STATE_ATTACK)
	{
		return obj.sq_IsCommandEnable(251);
	}


	return true;

}

function onSetState_maxwell(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(205);
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
	}
	if(substate == 1)
	{
			obj.sq_SetCurrentAnimation(206);
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			gunner_als(obj, "character/gunner/effect/animation/maxwell/bombeffecta.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			gunner_als(obj, "character/gunner/effect/animation/maxwell/bombeffectb_00.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			gunner_als(obj, "character/gunner/effect/animation/maxwell/maxwellattackfront_02.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			gunner_als(obj, "character/gunner/effect/animation/maxwell/maxwellattackback_00.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			gunner_als(obj, "character/gunner/effect/animation/maxwell/maxwellattackbottom_00.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			obj.sq_StartWrite();
			obj.sq_WriteDword(222);
			obj.sq_SendCreatePassiveObjectPacket(24334, 0, 350, 0, 0);
	}
}



function onEndCurrentAni_maxwell(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(1)
		obj.sq_AddSetStatePacket(127, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 1)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}


