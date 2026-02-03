function onSetState_randompiercestrike(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(182);
	}
	if(substate == 1)
	{
			obj.sq_SetCurrentAnimation(183);
			obj.sq_SetCurrentAttackInfo(12);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(66, -1, 0, 1.5);
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
			local time = obj.sq_GetIntData(66, 5);
			obj.setTimeEvent(1, time, 1, false);
			local appendage = sq_AttractToMe(obj, 550, 120, 1500);
			obj.getVar("randompiercestrike").setAppendage(0,appendage);
	}
	if(substate == 2)
	{
			obj.sq_SetCurrentAnimation(184);
			obj.sq_SetCurrentAttackInfo(13);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(66, -1, 2, 3.0);
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
			sq_SetMyShake(obj, 6, 200);
			local appendage = obj.getVar("randompiercestrike").getAppendage(0);
			if(appendage)
				appendage.setValid(false);
	}
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
	SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onEndCurrentAni_randompiercestrike(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(1)
		obj.sq_AddSetStatePacket(154, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 1)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(2)
		obj.sq_AddSetStatePacket(154, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 2)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}


function onKeyFrameFlag_randompiercestrike(obj,flagIndex)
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
	}
	return true;
}

function onEndState_randompiercestrike(obj, new_state)
{
	if(!obj) return;
	if(new_state != 154)
	{
		local appendage = obj.getVar("randompiercestrike").getAppendage(0);
		if(appendage)
			appendage.setValid(false);
	}
}

function onTimeEvent_randompiercestrike(obj, timeEventIndex, timeEventCount)
{
	local substate = obj.getSkillSubState();
	if(timeEventIndex == 1)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(2)
		obj.sq_AddSetStatePacket(154, STATE_PRIORITY_IGNORE_FORCE, true);
	}
}