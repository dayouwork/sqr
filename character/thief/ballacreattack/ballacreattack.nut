function checkExecutableSkill_BallacreAttack(obj)
{
	if(!obj) return false;
	local MyPassiveObject = obj.getMyPassiveObject(25012, 0);
	if(!MyPassiveObject) 
	{
		if(obj.isMessage()) 
		sq_AddMessage(71100);
		obj.startCantUseSkillWarning(); 
		return false;
	}
	switch(MyPassiveObject.getState())
	{
		case 3:
		case 4:
		break;
		default: 
		return false;
	}
	local UseSkill = obj.sq_IsUseSkill(SKILL_BallacreAttack); 
	local skillLevel = sq_GetSkillLevel(obj, 95);
	if(UseSkill && skillLevel == 0) 
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0); 
		obj.sq_AddSetStatePacket(STATE_BallacreAttack, STATE_PRIORITY_USER, true); 
		return true; 
	}
	else if(UseSkill && skillLevel > 0) 
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(1); 
		obj.sq_AddSetStatePacket(STATE_BallacreAttack, STATE_PRIORITY_USER, true); 
		return true; 
	}
	return false; 
} 

function checkCommandEnable_BallacreAttack(obj)
{
	if(!obj) return false;
	local MyPassiveObject = obj.getMyPassiveObject(25012, 0); 
	if(!MyPassiveObject) return false; 
	local State = obj.sq_GetState(); 
	if(State == STATE_STAND) 
	return true; 
	if(State == STATE_ATTACK) 
	{
		return obj.sq_IsCommandEnable(SKILL_BallacreAttack); 
	}
	return true; 
} 

function onSetState_BallacreAttack(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	local MyPassiveObject = obj.getMyPassiveObject(25012, 0); 
	switch (substate)
	{
		case 0:
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(25);
			obj.sq_AddSetStatePacket(8, STATE_PRIORITY_IGNORE_FORCE, true);
			MyPassiveObject.sendStateOnlyPacket(10); 
			setCurrentAnimationFromCutomIndex(MyPassiveObject, 12);
			obj.sq_StartWrite();
			obj.sq_WriteDword(14);
			obj.sq_SendCreatePassiveObjectPacket(24344, 0, 180, 0, 0);
		break;
		case 1:
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(25);
			obj.sq_AddSetStatePacket(8, STATE_PRIORITY_IGNORE_FORCE, true);
			MyPassiveObject.sendStateOnlyPacket(10); 
			setCurrentAnimationFromCutomIndex(MyPassiveObject, 8);
			local skillLevel = obj.sq_GetSkillLevel(SKILL_BallacreAttack);
			local hitcount = obj.sq_GetLevelData(SKILL_BallacreAttack, 1, skillLevel);
			local dix = obj.sq_GetLevelData(SKILL_BallacreAttack, 2, skillLevel);
			local time = obj.sq_GetLevelData(SKILL_BallacreAttack, 3, skillLevel);
			local size = obj.sq_GetIntData(13, 0);
			local startsize = obj.sq_GetIntData(13, 0)-100;
			sq_BinaryStartWrite();
			obj.sq_WriteDword(1);
			obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(SKILL_BallacreAttack, STATE_BallacreAttack, 0, 1.0));
			obj.sq_WriteDword(time);
			obj.sq_WriteDword(dix);
			obj.sq_WriteDword(hitcount);
			obj.sq_WriteDword(size);
			obj.sq_SendCreatePassiveObjectPacket(24344, 0, 250+startsize, 1, 60);
		break;
	}
}