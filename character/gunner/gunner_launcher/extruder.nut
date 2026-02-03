function onSetState_extruder(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(37);
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			gunner_als(obj, "character/gunner/effect/animation/extruder/glowready.ani", 0, 0, 0, 0, 100, 0, 1, speed*2, 0);
			gunner_als(obj, "character/gunner/effect/animation/extruder/bodyready1.ani", 0, -1, 0, 0, 100, 0, 1, speed*2, 0);
			gunner_als(obj, "character/gunner/effect/animation/extruder/bodyready2.ani", 0, -1, 0, 0, 100, 0, 1, speed*2, 0);

	}
	if(substate == 1)
	{
			obj.sq_SetCurrentAnimation(39);
			obj.sq_StartWrite();
			obj.sq_WriteDword(109);
			obj.sq_SendCreatePassiveObjectPacket(24334, 0, 180, 0, 70);
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			gunner_als(obj, "character/gunner/effect/animation/extruder/glowshoot1.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			gunner_als(obj, "character/gunner/effect/animation/extruder/glowshoot2.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			gunner_als(obj, "character/gunner/effect/animation/extruder/glowshoot3.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			gunner_als(obj, "character/gunner/effect/animation/extruder/glowshoot4.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			gunner_als(obj, "character/gunner/effect/animation/extruder/bodyshoot1.ani", 0, -1, 0, 0, 100, 0, 1, speed, 0);
			gunner_als(obj, "character/gunner/effect/animation/extruder/bodyshoot2.ani", 0, -1, 0, 0, 100, 0, 1, speed, 0);
	}
}

function onEndCurrentAni_extruder(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(1)
		obj.sq_AddSetStatePacket(151, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 1)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}

