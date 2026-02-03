
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ????��?1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?��{???????A???|?i?H???{?C


 
 
function procAppend_po_qq506807329new_atfighter_24375(obj) {
	if (!obj) return;
	local skill_int = obj.getVar("skill").get_vector(0);
	switch (skill_int) {
		case 227:
			local subType_int = obj.getVar("subType").get_vector(0);
			switch (subType_int) {
				case 1:
					local sq_var_timer = obj.getVar().get_timer_vector(1);
					if (sq_var_timer) {
						local currentAni = obj.getCurrentAnimation();
						if (sq_var_timer.isOnEvent(sq_GetCurrentTime(currentAni) - currentAni.getDelaySum(1, 1)) == true) {
							obj.resetHitObjectList();
							local customData = obj.getVar("count").get_vector(0) + 1;
							obj.getVar("count").set_vector(0, customData);
							local customData1 = sq_var_timer.getEventMaxCount();
							if (!obj.getVar("count").getBool(0) && customData.tofloat() / customData1.tofloat() >= 0.8) {
								obj.getVar("count").setBool(0, true);
								obj.stopTimeEvent(0);
								if (obj.isMyControlObject()) {
									sq_BinaryStartWrite();
									sq_BinaryWriteDword(227);
									sq_BinaryWriteDword(2);
									local sq_var = obj.getVar();
									for (local customData2 = 1; customData2 < 7; customData2++) sq_BinaryWriteDword(sq_var.get_vector(customData2));
									sq_SendCreatePassiveObjectPacket(obj, 24375, 0, 0, 0, 600, obj.getDirection());
								}
							}
						}
					}
					local aniobj_size = obj.getVar("aniobj").get_obj_vector_size();
					if (obj.getVar("aniobj").getBool(0))
						if (aniobj_size > 0) {
							local aniobj = obj.getVar("aniobj");
							local sq_var_timer1 = obj.getVar().get_timer_vector(0);
							if (sq_var_timer1.isOnEvent(sq_GetObjectTime(obj)) == true) {
								for (local customData2 = 0; customData2 < aniobj_size; customData2++) {
									local aniobj_obj = aniobj.get_obj_vector(customData2);
									if (!aniobj_obj) continue;
									local currentAni = aniobj_obj.getCurrentAnimation();
									if (sq_GetAniFrameNumber(currentAni, 0) == 1)
										sq_AddDrawOnlyAniFromParent(aniobj_obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atruinrain/stonefalls_dust.ani", 0, -1, 0);
								}
							}
							for (local customData2 = 0; customData2 < aniobj_size; customData2++) {
								local aniobj_obj = aniobj.get_obj_vector(customData2);
								if (!aniobj_obj) continue;
								local currentAni = aniobj_obj.getCurrentAnimation();
								if (sq_GetAniFrameNumber(currentAni, 0) == 1) {
									local currentT = sq_GetCurrentTime(currentAni);
									local customData3 = 300;
									local customData4 = 600;
									local customData5 = 0;
									local movePos = sq_GetUniformVelocity(customData4, customData5, currentT, customData3);
									if (movePos == customData5) {
										local filePath = "";
										if (sq_GetXPos(aniobj_obj) % 2 == 0)
											filePath = "atruinrainsmallstonea.ptl";
										else
											filePath = "atruinrainsmallstoneb.ptl";
										sq_CreateParticle("passiveobject/script_sqr_nut_qq506807329/atfighter/particle/" + filePath, aniobj_obj, 0, 0, 10, false, 10, 0, 1);
										aniobj_obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atruinrain/explosiona_dust.ani"));
										local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atruinrain/explosionaground_shock.ani");
										local pooledObj = sq_CreatePooledObject(ani, true);
										sq_SetCurrentDirection(pooledObj, obj.getDirection());
										pooledObj.setCurrentPos(sq_GetXPos(aniobj_obj), sq_GetYPos(aniobj_obj), sq_GetZPos(aniobj_obj));
										pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
										sq_AddObject(obj, pooledObj, OBJECTTYPE_DRAWONLY, false);
										return;
									} else
										sq_setCurrentAxisPos(aniobj_obj, 2, movePos);
								} else {
									if (sq_IsEnd(currentAni)) aniobj_obj.setValid(false);
								}
							}
						} else if (obj.isMyControlObject())
							sq_SendDestroyPacketPassiveObject(obj);
					break;
				case 2:
					local state = obj.getState();
					switch (state) {
						case 0:
							local currentAni = obj.getCurrentAnimation();
							local currentT = sq_GetCurrentTime(currentAni);
							local customData3 = 400;
							local movePos = sq_GetUniformVelocity(obj.getVar().get_vector(1), 0, currentT, customData3);
							sq_setCurrentAxisPos(obj, 2, movePos);
							if (currentT >= customData3 && obj.isMyControlObject()) obj.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
							break;
					}
					break;
			}
			break;
		case 67:
			if (obj.getParent().getState() != 45)
				sq_SendDestroyPacketPassiveObject(obj);
			else {
				if (sq_GetCNRDObjectToCharacter(obj.getParent()).getSkillSubState() == 3 && obj.getState() == 12) obj.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, "");
			}
			break;
		case 229:
			local subType_int = obj.getVar("subType").get_vector(0);
			if (subType_int != 1) break;
			local state = obj.getState();
			switch (state) {
				case 11:
					local sq_var_timer = obj.getVar().get_timer_vector(0);
					if (sq_var_timer) {
						if (sq_var_timer.isOnEvent(sq_GetObjectTime(obj)) == true) {
							obj.getVar().set_vector(0, obj.getVar().get_vector(0) + 1);
							local sq_var_int = obj.getVar().get_vector(0);
							local movePos1 = sq_GetUniformVelocity(50, 0, sq_var_int, sq_var_timer.getEventMaxCount());
							local atkobj_size = obj.getVar("atkobj").get_obj_vector_size();
							local atkobj = obj.getVar("atkobj");
							for (local customData2 = 0; customData2 < atkobj_size; customData2++) {
								local activeObj = sq_GetCNRDObjectToActiveObject(atkobj.get_obj_vector(customData2));
								if (activeObj)
									if (!activeObj.isDead()) {
										local appendage = CNSquirrelAppendage.sq_GetAppendage(activeObj, "character/atfighter/cyclonecrash/ap_cyclonecrash.nut");
										if (appendage && appendage.isValid()) sq_MoveToAppendageForce(activeObj, obj, obj, 0, 0, movePos1 + sq_GetHeightObject(activeObj), 0, true, appendage);
										if (obj.isMyControlObject()) sq_SendHitObjectPacket(obj, activeObj, 0, 0, sq_GetHeightObject(activeObj) / -1);
										sq_SetCurrentDirection(activeObj, sq_GetOppositeDirection(sq_GetDirection(activeObj)));
									}
							}
							sq_CreateParticle("passiveobject/script_sqr_nut_qq506807329/atfighter/particle/atcyclonecrashgroundcrashloop_01.ptl", obj, 0, 0, 15, true, 10, 0, 12);
							sq_CreateParticle("passiveobject/script_sqr_nut_qq506807329/atfighter/particle/atcyclonecrashgroundcrashloop_02.ptl", obj, 0, 0, 15, true, 10, 0, 3);
						}
					}
					break;
			}
			break;
		case 230:
			local subType_int = obj.getVar("subType").get_vector(0);
			switch (subType_int) {
				case 1:
					if (!obj.isMyControlObject()) return;
					local parentObj = obj.getParent();
					if (!parentObj || parentObj.getState() != 230) sq_SendDestroyPacketPassiveObject(obj);
					break;
			}
			break;
	}
}

 
