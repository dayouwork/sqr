function checkExecutableSkill_shiningwingsflap(obj)  
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_shiningwingsflap);
	if (isUse)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(STATE_shiningwingsflap, STATE_PRIORITY_IGNORE_FORCE, true);
	return true;
	}
	return false;
}



function checkCommandEnable_shiningwingsflap(obj)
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


function onSetState_shiningwingsflap(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_shiningwingsflapattackstart04_body);
	obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_lightningshift01);
	obj.sq_SetCurrentAttackBonusRate(obj.sq_GetBonusRateWithPassive(SKILL_shiningwingsflap , STATE_shiningwingsflap, 3, 1.0));
	}
		obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
		SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}




function onEndCurrentAni_shiningwingsflap(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}



function onKeyFrameFlag_shiningwingsflap(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
	if (flagIndex == 0)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(201);
			sq_SendCreatePassiveObjectPacket(obj, 24333, 0, -180, 0, 70, sq_GetOppositeDirection(obj.getDirection()));
		}
	}
	return true;
}




