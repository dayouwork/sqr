





function checkExecutableSkill_thief_distribution(obj) {
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(221);
	if (isUse) {
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(221, STATE_PRIORITY_USER, true);
		return true;
	}
	return false;
}



function checkCommandEnable_thief_distribution(obj) {
	if (!obj) return false;
	local state = obj.sq_GetState();
	if (state == STATE_STAND) return true;
	if (state == STATE_ATTACK) {
		return obj.sq_IsCommandEnable(221);
	}
	return true;
}



function onSetState_thief_distribution(obj, state, datas, isResetTimer) {
	if (!obj) return;
	obj.sq_StopMove();
	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	switch (subState) {
		case 0:
			obj.sq_SetCurrentAnimation(125);
			break;
		case 1:
			obj.setCurrentAnimation(null);
			sq_MoveToNearMovablePos(obj, sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 200), obj.getYPos(), obj.getZPos(), obj.getXPos(), obj.getYPos(), obj.getZPos(), 200, -1, 5);
			obj.getVar().clear_vector();
			obj.getVar().push_vector(10);
			obj.setTimeEvent(0, 80, 0, false);
			if (obj.sq_IsMyControlObject()) {
				local flashScreenObj = sq_flashScreen(obj, 80, 99990, 0, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
				obj.getVar("flashobj").clear_obj_vector();
				obj.getVar("flashobj").push_obj_vector(flashScreenObj);
			}
			break;
		case 2:
			sq_MoveToNearMovablePos(obj, sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 250), obj.getYPos(), obj.getZPos(), obj.getXPos(), obj.getYPos(), obj.getZPos(), 250, -1, 5);

			obj.setDirection(sq_GetOppositeDirection(obj.getDirection()));
			obj.sq_SetCurrentAnimation(126);
			break;
		case 3:
			obj.sq_PlaySound("R_TF_HITEND");
			obj.sq_SetCurrentAnimation(127);
			sq_CreateDrawOnlyObject(obj, "character/thief/effect/animation/excelstrikehit4effectscreenline.ani", ENUM_DRAWLAYER_CONTACT, true);
			local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
			break;
	}
	local delay = obj.sq_GetDelaySum();
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	local delay1 = obj.sq_GetDelaySum();
	obj.getVar("speedRate").setFloat(0, delay.tofloat() / delay1.tofloat());
	obj.getVar("speedRate").setFloat(1, delay1.tofloat() / delay.tofloat());
	switch (subState) {
		case 0:
			CreateAniRate(obj, "character/thief/effect/animation/distribution/distribution_attacka_bg02.ani", ENUM_DRAWLAYER_NORMAL, obj.getXPos(), obj.getYPos(), obj.getZPos(), false,
				obj.getVar("speedRate").getFloat(0) * 100.0);
			CreateAniRate(obj, "character/thief/effect/animation/distribution/distribution_attacka_dust.ani", ENUM_DRAWLAYER_NORMAL, obj.getXPos(), obj.getYPos(), obj.getZPos(), false,
				obj.getVar("speedRate").getFloat(0) * 100.0);
			break;
	}
}


function onKeyFrameFlag_thief_distribution(obj, flagIndex) {
	if (!obj) return false;
	local subState = obj.getSkillSubState();
	switch (subState) {
		case 0:
			if (flagIndex == 1 && obj.sq_IsMyControlObject()) sq_myFlashScreen_qq506807329(obj, 300, 300, 300, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM, false);
			break;
		case 3:
			switch (flagIndex) {
				case 1000:
					if (obj.sq_IsMyControlObject()) {
						sq_myFlashScreen_qq506807329(obj, 0, 60, 480, 204, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM, false);

						obj.sq_StartWrite();
						obj.sq_WriteDword(221);
						obj.sq_WriteDword(2);
						obj.sq_SendCreatePassiveObjectPacket(24378, 0, 250, 0, 0);
					}
					CreateAniRate(obj, "character/thief/effect/animation/distribution/distribution_attackc_staydust.ani", ENUM_DRAWLAYER_NORMAL, obj.getXPos(), obj.getYPos(), obj.getZPos(), false,
						obj.getVar("speedRate").getFloat(0) * 100.0);
					sq_MoveToNearMovablePos(obj, sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 380), obj.getYPos(), obj.getZPos(), obj.getXPos(), obj.getYPos(), obj.getZPos(), 380, -1, 5);
					break;
				case 1001:
					CreateAniRate(obj, "character/thief/effect/animation/distribution/distribution_attackc_bg.ani", ENUM_DRAWLAYER_NORMAL, obj.getXPos(), obj.getYPos(), obj.getZPos(), false,
						obj.getVar("speedRate").getFloat(0) * 100.0);
					break;
				case 1002:
					obj.setDirection(sq_GetOppositeDirection(obj.getDirection()));
					break;
			}
			break;
	}
	return true;
}



function onEndCurrentAni_thief_distribution(obj) {
	if (!obj) return;
	if (!obj.sq_IsMyControlObject()) return;
	local subState = obj.getSkillSubState();
	if (subState != 0)
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	else {
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(subState + 1);
		obj.sq_AddSetStatePacket(221, STATE_PRIORITY_USER, true);
	}
}



function onProcCon_thief_distribution(obj) {
	if (!obj) return;
	local subState = obj.getSkillSubState();
	if (subState == 2) {
		local currentAni = sq_GetCurrentAnimation(obj);
		local aniFrameIndex = sq_GetAnimationFrameIndex(currentAni);
		local hitEndCount_int = obj.getVar("hitEndCount").getInt(0);
		if (aniFrameIndex > 0) {
			if (obj.isMyControlObject() && hitEndCount_int > 0) {
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(3);
					obj.sq_AddSetStatePacket(221, STATE_PRIORITY_USER, true);
					return;
			}
		}
	}
}


function onTimeEvent_thief_distribution(obj, timeEventIndex, timeEventCount) {
	if (!obj) return false;
	if (timeEventIndex == 0) {
		if (obj.sq_IsMyControlObject()) {
			if (timeEventCount > obj.getVar().get_vector(0)) {
				if (timeEventCount > obj.getVar().get_vector(0) + 3) {
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(2);
					obj.sq_AddSetStatePacket(221, STATE_PRIORITY_USER, true);
					return true;
				}
				return false;
			}

			obj.sq_StartWrite();
			obj.sq_WriteDword(221);
			obj.sq_WriteDword(1);
			obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(221, 221, 0, 1.0));
			obj.sq_WriteDword(timeEventCount == 1 ? 0 : sq_getRandom(1, 5));
			obj.sq_SendCreatePassiveObjectPacket(24378, 0, 0, 0, 0);
		}
	}
	return false;
}


function onEndState_thief_distribution(obj, new_state) {
	if (!obj) return;
	RemoveAllFlash(obj);
}


