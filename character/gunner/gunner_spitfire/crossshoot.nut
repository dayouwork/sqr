function onSetState_crossshoot(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(200);
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			gunner_als(obj, "passiveobject/skillre/gunner/animation/allegiant/allegiant_m_crossshoot_body.ani", -50, -50, 0, 0, 100, 0, 1, speed, 0);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/allegiant/allegiant_w_crossshoot_body.ani", -50, 50, 0, 0, 100, 0, 1, speed, 0);
	}
}

function onEndCurrentAni_crossshoot(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}


function onKeyFrameFlag_crossshoot(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(200);
			obj.sq_SendCreatePassiveObjectPacket(24334, 0, 37, 1, 90);
			gunner_als(obj, "character/gunner/effect/animation/crossshootrenewal/body_fire.ani", 0, 0, 0, 0, 100, 0, 1, 1.0, 0);
			gunner_als(obj, "character/gunner/effect/animation/crossshootrenewal/floor_fire.ani", 0, -1, 0, 0, 100, 0, 1, 1.0, 0);
			gunner_als(obj, "character/gunner/effect/animation/crossshootrenewal/floor_fire.ani", -50, -51, 0, 0, 100, 0, 1, 1.0, 0);
			gunner_als(obj, "character/gunner/effect/animation/crossshootrenewal/floor_fire.ani", -50, 49, 0, 0, 100, 0, 1, 1.0, 0);
		}
	}
	return true;
}
