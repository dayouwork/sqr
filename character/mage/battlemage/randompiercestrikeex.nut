function onSetState_randompiercestrikeex(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(190);
	}
	if(substate == 1)
	{
			obj.sq_SetCurrentAnimation(191);
			obj.sq_SetCurrentAttackInfo(29);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(112, -1, 0, 1.5);
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
			local time = obj.sq_GetIntData(112, 10);
			obj.setTimeEvent(1, time, 1, false);
	}
	if(substate == 2)
	{
			obj.sq_SetCurrentAnimation(192);
			obj.sq_SetCurrentAttackInfo(29);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(112, -1, 4, 2.0);
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
			sq_SetMyShake(obj, 8, 400);
	}
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
	SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onEndCurrentAni_randompiercestrikeex(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(1)
		obj.sq_AddSetStatePacket(157, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 1)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(2)
		obj.sq_AddSetStatePacket(157, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 2)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}

function onKeyFrameFlag_randompiercestrikeex(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 1)
	{
		if (flagIndex == 1)
		{
		obj.resetHitObjectList();
		}
		if (flagIndex == 2)
		{
		obj.resetHitObjectList();
		}
		if (flagIndex == 3)
		{
		obj.resetHitObjectList();
		}
		if (flagIndex == 4)
		{
		obj.resetHitObjectList();
		}
		if (flagIndex == 5)
		{
		obj.resetHitObjectList();
		}
		if (flagIndex == 6)
		{
		obj.resetHitObjectList();
		}
	}
	return true;
}



function onAttack_randompiercestrikeex(obj, damager, boundingBox, isStuck)
{
	local substate = obj.getSkillSubState();
	if(substate == 1)
	{
		local masterAppendage = CNSquirrelAppendage.sq_AppendAppendage(damager, obj, 112, false, "character/mage/battlemage/ap_randompiercestrikeex.nut", true);
		if(masterAppendage)
		{
			sq_HoldAndDelayDie(damager, obj, true, false, false, 0, 0, ENUM_DIRECTION_NEUTRAL, masterAppendage);
			masterAppendage.sq_SetValidTime(1000);
		}
	}
}

function onTimeEvent_randompiercestrikeex(obj, timeEventIndex, timeEventCount)
{
	local substate = obj.getSkillSubState();
	if(timeEventIndex == 1)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(2)
		obj.sq_AddSetStatePacket(157, STATE_PRIORITY_IGNORE_FORCE, true);
	}
}