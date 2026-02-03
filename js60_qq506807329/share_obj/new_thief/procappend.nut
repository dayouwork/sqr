 
function procAppend_po_qq506807329new_thief_24378(obj) {
	if (!obj) return;
	local skill_int = obj.getVar("skill").get_vector(0);
	local subType_int = obj.getVar("subType").get_vector(0);
	local state_int = obj.getVar("state").get_vector(0);
	switch (skill_int) {
		case 226:
			switch (subType_int) {
				case 1:
					local parentObj = obj.getParent();
					if (!parentObj) {
						if (obj.isMyControlObject()) obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_5, null, STATE_PRIORITY_AUTO, false, "");
					} else if (obj.getState() == PASSIVEOBJ_SUB_STATE_5) {
						local aniObj_obj = obj.getVar("aniObj").get_obj_vector(0);
						if (aniObj_obj) {
							local currentAni = obj.getCurrentAnimation();
							local currentT = sq_GetCurrentTime(currentAni);
							local delay = currentAni.getDelaySum(0, 14);

							local currentAni1 = aniObj_obj.getCurrentAnimation();
							local movePos = sq_GetUniformVelocity(255, 0, currentT, delay);
							currentAni1.setRGBA(255, 255, 255, movePos);
						}
					}
					break;
				case 2:
					local parentObj = obj.getParent();
					if (!parentObj) {
						if (obj.isMyControlObject()) sq_SendDestroyPacketPassiveObject(obj);
						return;
					} else {
						local state = obj.getState();
						switch (state) {
							case PASSIVEOBJ_SUB_STATE_0:
								local currentT = sq_GetObjectTime(obj) - obj.getVar().getInt(0);
								local delay = obj.getVar().getInt(1);

								local currentAni1 = obj.getCurrentAnimation();
								local movePos = sq_GetUniformVelocity(255, 0, currentT, delay);
								currentAni1.setRGBA(255, 255, 255, movePos);
								local size = sq_AniLayerListSize(currentAni1);
								for (local customData = 0; customData < size; customData++) {
									local aniLayer = sq_getAniLayerListObject(currentAni1, customData);
									if (aniLayer) aniLayer.setRGBA(255, 255, 255, movePos);
								}
								if (movePos == 0 && obj.isMyControlObject()) {
									sq_SendDestroyPacketPassiveObject(obj);
								}
								break;
							default:
								if (parentObj.getState() == PASSIVEOBJ_SUB_STATE_5 && obj.isMyControlObject()) {
									obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_0, null, STATE_PRIORITY_AUTO, false, "");
								}
								break;
						}
					}
					break;
			}
			break;

		case 223:
			switch (subType_int) {
				case 1:
					if (obj.getVar().getBool(2) != true) return;
					local parentObj1 = obj.getParent();
					if (!parentObj1) {
						if (obj.isMyControlObject()) sq_SendDestroyPacketPassiveObject(obj);
						return;
					}
					if (parentObj1.getState() == 10) {
						if (parentObj1.isCurrentAnimationIndex(22) == false) {
							local colObj = sq_GetCNRDObjectToCollisionObject(parentObj1);
							if (colObj) {
								sq_SetVelocity(colObj, 0, 0.0);
								sq_moveWithParent(obj, colObj);

								setCurrentAnimationFromCutomIndex(colObj, 22);
								sq_SetCurrentAttackInfoFromCustomIndex(colObj, 15);
								local currentAni2 = colObj.getCurrentAnimation();
								sq_Rewind(currentAni2);
								currentAni2.setSpeedRate(obj.getVar().getFloat(1));
								local attackInfo = sq_GetCurrentAttackInfo(colObj);
								sq_SetCurrentAttackBonusRate(attackInfo, obj.getVar().getInt(0));
							}
						} else {
							local currentAni2 = parentObj1.getCurrentAnimation();
							if (sq_IsEnd(currentAni2)) {
								sq_moveWithParent(obj, obj);
								if (obj.isMyControlObject()) {
									sq_GetCNRDObjectToCollisionObject(parentObj1).sendStateOnlyPacket(3);
									sq_SendDestroyPacketPassiveObject(obj);
								}
								return;
							}
							if (obj.isMyControlObject()) {
								local aniFrameIndex = sq_GetAnimationFrameIndex(currentAni2);
								if (aniFrameIndex >= 4 && obj.getVar().getBool(3) == false) {
									obj.getVar().setBool(3, true);
									sq_SetMyShake(obj, 3, 120);
									local flashScreenObj = sq_flashScreen(obj, 100, 99990, 0, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
									obj.getVar("flashobj").clear_obj_vector();
									obj.getVar("flashobj").push_obj_vector(flashScreenObj);
								} else if (aniFrameIndex >= 16 && obj.getVar().getBool(4) == false) {
									obj.getVar().setBool(4, true);
									RemoveAllFlash(obj);
									sq_SetMyShake(obj, 5, 240);
									sq_flashScreen(obj, 0, 60, 300, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
								}
							}
						}
					} else if (obj.isMyControlObject())
						sq_SendDestroyPacketPassiveObject(obj);
					break;
			}
			break;
		case 224:
			switch (subType_int) {
				case 1:
					local currentT1 = sq_GetObjectTime(obj);
					local atkobj_size = obj.getVar("atkobj").get_obj_vector_size();
					if (atkobj_size > 0) {
						if (obj.getVar().getBool(2) == false) {
							obj.getVar().setBool(2, true);
						}
						for (local customData1 = 0; customData1 < atkobj_size; customData1++) {
							local activeObj = sq_GetCNRDObjectToActiveObject(obj.getVar("atkobj").get_obj_vector(customData1));
							if (activeObj) {
								local appendage = CNSquirrelAppendage.sq_GetAppendage(activeObj, "character/new_thief/nicolasblackarachnia/ap_nicolasblackarachnia.nut");
								if (appendage) {
									local sq_var_timer = appendage.getVar().get_timer_vector(0);
									if (!sq_var_timer) {
										appendage.getVar().clear_timer_vector();
										appendage.getVar().push_timer_vector();
										sq_var_timer = appendage.getVar().get_timer_vector(0);
										sq_var_timer.setParameter(obj.getVar().getInt(1), -1);
										sq_var_timer.resetInstant(0);
									}
									if (sq_var_timer.isOnEvent(currentT1) == true && activeObj.isDead() == false) {
										sq_SendHitObjectPacket(obj, activeObj, 0, 0, sq_GetObjectHeight(activeObj) / 2);
									}
								} else {
									obj.getVar("atkobj").remove_obj_vector(activeObj);
									return;
								}
							}
						}
					} else {
						if (obj.getVar().getBool(2) == false) {
							local activeObj = sq_GetCNRDObjectToActiveObject(obj.getParent());
							if (activeObj.getState() != 8 || activeObj.getAttackIndex() != 8) {
								if (obj.isMyControlObject()) sq_SendDestroyPacketPassiveObject(obj);
							}
						} else {
							if (obj.isMyControlObject()) sq_SendDestroyPacketPassiveObject(obj);
						}
					}
					break;
			}
			break;
		case 225:
			switch (subType_int) {
				case 2:
					local currentAni2 = obj.getCurrentAnimation();
					local aniFrameIndex = sq_GetAnimationFrameIndex(currentAni2);
					if (aniFrameIndex >= 15 && aniFrameIndex < 30) {
						setRangeObjectPosEx(obj, 600, sq_GetDistancePos(0, obj.getDirection(), 220), 0, ENUM_DIRECTION_NEUTRAL, 0, 400, 300, 5);
					} else if (aniFrameIndex > 30 && aniFrameIndex < 58) {
						local sq_var_timer = obj.getVar().get_timer_vector(0);
						if (sq_var_timer.isOnEvent(sq_GetCurrentTime(currentAni2)) == true) {
							obj.resetHitObjectList();
						}
					}
					if (aniFrameIndex < 26) {
						local aniobj_obj = obj.getVar("aniobj").get_obj_vector(0);
						if (!aniobj_obj.isCurrentAnimationIndex(0)) {
							local currentAni3 = aniobj_obj.getCurrentAnimation();
							if (sq_IsEnd(currentAni3))
								setCurrentAnimationFromCutomIndex(aniobj_obj, 0);
							else if (obj.getVar("aniobj").get_obj_vector_size() < 2 && sq_GetAnimationFrameIndex(currentAni3) >= 11) {
								local pooledObj =
									sq_AddDrawOnlyAniFromParent(aniobj_obj, "passiveobject/script_sqr_nut_qq506807329/thief/animation/ballacreadvent/ballacrebeadfocus/beadfocusa_05.ani", 0, 0, 0);
								obj.getVar("aniobj").push_obj_vector(pooledObj);
							}
						} else {
							local currentAni3 = aniobj_obj.getCurrentAnimation();
							if (sq_IsEnd(currentAni3)) sq_Rewind(currentAni3);
						}
					}
					if (obj.isMyControlObject() && aniFrameIndex < 56) {
						local aniobj_obj = obj.getVar("aniobj2").get_obj_vector(0);
						if (aniobj_obj && !aniobj_obj.isCurrentAnimationIndex(0)) {
							if (sq_IsEnd(aniobj_obj.getCurrentAnimation())) setCurrentAnimationFromCutomIndex(aniobj_obj, 0);
						}
					}
					break;
			}
			break;
		default:

			if (obj.getVar("isProc").getBool(0) == true) return;
			obj.getVar("isProc").setBool(0, true);
			local parentObj1 = obj.getParent();
			if (!parentObj1.isObjectType(OBJECTTYPE_MONSTER)) return;
			local chr = obj.getTopCharacter();
			if (!chr || sq_getJob(chr) != ENUM_CHARACTERJOB_THIEF) {
				if (parentObj1.isMyControlObject()) parentObj1.sendDestroyPacket(true);
				if (obj.isMyControlObject()) sq_SendDestroyPacketPassiveObject(obj);
				return;
			}
			local zPos = obj.getZPos();
			switch (zPos) {
				case 10000 + 1111:
					if (parentObj1.getCollisionObjectIndex() == 61531)
						if (chr.isMyControlObject()) {
							sq_BinaryStartWrite();
							sq_BinaryWriteWord(1);
							sq_BinaryWriteDword(sq_GetGroup(parentObj1));
							sq_BinaryWriteDword(sq_GetUniqueId(parentObj1));
							sq_SendChangeSkillEffectPacket(chr, 224);
						}
					break;
			}
			if (obj.isMyControlObject()) sq_SendDestroyPacketPassiveObject(obj);
			break;
	}
}

 
