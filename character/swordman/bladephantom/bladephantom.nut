function checkExecutableSkill_swordman_bladephantom(obj)
{
	if(!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_SWORDMAN_BLADEPHANTOM);
	if(isUse)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(STATE_SWORDMAN_BLADEPHANTOM, STATE_PRIORITY_USER, true);
		return true;
	}
	return false;
}

function checkCommandEnable_swordman_bladephantom(obj)
{
	if(!obj) return false;
	local state = obj.sq_GetState();
	if(state == STATE_STAND)
		return true;
	if(state == STATE_ATTACK)
	{
		return obj.sq_IsCommandEnable(SKILL_SWORDMAN_BLADEPHANTOM);
	}
	return true;
}

function onSetState_swordman_bladephantom(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();
	switch(subState)
	{
		case 0:
			local ani = obj.sq_GetThrowChargeAni(0);
			obj.setCurrentAnimation(ani);
			local delay = (obj.getCurrentAnimation()).getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			sq_StartDrawCastGauge(obj, delay, true);
			obj.sq_PlaySound("SM_PHANTOMBLADE");
		break;
		case 1:
			local ani = obj.sq_GetThrowShootAni(0);
			obj.setCurrentAnimation(ani);
			if(obj.sq_IsMyControlObject())
			{
				if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/swordman/bladephantom/ap_bladephantom.nut"))
				{
					CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/swordman/bladephantom/ap_bladephantom.nut");
				}
				CNSquirrelAppendage.sq_AppendAppendage(obj, obj, SKILL_SWORDMAN_BLADEPHANTOM, true, "character/swordman/bladephantom/ap_bladephantom.nut", true);
				local skill_level = sq_GetSkillLevel(obj, SKILL_SWORDMAN_BLADEPHANTOM);
				local Px = 240;
				local yPx = 70;
				local RangePx = sq_GetLevelData(obj, SKILL_SWORDMAN_BLADEPHANTOM, 5, skill_level);
				local Rate = RangePx.tofloat() / Px.tofloat();
				local SizeRate = (Rate * 100.0).tointeger();
				local yPos = (yPx.tofloat() * Rate).tointeger();
				obj.sq_StartWrite();
				obj.sq_WriteDword(2);
				obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(SKILL_SWORDMAN_BLADEPHANTOM, STATE_SWORDMAN_BLADEPHANTOM, 2, 1.0));
				obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(SKILL_SWORDMAN_BLADEPHANTOM, STATE_SWORDMAN_BLADEPHANTOM, 3, 1.0));
				obj.sq_WriteDword(sq_GetLevelData(obj, SKILL_SWORDMAN_BLADEPHANTOM, 4, skill_level));
				obj.sq_WriteDword(RangePx);
				obj.sq_WriteDword(sq_GetLevelData(obj, SKILL_SWORDMAN_BLADEPHANTOM, 6, skill_level));
				obj.sq_WriteDword(SizeRate);
				obj.sq_WriteDword(yPos);
				obj.sq_WriteDword(sq_GetLevelData(obj, SKILL_SWORDMAN_BLADEPHANTOM, 0, skill_level));
				obj.sq_SendCreatePassiveObjectPacket(24398, 0, 0, 0, 0);
			}
		break;
	}
}

function onEndCurrentAni_swordman_bladephantom(obj)
{
	if(!obj) return;
	if(!obj.sq_IsMyControlObject()) return;
	local subState = obj.getSkillSubState();
	switch(subState)
	{
		case 0:
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1);
			obj.sq_AddSetStatePacket(STATE_SWORDMAN_BLADEPHANTOM, STATE_PRIORITY_USER, true);
			sq_EndDrawCastGauge(obj);
		break;
		case 1:
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	}
}

function onEndState_swordman_bladephantom(obj, new_state)
{
	if(!obj) return;
	if(new_state != STATE_SWORDMAN_BLADEPHANTOM)
	{
		sq_EndDrawCastGauge(obj);
	}
}