
function checkExecutableSkill_livingdead(obj)
{
	if(!obj) return false;
	local UseSkill = obj.sq_IsUseSkill(233); 
	if(UseSkill) 
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0); 
		obj.sq_AddSetStatePacket(233, STATE_PRIORITY_USER, true); 
		return true; 
	}
	return false; 
} 

function checkCommandEnable_livingdead(obj)
{
	if(!obj) return false;
	local State = obj.sq_GetState(); 
	if(State == STATE_STAND) 
	return true; 
	if(State == STATE_ATTACK) 
	{
		return obj.sq_IsCommandEnable(233); 
	}
	return true; 
} 



function onSetState_livingdead(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();

	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(90);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			obj.sq_StartWrite();
			obj.sq_WriteDword(12);
			obj.sq_SendCreatePassiveObjectPacket(24344, 0, 180, 0, 0);
	}
}

function onEndCurrentAni_livingdead(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}


function onKeyFrameFlag_livingdead(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		if (flagIndex == 10001)
		{

		}
	}
	return true;
}
