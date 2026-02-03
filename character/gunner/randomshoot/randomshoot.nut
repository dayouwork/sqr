
function onSetState_randomshoot(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(204);;
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			gunner_als(obj, "character/gunner/effect/animation/wipeout/talisman/dustfront_14.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			gunner_als(obj, "character/gunner/effect/animation/wipeout/talisman/dustbottom_00.ani", 0, -1, 0, 0, 100, 0, 1, speed, 0);
			obj.sq_StartWrite();
			obj.sq_WriteDword(302);
			obj.sq_SendCreatePassiveObjectPacket(24334, 0, 0, 0, 0);
	}
}




function onEndCurrentAni_randomshoot(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}

