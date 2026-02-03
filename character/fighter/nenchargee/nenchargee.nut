function checkExecutableSkill_NenChargee(obj) {
	if (!obj) return false;

	local isUse = obj.sq_IsUseSkill(SKILL_NENCHARGEE);
	if (isUse) {
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(0);
		obj.sq_IsEnterSkillLastKeyUnits(SKILL_NENCHARGEE);
		obj.sq_AddSetStatePacket(STATE_NENCHARGEE, STATE_PRIORITY_USER, true);
		return true;
	}
	return false;
}

function checkCommandEnable_NenChargee(obj) {
	return true;
}

function onSetState_NenChargee(obj, state, datas, isResetTimer) {
	local state = obj.getVar("state").get_vector(0);
	local SkilLv = sq_GetSkillLevel(obj, SKILL_NENCHARGEE);
	local Casttime = sq_GetCastTime(obj, SKILL_NENCHARGEE, SkilLv);

	if (state == 0) {
		obj.sq_StopMove();
		obj.getVar("isOk").clear_vector();
		obj.getVar("isOk").push_vector(0);
		obj.getVar("isEnd").clear_vector();
		obj.getVar("isEnd").push_vector(0);
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_NENPRISON_LOOP_BODY);
		sq_StartDrawCastGauge(obj, Casttime, true);
		obj.setTimeEvent(0, obj.sq_GetIntData(SKILL_NENCHARGEE, 0), 1, false);
		obj.setTimeEvent(1, obj.sq_GetIntData(SKILL_NENCHARGEE, 1), 1, false);
	}
	if (state == 1) {
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_NENPRISON_SHOT_BODY);

		local id = sq_GetObjectId(obj);

		local attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_NENCHARGEE, STATE_NENCHARGEE, 0, 1.0);

		obj.sq_StartWrite();
		obj.sq_WriteDword(9);
		obj.sq_WriteDword(id);
		obj.sq_WriteDword(attackBonusRate);
		obj.sq_SendCreatePassiveObjectPacket(24319, 0, 0, 0, 60);
	}
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onTimeEvent_NenChargee(obj, timeEventIndex, timeEventCount) {
	local state = obj.getVar("state").get_vector(0);
	if (state == 0) {
		if (timeEventIndex == 0) {
			obj.getVar("isOk").clear_vector();
			obj.getVar("isOk").push_vector(1);
		}
		if (timeEventIndex == 1) {
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(1);
			obj.sq_AddSetStatePacket(STATE_NENCHARGEE, STATE_PRIORITY_USER, true);
		}
	}
}



function onEndCurrentAni_NenChargee(obj) {
	//xieguangzhan_24319(obj);
	local state = obj.getVar("state").get_vector(0);
	if (state == 0) {
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(1);
		obj.sq_AddSetStatePacket(STATE_NENCHARGEE, STATE_PRIORITY_USER, true);
	}
	if (state == 1) {
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, true);
	}
}


ADDEXTRANUT <- 0