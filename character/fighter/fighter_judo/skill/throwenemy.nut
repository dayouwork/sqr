

function onSetState_throwenemy(obj, state, datas, isResetTimer)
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
}

function onEndCurrentAni_throwenemy(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}



function onKeyFrameFlag_throwenemy(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
	if (flagIndex == 0)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(207);
			obj.sq_SendCreatePassiveObjectPacket(24333, 0, 50, -65, 0);
		}
	}
	return true;
}