
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ????  ?1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?  {???????A???|?i?H???{?C

function onAttack_po_qq506807329new_atfighter_24375(obj, damager, boundingBox, isStuck) {
	if (!obj || !damager) return 0;
	local skill_int = obj.getVar("skill").get_vector(0);
	switch (skill_int) {
		case 231:
			local subType_int = obj.getVar("subType").get_vector(0);
			switch (subType_int) {
				case 1:
					if (isStuck || !damager.isObjectType(OBJECTTYPE_ACTIVE)) break;
					local xPos = obj.getXPos();
					local yPos = obj.getYPos();
					local xPos1 = sq_GetXPos(damager);
					local yPos1 = sq_GetYPos(damager);
					local direction = obj.getDirection();
					local customData = -20;
					local customData1 = -3;
					if (xPos < xPos1)
						customData = sq_Abs(xPos - xPos1) + customData;
					else
						customData = (sq_Abs(xPos - xPos1) + customData) / -1;
					if (yPos < yPos1)
						customData1 = sq_Abs(yPos - yPos1) + customData1;
					else
						customData1 = (sq_Abs(yPos - yPos1) + customData1) / -1;
					if (direction == ENUM_DIRECTION_LEFT) {
						customData = customData / -1;
						customData1 = customData1 / -1;
					}

					if (CNSquirrelAppendage.sq_IsAppendAppendage(damager, "character/atfighter/finalextremestrike/ap_finalextremestrike_move.nut"))
						CNSquirrelAppendage.sq_RemoveAppendage(damager, "character/atfighter/finalextremestrike/ap_finalextremestrike_move.nut");
					local appendage = CNSquirrelAppendage.sq_AppendAppendage(damager, obj, 231, false, "character/atfighter/finalextremestrike/ap_finalextremestrike_move.nut", true);
					appendage.sq_SetValidTime(70);
					sq_MoveToAppendage(damager, obj, obj, customData, customData1, 0, 70, true, appendage);
					break;
			}
			break;
	}
}

 

 
 
function onKeyFrameFlag_po_qq506807329new_atfighter_24375(obj, flagIndex) {
	if (!obj) return false;
	local skill_int = obj.getVar("skill").get_vector(0);
	switch (skill_int) {
		case 228:
			switch (flagIndex) {
				case 2:
				case 3:
				case 4:
				case 5:
					if (flagIndex == 3) {
						local attackInfo = sq_GetCurrentAttackInfo(obj);
						sq_SetCurrentAttackBonusRate(attackInfo, obj.getVar().get_vector(0));
					} else if (flagIndex == 5) {
						local attackInfo = sq_GetCurrentAttackInfo(obj);
						sq_SetCurrentAttacknUpForce(attackInfo, 130);
					}
					obj.resetHitObjectList();
					break;
				case 6:
					sq_SetMyShake(obj, 3, 500);
					break;
				case 7:
					local atkobj_size = obj.getVar("atkobj").size_vector();
					local atkobj = obj.getVar("atkobj");
					for (local customData = 0; customData < atkobj_size; customData += 2) {
						local customData1 = sq_GetObject(obj, atkobj.get_vector(customData), atkobj.get_vector(customData + 1));
						if (!customData1) continue;
						if (CNSquirrelAppendage.sq_IsAppendAppendage(customData1, "character/atfighter/fireworks/ap_fireworks.nut"))
							CNSquirrelAppendage.sq_RemoveAppendage(customData1, "character/atfighter/fireworks/ap_fireworks.nut");
					}
					break;
			}
			break;
		case 230:
			local subType_int = obj.getVar("subType").get_vector(0);
			switch (subType_int) {
				case 3:
					if (flagIndex == 1) sq_SetMyShake(obj, 2, 160);
					break;
			}
			break;
	}
	return true;
}

 

 
 
function onTimeEvent_po_qq506807329new_atfighter_24375(obj, timeEventIndex, timeEventCount) {
	if (!obj) return;
	local skill_int = obj.getVar("skill").get_vector(0);
	switch (skill_int) {
		case 227:
			if (timeEventIndex == 0) {
				local customArr = [ "stonea01_stone.ani", "stonea02_stone.ani", "stoneb01_stone.ani", "stoneb02_stone.ani" ];
				local randNum = sq_getRandom(0, customArr.len() - 1);
				local customData = 0;
				if (randNum > 1) customData = 1;
				local xPos = obj.getXPos() + sq_getRandom(-180, 180);
				local yPos = obj.getYPos() + sq_getRandom(-50, 50);
				while (xPos % 2 != customData) xPos += 1;
				local pooledObj =
					sq_CreateDrawOnlyObject(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atruinrain/smallstone/" + customArr[randNum], ENUM_DRAWLAYER_NORMAL, false);
				pooledObj.setCurrentPos(xPos, yPos, 600);
				obj.getVar("aniobj").push_obj_vector(pooledObj);
				if (!obj.getVar("aniobj").getBool(0)) obj.getVar("aniobj").setBool(0, true);
			}
			break;
	}
}


 
 
function destroy_po_qq506807329new_atfighter_24375(obj) {
	if (!obj) return;
	local skill_int = obj.getVar("skill").get_vector(0);
	switch (skill_int) {
		case 227:
			local subType_int = obj.getVar("subType").get_vector(0);
			if (subType_int == 1) RemoveAllAni(obj);
			break;
		case 229:
			break;
	}
}


function onDestroyObject_po_qq506807329new_atfighter_24375(obj, destroyObj) {
	if (!obj) return;
	local skill_int = obj.getVar("skill").get_vector(0);
	switch (skill_int) {
		case 231:
			local subType_int = obj.getVar("subType").get_vector(0);
			if (subType_int != 1) return;
			if (isSameObject(obj, destroyObj)) {
				local sqrChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
				if (sqrChr && sqrChr.getState() == 231 && sqrChr.sq_IsMyControlObject()) {
					local customData = null;
					local sq_var_size = sqrChr.getVar().get_obj_vector_size();
					if (sq_var_size > 0) {
						local sq_var = sqrChr.getVar();
						local customData1 = 80;
						local xPos = sqrChr.getXPos();
						local yPos = sqrChr.getYPos();
						local customData2 = 0;
						for (local customData3 = 0; customData3 < sq_var_size; customData3++) {
							local sq_var_obj = sq_var.get_obj_vector(customData3);
							if (sq_var_obj && sq_GetDistance(xPos, yPos, sq_GetXPos(sq_var_obj), sq_GetYPos(sq_var_obj), true) <= customData1 && sq_GetZPos(sq_var_obj) <= 110) {
								local activeObj = sq_GetCNRDObjectToActiveObject(sq_var_obj);
								if (!activeObj) continue;
								local customData4 = activeObj.getHp();
								if (customData4 > customData2) {
									customData2 = customData4;
									customData = sq_var_obj;
								}
							}
						}
					}
					sqrChr.sq_IntVectClear();
					sqrChr.sq_IntVectPush(6);
					if (customData != null) {
						sqrChr.sq_IntVectPush(sq_GetGroup(customData));
						sqrChr.sq_IntVectPush(sq_GetUniqueId(customData));
					}
					sqrChr.sq_AddSetStatePacket(231, STATE_PRIORITY_USER, true);
				}
			}
			break;
	}
}

 

function onChangeSkillEffect_po_qq506807329new_atfighter_24375(obj, skillIndex, reciveData) {
	if (!obj) return;
	switch (skillIndex) {
		case 231:
			break;
	}
}


 

 
function getCustomHitEffectFileName_po_qq506807329new_atfighter_24375(w6IrIe0Y1Ue8UGQQ, RaOQ67iq0HyS1rjl3f2) {
	if (!w6IrIe0Y1Ue8UGQQ) return "";
	local t7RQrTe8fkLePmwdLZV_j3 = w6IrIe0Y1Ue8UGQQ.getVar("skill").get_vector(0);
}


 



