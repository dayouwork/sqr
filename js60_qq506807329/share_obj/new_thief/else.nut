







function onAttack_po_qq506807329new_thief_24378(obj, damager, boundingBox, isStuck) {
	if (!obj) return 0;
	local skill_int = obj.getVar("skill").get_vector(0);
	local subType_int = obj.getVar("subType").get_vector(0);
	local state_int = obj.getVar("state").get_vector(0);
	switch (skill_int) {
		case 226:
			switch (subType_int) {
				case 2:
					if (isStuck) return;
					local randomAni = sq_getRandom(0, 100) > 50 ? sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/thief/animation/livingdead/damageeffect01_03.ani")
															  : sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/thief/animation/livingdead/damageeffect02_03.ani");
					local pooledObj = sq_CreatePooledObject(randomAni, true);
					sq_SetCurrentDirection(pooledObj, obj.getDirection());
					pooledObj.setCurrentPos(damager.getXPos(), damager.getYPos(), damager.getZPos() + sq_GetCenterZPos(boundingBox));
					pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
					sq_AddObject(obj, pooledObj, OBJECTTYPE_DRAWONLY, false);
					break;
			}
			break;
		case 221:
			if (isStuck || !damager.isObjectType(OBJECTTYPE_ACTIVE)) return;
			if (sq_IsHoldable(obj, damager) && sq_IsGrabable(obj, damager) && !sq_IsFixture(damager))
				if (subType_int == 1 && obj.getVar().getBool(0) == true && !CNSquirrelAppendage.sq_IsAppendAppendage(damager, "character/new_thief/distribution/ap_distribution.nut")) {
					local parentObj = obj.getParent();
					if (parentObj) {
						local appendage = CNSquirrelAppendage.sq_AppendAppendage(damager, parentObj, 221, true, "character/new_thief/distribution/ap_distribution.nut", true);
						sq_HoldAndDelayDie(damager, parentObj, true, true, false, 0, 0, ENUM_DIRECTION_NEUTRAL, appendage);
						sq_MoveToAppendage(damager, parentObj, parentObj, 0, 0, 0, 100, true, appendage);
					}
				}
			break;
		case 222:
			if (isStuck || !damager.isObjectType(OBJECTTYPE_ACTIVE)) return;
			if (sq_IsHoldable(obj, damager) && sq_IsGrabable(obj, damager) && !sq_IsFixture(damager))
				if (subType_int == 1) {
					local parentObj = obj.getParent();
					if (parentObj) {
						local appendage = CNSquirrelAppendage.sq_GetAppendage(damager, "character/new_thief/novaremnant/ap_novaremnant.nut");
						if (appendage) {
							if (isSameObject(parentObj, appendage.getSource())) sq_MoveToAppendage(damager, parentObj, obj, obj.getVar().getInt(0), 0, 0, 30, true, appendage);
							return;
						}
						appendage = CNSquirrelAppendage.sq_AppendAppendage(damager, parentObj, 222, true, "character/new_thief/novaremnant/ap_novaremnant.nut", true);
						sq_HoldAndDelayDie(damager, parentObj, true, true, false, 0, 0, ENUM_DIRECTION_NEUTRAL, appendage);
						sq_MoveToAppendage(damager, parentObj, obj, obj.getVar().getInt(0), 0, 0, 30, true, appendage);
					}
				}
			break;
		case 225:
			if (isStuck || !damager.isObjectType(OBJECTTYPE_ACTIVE)) return;
			switch (subType_int) {
				case 2:
					if (sq_GetAnimationFrameIndex(obj.getCurrentAnimation()) >= 28 && sq_IsHoldable(obj, damager) && sq_IsGrabable(obj, damager) && !sq_IsFixture(damager) &&
						!CNSquirrelAppendage.sq_IsAppendAppendage(damager, "character/new_thief/ballacreadvent/ap_ballacreadvent.nut")) {
						local appendage = CNSquirrelAppendage.sq_AppendAppendage(damager, obj, 225, true, "character/new_thief/ballacreadvent/ap_ballacreadvent.nut", true);
						sq_AccelMoveToAppendage(damager, obj, obj, 220, -1, 160, 250, true, appendage, false);
						sq_HoldAndDelayDie(damager, obj, true, true, true, 10, 10, ENUM_DIRECTION_NEUTRAL, appendage);
					}
					break;
			}
			break;
	}
}





function onKeyFrameFlag_po_qq506807329new_thief_24378(obj, flagIndex) {
	if (!obj) return false;
	local skill_int = obj.getVar("skill").get_vector(0);
	local subType_int = obj.getVar("subType").get_vector(0);
	local state_int = obj.getVar("state").get_vector(0);
	switch (skill_int) {
		case 222:
			switch (subType_int) {
				case 1:
					switch (flagIndex) {
						case 1:
							sq_SetMyShake(obj, 25, 150);
							break;
						case 2:
							if (obj.isMyControlObject()) sq_flashScreen(obj, 40, 0, 40, 120, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
							break;
						case 3:
							if (obj.isMyControlObject()) sq_flashScreen(obj, 40, 0, 40, 120, sq_RGB(255, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
							break;
					}
					break;
				case 3:
					switch (flagIndex) {
						case 1:
							if (obj.isMyControlObject()) {
								sq_SetShake(obj, 10, 300);
								sq_flashScreen(obj, 0, 100, 0, 102, sq_RGB(211, 211, 211), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
							}
							break;
						case 2:
							if (obj.isMyControlObject()) {
								sq_flashScreen(obj, 0, 200, 100, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
							}
							break;
					}
					break;
			}
			break;
		case 225:
			switch (subType_int) {
				case 1:
					switch (flagIndex) {
						case 1:
							if (obj.isMyControlObject()) {
								sq_flashScreen(obj, 0, 210, 140, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
								sq_SetShake(obj, 8, 140);
							}
							break;
					}
					break;
				case 2:
					switch (flagIndex) {
						case 3000:
							RemoveAllAni(obj);
							RemoveAllAniEx(obj, "aniobj1");
							RemoveAllAniEx(obj, "aniobj2");
							if (obj.isMyControlObject()) {
								sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/ballacreadvent/bg/bgend_set07d02.ani", 0, -2, 0);
								sq_BinaryStartWrite();
								sq_BinaryWriteDword(225);
								sq_BinaryWriteDword(3);
								sq_BinaryWriteDword(obj.getVar().getInt(0));
								sq_SendCreatePassiveObjectPacket(obj, 24378, 0, 220, 0, 200, obj.getDirection());
							}
							break;
						case 1:
							sq_SetCurrentAttackInfoFromCustomIndex(obj, 9);
							break;
						case 2:
							RemoveAllAni(obj);
							local pooledObj = sq_AddDrawOnlyAniFromParent(obj, "passiveobject/script_sqr_nut_qq506807329/thief/animation/ballacreadvent/ballacrebeadfocus/beadfocusb_05.ani", 0, 0, 0);
							obj.getVar("aniobj").push_obj_vector(pooledObj);
							break;
						case 3:
							sq_SetMyShake(obj, 3, 40);
							break;
					}

					break;
				case 3:
					switch (flagIndex) {
						case 1:
							if (obj.isMyControlObject()) sq_flashScreen(obj, 0, 300, 600, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
							break;
					}
					break;
			}
			break;
	}
	return true;
}





function onTimeEvent_po_qq506807329new_thief_24378(obj, timeEventIndex, timeEventCount) {
	if (!obj) return false;
	local skill_int = obj.getVar("skill").get_vector(0);
	switch (skill_int) {
		case 226:
			switch (timeEventIndex) {
				case 0:
					if (obj.isMyControlObject()) obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_5, null, STATE_PRIORITY_AUTO, false, "");
					break;
				case 1:
					local pObj = obj.getMyPassiveObject(24378, 0);
					if (pObj) {
						pObj.resetHitObjectList();
					}
					break;
			}
			break;
	}
	return false;
}






function onDestroyObject_po_qq506807329new_thief_24378(obj, destroyObj) {
	if (!obj) return;
	local skill_int = obj.getVar("skill").get_vector(0);
	switch (skill_int) {
		case -1:
			break;
	}
}





function destroy_po_qq506807329new_thief_24378(obj) {
	if (!obj) return;
	local skill_int = obj.getVar("skill").get_vector(0);
	local subType_int = obj.getVar("subType").get_vector(0);
	switch (skill_int) {
		case 226:
			switch (subType_int) {
				case 1:
					local aniObj_obj = obj.getVar("aniObj").get_obj_vector(0);
					if (aniObj_obj) {
						aniObj_obj.setValid(false);
					}
					break;
			}
			break;
		case 225:
			RemoveAllAni(obj);
			RemoveAllAniEx(obj, "aniobj1");
			RemoveAllAniEx(obj, "aniobj2");

			switch (subType_int) {
				case 2:
					local sqrChr = sq_GetCNRDObjectToSQRCharacter(obj.getParent());
					if (sqrChr) {
						local pObj = sqrChr.getMyPassiveObject(25012, 0);
						if (pObj) {
							if (pObj.getState() == 10 && pObj.isMyControlObject()) pObj.sendStateOnlyPacket(3);
						}
					}
					break;
			}
			break;
		case 223:
			RemoveAllFlash(obj);
			break;
	}
}





function onChangeSkillEffect_po_qq506807329new_thief_24378(obj, skillIndex, reciveData) {
	if (!obj) return;
	local skill_int = obj.getVar("skill").get_vector(0);
	switch (skill_int) {
		case -1:
			break;
	}
}




