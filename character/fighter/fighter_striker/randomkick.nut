


function onSetState_randomkick(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();

	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(206);
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/fighter/effect/animation/lightningshift/lightningshiftattack05_00.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			locakonhit(obj, "character/fighter/effect/animation/lightningshift/lightningshiftattack05_02.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			locakonhit(obj, "character/fighter/effect/animation/lightningshift/lightningshiftattack08effect_00.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			locakonhit(obj, "character/fighter/effect/animation/lightningshift/lightningshifthiteffect01_00.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			locakonhit(obj, "character/fighter/effect/animation/lightningshift/lightningshiftdasheffect01_00.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			locakonhit(obj, "character/fighter/effect/animation/lightningshift/lightningshiftdasheffect02_00.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			locakonhit(obj, "character/fighter/effect/animation/lightningshift/lightningshifthiteffect02hsmokeback_00.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			obj.sq_StartWrite();
			obj.sq_WriteDword(106);
			obj.sq_SendCreatePassiveObjectPacket(24333, 0, 120, 0, 95);
	}
}

function onEndCurrentAni_randomkick(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}


