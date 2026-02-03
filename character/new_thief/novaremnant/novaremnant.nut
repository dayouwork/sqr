




getroottable()["thief_novaremnant_pos"] <-{};
getroottable()["thief_novaremnant_pos"] =
[

 [-138, -35, 19],
 [138, -35, 346],
 [134, 12, 203],
 [-134, 12, 162],
 [-78, -20, 19],
 [78, -20, 346],
 [68, 6, 203],
];




function checkExecutableSkill_thief_novaremnant(obj) {
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(222);
	if (isUse) {
		obj.sq_IntVectClear();
		obj.sq_IntVectPush((obj.getState() == STATE_JUMP || obj.getState() == STATE_JUMP_ATTACK) ? 0 : 1);
		obj.sq_AddSetStatePacket(222, STATE_PRIORITY_USER, true);
		return true;
	}
	return false;
}



function checkCommandEnable_thief_novaremnant(obj) {
	if (!obj) return false;
	local state = obj.sq_GetState();
	if (state == STATE_STAND) return true;
	if (state == STATE_ATTACK) {
		return obj.sq_IsCommandEnable(222);
	}
	return true;
}



function onSetState_thief_novaremnant(obj, state, datas, isResetTimer) {
	if (!obj) return;
	obj.sq_StopMove();
	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	switch (subState) {
		case 0:
		case 1:
			obj.getVar().clear_vector();
			obj.getVar("move").clear_vector();
			if (subState == 0) {
				obj.sq_ZStop();
				obj.sq_SetCurrentAnimation(128);
			} else {
				obj.sq_SetCurrentAnimation(129);
			}
			obj.sq_SetCurrentAttackInfo(47);
			local attackRate = obj.sq_GetBonusRateWithPassive(222, 222, 3, 1.0);
			obj.sq_SetCurrentAttackBonusRate(attackRate);
			if (obj.sq_IsMyControlObject()) {
				local flashScreenObj = sq_flashScreen(obj, obj.sq_GetDelaySum(), 99990, 0, 178, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
				obj.getVar("flashobj").clear_obj_vector();
				obj.getVar("flashobj").push_obj_vector(flashScreenObj);
			}
			break;
		case 2:
			obj.setCurrentAnimation(null);
			obj.setCurrentPos(obj.getVar().get_vector(4), obj.getVar().get_vector(5), 0);
			obj.setTimeEvent(0, 150, 0, false);
			break;
		case 3:
			obj.sq_SetCurrentAnimation(130);
			obj.getVar("move").setBool(0, false);
			obj.getVar("move").setBool(1, false);
			obj.getVar("move").setBool(2, false);
			obj.getVar("move").clear_vector();
			obj.getVar("move").push_vector(obj.getXPos());
			obj.getVar("move").push_vector(obj.getYPos());
			obj.getVar("move").push_vector(obj.getZPos());
			obj.getVar("move").push_vector(-200);
			obj.getVar("move").push_vector(-50);
			obj.getVar("move").push_vector(450);
			obj.getVar("move").push_vector(450);
			break;
		case 4:
			obj.setCurrentAnimation(null);
			if (obj.sq_IsMyControlObject()) {
				local direction = obj.getDirection();
				local objectManager = obj.getObjectManager();
				local xPos = objectManager.getFieldXPos(direction == ENUM_DIRECTION_LEFT ? (800 + 2 * 133) : 0, ENUM_DRAWLAYER_NORMAL);
				local yPos = objectManager.getFieldYPos(0, 0, ENUM_DRAWLAYER_NORMAL);
				local pooledObj = createPooledObjEff_qq506807329(obj, "character/thief/effect/animation/novaremnant/novaremnant_cut_scene.ani", xPos, yPos, 0, ENUM_DRAWLAYER_COVER, direction);
				obj.getVar().setObject(0, pooledObj);
			}
			break;
		case 5:
			obj.setCurrentPos(obj.getVar().get_vector(4), obj.getVar().get_vector(5), 0);
			obj.sq_SetCurrentAnimation(131);
			local pooledObj = sq_AddDrawOnlyAniFromParent(obj, "passiveobject/script_sqr_nut_qq506807329/thief/animation/novaremnant/novaremnant_line_1.ani", 450, 0, 300);
			sq_SetCustomRotate(pooledObj, sq_ToRadian(215.0));
			obj.sq_PlaySound("TF_NOVA_REMNANT_FIN");
			if (obj.sq_IsMyControlObject()) {
				obj.sq_StartWrite();
				obj.sq_WriteDword(222);
				obj.sq_WriteDword(2);
				obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(222, 222, 1, 1.0));
				sq_SendCreatePassiveObjectPacket(obj, 24378, 0, 0, 0, 0, obj.getDirection());
			}
			break;
		case 6:
			obj.sq_SetCurrentAnimation(132);
			sq_CreateDrawOnlyObject(obj, "character/thief/effect/animation/excelstrikehit4effectscreenline.ani", ENUM_DRAWLAYER_CONTACT, true);
			obj.sq_PlaySound("R_TF_HITEND");
			local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
			break;
	}
	local delay = obj.sq_GetDelaySum();
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	local delay1 = obj.sq_GetDelaySum();
	obj.getVar("speedRate").setFloat(0, delay.tofloat() / delay1.tofloat());
	obj.getVar("speedRate").setFloat(1, delay1.tofloat() / delay.tofloat());
}


function onProc_thief_novaremnant(obj) {
	if (!obj) return;
	local subState = obj.getSkillSubState();
	switch (subState) {
		case 0:
		case 1:
			if (obj.getVar().size_vector() <= 0) return;
			local sq_var = obj.getVar();
			local currentAni = sq_GetCurrentAnimation(obj);
			local currentT = sq_GetCurrentTime(currentAni) - currentAni.getDelaySum(sq_var.get_vector(0), sq_var.get_vector(1));
			local delay = currentAni.getDelaySum(sq_var.get_vector(2), sq_var.get_vector(3));
			local dstPos = sq_GetDistancePos(sq_var.get_vector(4), obj.getDirection(), sq_GetUniformVelocity(0, 2000, currentT, delay));
			sq_setCurrentAxisPos(obj, 0, dstPos);
			break;
		case 3:
			if (obj.getVar("move").size_vector() <= 0) return;
			local move = obj.getVar("move");
			local currentAni = sq_GetCurrentAnimation(obj);
			local aniFrameIndex = sq_GetAnimationFrameIndex(currentAni);
			if (aniFrameIndex <= 1) {
				if (move.getBool(0) == true) return;
				local currentT = sq_GetCurrentTime(currentAni);
				local delay = currentAni.getDelaySum(0, 1);
				local dstPos = sq_GetDistancePos(move.get_vector(0), obj.getDirection(), sq_GetUniformVelocity(0, move.get_vector(3), currentT, delay));
				local movePos = move.get_vector(1) + sq_GetUniformVelocity(0, sq_GetDistancePos(0, obj.getDirection(), move.get_vector(4)), currentT, delay);
				if (!obj.isMovablePos(dstPos, movePos)) {
					move.setBool(0, true);
					return;
				}
				sq_setCurrentAxisPos(obj, 0, dstPos);
				sq_setCurrentAxisPos(obj, 1, movePos);
			} else if (aniFrameIndex >= 2) {
				if (move.getBool(2) != true) {
					move.setBool(2, true);
					sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/novaremnant/novaremnant_jump_dust1.ani", 0, -1, 0);
				}
				if (aniFrameIndex >= 3) {
					if (move.getBool(1) != true) {
						move.set_vector(0, obj.getXPos());
						move.set_vector(1, obj.getYPos());
						move.setBool(1, true);
					}
					local currentT = sq_GetCurrentTime(currentAni) - currentAni.getDelaySum(0, 2);
					local delay = currentAni.getDelaySum(3, 4);
					local dstPos = sq_GetDistancePos(move.get_vector(0), obj.getDirection(), sq_GetUniformVelocity(0, move.get_vector(5), currentT, delay));
					local movePos1 = sq_GetUniformVelocity(0, move.get_vector(6), currentT, delay);
					sq_setCurrentAxisPos(obj, 0, dstPos);
					sq_setCurrentAxisPos(obj, 2, movePos1);
				}
			}
			break;
	}
}


function onKeyFrameFlag_thief_novaremnant(obj, flagIndex) {
	if (!obj) return false;
	local subState = obj.getSkillSubState();
	switch (subState) {
		case 0:
		case 1:
			if (flagIndex == 1) {
				local currentAni = sq_GetCurrentAnimation(obj);
				local aniFrameIndex = sq_GetAnimationFrameIndex(currentAni);
				local frameNum = sq_GetAniFrameNumber(currentAni, 0);
				obj.getVar().clear_vector();
				obj.getVar().push_vector(0);
				obj.getVar().push_vector(aniFrameIndex - 1);
				obj.getVar().push_vector(aniFrameIndex);
				obj.getVar().push_vector(frameNum - 1);
				obj.getVar().push_vector(obj.getXPos());
				obj.getVar().push_vector(obj.getYPos());
			}
			break;
		case 6:
			switch (flagIndex) {
				case 4000:
					local customData = 150;
					local customData1 = 40;
					local customData2 = 150;
					local xPos = obj.getXPos();
					local yPos = obj.getYPos();
					local dstPos = sq_GetDistancePos(xPos, obj.getDirection(), -90);
					local customData3 = yPos - 35;
					local objectManager = obj.getObjectManager();
					for (local objectNumber = 0; objectNumber < objectManager.getCollisionObjectNumber(); objectNumber++) {
						local object = objectManager.getCollisionObject(objectNumber);
						if (object && object.isObjectType(OBJECTTYPE_ACTIVE) && obj.isEnemy(object) && object.isInDamagableState(obj) && sq_IsHoldable(obj, object) && sq_IsGrabable(obj, object) &&
							!sq_IsFixture(object) && sq_Abs(xPos - object.getXPos()) < customData && sq_Abs(yPos - object.getYPos()) < customData1 && object.getZPos() < customData2) {
							local activeObj = sq_GetCNRDObjectToActiveObject(object);
							if (activeObj) {
								if (!CNSquirrelAppendage.sq_IsAppendAppendage(activeObj, "character/new_thief/novaremnant/ap_novaremnant_hitend.nut")) {
									local appendage = CNSquirrelAppendage.sq_AppendAppendage(activeObj, obj, 222, true, "character/new_thief/novaremnant/ap_novaremnant_hitend.nut", true);
									sq_HoldAndDelayDie(activeObj, obj, true, true, false, 0, 0, ENUM_DIRECTION_NEUTRAL, appendage);

									sq_MoveToNearMovablePos(activeObj, dstPos, customData3, 50, xPos, yPos, 50, 100, -1, 5);
								}
							}
						}
					}
					break;
				case 1:
					if (obj.sq_IsMyControlObject()) {
						obj.sq_StartWrite();
						obj.sq_WriteDword(222);
						obj.sq_WriteDword(3);
						sq_SendCreatePassiveObjectPacket(obj, 24378, 0, 120, 0, 0, obj.getDirection());
					}
					break;
			}
			break;
	}
	return true;
}



function onEndCurrentAni_thief_novaremnant(obj) {
	if (!obj) return;
	if (!obj.sq_IsMyControlObject()) return;
	local subState = obj.getSkillSubState();
	switch (subState) {
		case 0:
		case 1:
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(2);
			obj.sq_AddSetStatePacket(222, STATE_PRIORITY_USER, true);
			break;
		case 3:
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(subState + 1);
			obj.sq_AddSetStatePacket(222, STATE_PRIORITY_USER, true);
			break;
		case 5:
		case 6:
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
			break;
	}
}


function getScrollBasisPos_thief_novaremnant(obj) {
	if (!obj) return;
	if (!obj.isMyControlObject()) return false;
	local subState = obj.getSkillSubState();
	if (subState <= 4 && obj.getVar().size_vector() > 0) {
		obj.sq_SetCameraScrollPosition(obj.getVar().get_vector(4), obj.getVar().get_vector(5), 0);
		return true;
	}
	return false;
}



function onProcCon_thief_novaremnant(obj) {
	if (!obj) return;
	local subState = obj.getSkillSubState();
	switch (subState) {
		case 4:
			local sq_var_obj = obj.getVar().getObject(0);
			if (!sq_var_obj || sq_IsEnd(sq_GetCurrentAnimation(sq_var_obj))) {
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(5);
				obj.sq_AddSetStatePacket(222, STATE_PRIORITY_USER, true);
			}
			break;
		case 5:
			local hitEndCount_int = obj.getVar("hitEndCount").getInt(0);
			local currentAni = sq_GetCurrentAnimation(obj);
			local aniFrameIndex = sq_GetAnimationFrameIndex(currentAni);
			local frameNum = sq_GetAniFrameNumber(currentAni, 0);
			if (obj.isMyControlObject() && hitEndCount_int > 0 && aniFrameIndex>=frameNum-1-1) {
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(6);
					obj.sq_AddSetStatePacket(222, STATE_PRIORITY_USER, true);
					return;
			}
			break;
	}
}



function onTimeEvent_thief_novaremnant(obj, timeEventIndex, timeEventCount) {
	if (!obj) return false;
	if (timeEventIndex == 0) {
		if (obj.sq_IsMyControlObject()) {
			if (timeEventCount > 7) {
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(3);
				obj.sq_AddSetStatePacket(222, STATE_PRIORITY_USER, true);
				return true;
			}
			local customData = ::thief_novaremnant_pos[(timeEventCount - 1) % 7];

			obj.sq_StartWrite();
			obj.sq_WriteDword(222);
			obj.sq_WriteDword(1);
			obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(222, 222, 0, 1.0));
			obj.sq_WriteFloat(customData[2].tofloat());
			obj.sq_WriteDword(customData[0] > 0 ? -70 : 70);
			sq_SendCreatePassiveObjectPacket(obj, 24378, 0, customData[0], customData[1], 0, sq_GetOppositeDirection(obj.getDirection()));
		}
	}
	return false;
}


function onEndState_thief_novaremnant(obj, new_state) {
	if (!obj) return;
	if (new_state != 222) {
		RemoveAllFlash(obj);
		if (obj.sq_IsMyControlObject()) sq_flashScreen(obj, 0, 0, 150, 178, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
	}
}



