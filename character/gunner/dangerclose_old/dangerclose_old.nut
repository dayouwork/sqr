function checkExecutableSkill_gunner_dangerclose_old(obj) {
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_GUNNER_DANGERCLOSE_OLD);
	if (isUse) {
		obj.sq_AddSetStatePacket(STATE_GUNNER_DANGERCLOSE_OLD, STATE_PRIORITY_USER, false);
		return true;
	}
	return false;
}
function checkCommandEnable_gunner_dangerclose_old(obj) {
	if (!obj) return false;
	local state = obj.sq_GetState();
	if (state == STATE_STAND) return true;
	if (state == STATE_ATTACK) {
		return obj.sq_IsCommandEnable(SKILL_GUNNER_DANGERCLOSE_OLD);
	}
	return true;
}
function onSetState_gunner_dangerclose_old(obj, state, datas, isResetTimer) {
	if (!obj) return;
	obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_GUNNER_DANGERCLOSE_OLD);

	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);

	local currentAni = sq_GetCurrentAnimation(obj);
	local delay = currentAni.getDelaySum(0, 2);
	sq_StartDrawCastGauge(obj, delay, true);
}
function onEnterFrame_gunner_dangerclose_old(obj, frameIndex) {
	if (!obj) return;
	switch (frameIndex) {
		case 3:
			if (obj.sq_IsMyControlObject()) {
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(1);
				sq_SendChangeSkillEffectPacket(obj, SKILL_GUNNER_DANGERCLOSE_OLD);
			}
			break;
	}
}
function onEndState_gunner_dangerclose_old(obj, new_state) {
	if (!obj) return;
	sq_EndDrawCastGauge(obj);
}
function onChangeSkillEffect_gunner_dangerclose_old(obj, skillIndex, reciveData) {
	if (!obj || skillIndex != SKILL_GUNNER_DANGERCLOSE_OLD) return;
	local readData = reciveData.readDword();
	switch (readData) {
		case 1:
			if (CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/gunner/dangerclose_old/ap_dangerclose_old.nut"))
				CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/gunner/dangerclose_old/ap_dangerclose_old.nut");
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, SKILL_GUNNER_DANGERCLOSE_OLD, false, "character/gunner/dangerclose_old/ap_dangerclose_old.nut", false);
			local skillLevel = sq_GetSkillLevel(obj, SKILL_GUNNER_DANGERCLOSE_OLD);
			local levelData = obj.sq_GetLevelData(SKILL_GUNNER_DANGERCLOSE_OLD, 1, skillLevel);
			appendage.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(obj), SKILL_GUNNER_DANGERCLOSE_OLD, skillLevel);
			appendage.sq_SetValidTime(levelData);
			CNSquirrelAppendage.sq_Append(appendage, obj, obj, true);
			break;
	}
}
function onEndCurrentAni_gunner_dangerclose_old(obj) {
	if (!obj) return;
	if (obj.sq_IsMyControlObject()) obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
}
