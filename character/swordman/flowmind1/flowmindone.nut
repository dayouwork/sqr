
function onAfterSetState_swordman_flowmindone(obj, state, datas, isResetTimer)
{
	if (!obj) return;
	local ani = obj.sq_GetVectorData(datas, 0);
	switch (ani)
	{
		case 0:


		local direction = obj.sq_GetVectorData(datas, 1) == 0;
		obj.getVar().setBool(0, direction);
		obj.getVar().setBool(1, false);
		obj.getVar().setBool(2, false);
		if (direction)
		{
			obj.sq_StopMove();
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_FLOWMINDONEJUMPATTACK);
			local currentT = obj.getCurrentAnimation();
			sq_Rewind(currentT);
			local delay = obj.getXPos();
			local ZPos = obj.getZPos();
			obj.getVar().clear_vector();
			obj.getVar().push_vector(delay);
			obj.getVar().push_vector(ZPos);
			obj.getVar().push_vector((tan(sq_ToRadian(35.0)) * ZPos).tointeger());
		}

			break;
	}
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/swordman/appendage/ap_stateoflimit.nut"))
 	{
		obj.sq_SetSuperArmorUntilTime(obj, obj.sq_GetLevelData(248, 1, sq_GetSkillLevel(obj, 248))); 
 	}
}

function onEndState_swordman_flowmindone(obj, new_state)
{
	if (!obj) return;
	local datas = obj.getVar().getBool(0);
	if (datas)
	{
		local isResetTimer = obj.getVar().get_obj_vector(0);
		if (isResetTimer)
		isResetTimer.setValid(false);
	}
}

function onProc_swordman_flowmindone(obj)
{
	if (!obj)  return;
	local state = obj.getVar();
	local datas = obj.getSkillSubState();
	local isResetTimer = state.getBool(0);
	switch (datas)
	{
		case 0:
		if (isResetTimer)
		{
				local ani = obj.getCurrentAnimation();
				if (sq_GetAnimationFrameIndex(ani) < 3)
				{
					sq_setCurrentAxisPos(obj, 0, state.get_vector(0));
					sq_setCurrentAxisPos(obj, 2, state.get_vector(1));
			break;
				}
			if (state.getBool(1) != true)
			{
				state.setBool(1, true);

				sq_CreateDrawOnlyObject(obj, "character/swordman/effect/animation/flowmindone/fallstate_one_leap.ani", ENUM_DRAWLAYER_NORMAL, true);

				local direction = sq_CreateDrawOnlyObject(obj, "character/swordman/effect/animation/flowmindone/fallstate_one_start.ani", ENUM_DRAWLAYER_NORMAL, true);
				obj.getVar().clear_obj_vector();
				obj.getVar().push_obj_vector(direction);
			}
			local currentT = sq_GetCurrentTime(ani) - ani.getDelaySum(0, 1);
			local delay = ani.getDelaySum(2, 5);

			local ZPos = state.get_vector(0);
			if (ZPos != 0)
			{
				local DistancePos = sq_GetDistancePos(state.get_vector(0), obj.getDirection(), sq_GetUniformVelocity(0, state.get_vector(2), currentT, delay));
				if (obj.isMovablePos(DistancePos, obj.getYPos()))
				{
					sq_setCurrentAxisPos(obj, 0, DistancePos);
				}
			else
				state.set_vector(0, 0);
			}
			local Velocity = sq_GetUniformVelocity(state.get_vector(1), 0, currentT, delay);
			sq_setCurrentAxisPos(obj, 2, Velocity);
			local direction = obj.getVar().get_obj_vector(0);
			if (direction)
				direction.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
			if (Velocity == 0)
			{
				if (state.getBool(2) != true)
				{
					state.setBool(2, true);
				if (direction)
					direction.setValid(false);

				sq_CreateDrawOnlyObject(obj, "character/swordman/effect/animation/flowmindone/fallstate_one_end.ani", ENUM_DRAWLAYER_NORMAL, true);
				}
			if (sq_IsEnd(ani) && obj.isMyControlObject())
				obj.sq_AddSetStatePacket(STATE_SIT, STATE_PRIORITY_USER, false);
			}
		}
			break;
	}
}


function checkCommandEnable_swordman_flowmindone(obj)
{
	if(!obj) return false;

	local state = obj.sq_GetState();
	
	if(state == STATE_JUMP)
	{
		if (obj.getWeaponSubType() == 2) {
			return false;
		}
	}
	if(state == STATE_DOWN || state == STATE_DAMAGE)
	{
		return false;
	}
	
	return true;
}

function onKeyFrameFlag_swordman_flowmindone(obj, flagIndex)
{
	if(!obj) return false;
	
	local Skill_Level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
	if(Skill_Level > 0)
	{
		local WeaponType = obj.getWeaponSubType();
		if (obj.getZPos() <= 30) {
			if (WeaponType == 3) {
				if(flagIndex == 1) {
					local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
					local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 9, level);
					local Rate =1.0 + Len.tofloat() / 100.0;
					local attackBonusRate = obj.sq_GetBonusRateWithPassive(107, 62, 0, Rate);
					obj.sq_StartWrite();
					obj.sq_WriteDword(attackBonusRate);
					obj.sq_WriteDword(31);
					obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 0, 0);
				}
				if(flagIndex == 2) {
					local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
					local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 10, level);
					local Rate =1.0 + Len.tofloat() / 100.0;
					local attackBonusRate = obj.sq_GetBonusRateWithPassive(107, 62, 0, Rate);
					obj.sq_StartWrite();
					obj.sq_WriteDword(attackBonusRate);
					obj.sq_WriteDword(32);
					obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 0, 0);
					
					
					local Len1 = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 11, level);
					local Len2 = obj.sq_GetIntData(SKILL_stateofinvisiblesword, 8);
					local Len3 = Len1 * Len2;
					local Rate1 =1.0 + Len3.tofloat() / 100.0;
					local attackBonusRate1 = obj.sq_GetBonusRateWithPassive(107, 62, 0, Rate1);
					obj.sq_StartWrite();
					obj.sq_WriteDword(attackBonusRate1);
					obj.sq_WriteDword(33);
					obj.sq_SendCreatePassiveObjectPacket(24396, 0, 10, 1, 0);
				}
			}
			if (WeaponType == 2) {
				if(flagIndex == 1) {
					local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
					local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 7, level);
					local Rate =1.0 + Len.tofloat() / 100.0;
					local attackBonusRate = obj.sq_GetBonusRateWithPassive(107, 62, 0, Rate);
					obj.sq_StartWrite();
					obj.sq_WriteDword(attackBonusRate);
					obj.sq_WriteDword(36);
					//obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 100, 0);
					sq_SendCreatePassiveObjectPacketPos(obj,24396, 0, sq_GetXPos(obj), sq_GetYPos(obj), 0)
				}
			}
			if (WeaponType == 0) {
				if(flagIndex == 1) {
					local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
					local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 1, level);
					local Rate =1.0 + Len.tofloat() / 100.0;
					local attackBonusRate = obj.sq_GetBonusRateWithPassive(107, 62, 0, Rate);
					obj.sq_StartWrite();
					obj.sq_WriteDword(attackBonusRate);
					obj.sq_WriteDword(37);
					obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 0, 0);
				}
				if(flagIndex == 2) {
					local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
					local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 1, level);
					local Rate =1.0 + Len.tofloat() / 100.0;
					local attackBonusRate = obj.sq_GetBonusRateWithPassive(107, 62, 0, Rate);
					obj.sq_StartWrite();
					obj.sq_WriteDword(attackBonusRate);
					obj.sq_WriteDword(38);
					obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 0, 0);
				}
			}
		}
		else if (obj.getZPos() > 30) {
			if (WeaponType == 3) {
				if(flagIndex == 10004) {
					local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
					local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 12, level);
					local Rate =1.0 + Len.tofloat() / 100.0;
					local attackBonusRate = obj.sq_GetBonusRateWithPassive(107, 62, 0, Rate);
					obj.sq_StartWrite();
					obj.sq_WriteDword(attackBonusRate);
					obj.sq_WriteDword(34);
					obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 0, 0);
				}
				if(flagIndex == 10005) {
					local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
					local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 12, level);
					local Rate =1.0 + Len.tofloat() / 100.0;
					local attackBonusRate = obj.sq_GetBonusRateWithPassive(107, 62, 0, Rate);
					obj.sq_StartWrite();
					obj.sq_WriteDword(attackBonusRate);
					obj.sq_WriteDword(35);
					obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 0, 0);
				}
			}
			if (WeaponType == 0) {
				if(flagIndex == 10001) {
					local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
					local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 3, level);
					local Rate =1.0 + Len.tofloat() / 100.0;
					local attackBonusRate = obj.sq_GetBonusRateWithPassive(107, 62, 0, Rate);
					obj.sq_StartWrite();
					obj.sq_WriteDword(attackBonusRate);
					obj.sq_WriteDword(39);
					//obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 0, 0);
					sq_SendCreatePassiveObjectPacketPos(obj,24396, 0, sq_GetXPos(obj), sq_GetYPos(obj), sq_GetZPos(obj))
				}
				if(flagIndex == 10004) {
					local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
					local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 3, level);
					local Rate =1.0 + Len.tofloat() / 100.0;
					local attackBonusRate = obj.sq_GetBonusRateWithPassive(107, 62, 0, Rate);
					obj.sq_StartWrite();
					obj.sq_WriteDword(attackBonusRate);
					obj.sq_WriteDword(40);
					obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 0, 0);
				}
			}
		}
	}
	return true;
}
