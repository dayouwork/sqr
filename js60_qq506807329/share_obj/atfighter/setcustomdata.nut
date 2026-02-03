
 
function setCustomData_po_qq506807329new_atfighter_24375(obj, reciveData) {
	if (!obj) return;
	local readData = reciveData.readDword();
	obj.getVar("skill").clear_vector();
	obj.getVar("skill").push_vector(readData);
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	switch (readData) {
		case 220:
			local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atspiralemperorslap/spiralemperorslap_boom_explosion.ani");
			obj.setCurrentAnimation(ani);
			local attackInfo = sq_GetCustomAttackInfo(obj, 0);
			sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
			sq_SetCurrentAttackInfo(obj, attackInfo);
			local level = sq_GetSkillLevel(pChrOBJ, 220);
			local size = pChrOBJ.sq_GetIntData(220, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 5, 300);
			if (obj.isMyControlObject()) sq_flashScreen(obj, 0, 120, 320, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			break;
			if (!obj) return;
			local readData1 = reciveData.readDword();
			obj.getVar("skill").clear_vector();
			obj.getVar("skill").push_vector(readData1);
		case 67:
			local attackInfo1 = sq_GetCustomAttackInfo(obj, 0);
			local readData3 = reciveData.readDword();
			local readData4 = reciveData.readDword();
			local readData5 = reciveData.readDword();
			local readData6 = reciveData.readDword();
			sq_moveWithParent(obj.getParent(), obj);
			if (obj.isMyControlObject()) {
				obj.getVar("bonus").clear_vector();
				obj.getVar("bonus").push_vector(readData3);
				obj.getVar("bonus").push_vector(readData4);
				obj.getVar("bonus").push_vector(readData5);
				obj.getVar("bonus").push_vector(readData6);
				obj.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
			}
			break;
		case 223:
			local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atdropfire/atdropfire_boom_06.ani");
			obj.setCurrentAnimation(ani);
			local attackInfo = sq_GetCustomAttackInfo(obj, 1);
			sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
			sq_SetCurrentAttackInfo(obj, attackInfo);
			local level = sq_GetSkillLevel(pChrOBJ, 223);
			local size = pChrOBJ.sq_GetIntData(223, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			Common_Image_Als(obj,"passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atdropfire/atdropfire_shockwave.ani", 0, -1, 0, 0, size, 0, 1.0);
			sq_SetMyShake(obj, 15, 180);
			if (obj.isMyControlObject()) sq_flashScreen(obj, 0, 60, 120, 178, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			break;
		case 226:
			local customData = 0.72;
			local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atchaindrive/finish_dust1.ani");
			ani.setImageRateFromOriginal(customData, customData);
			ani.setAutoLayerWorkAnimationAddSizeRate(customData);
			sq_SetAttackBoundingBoxSizeRate(ani, customData, customData, customData);
			obj.setCurrentAnimation(ani);
			local attackInfo = sq_GetCustomAttackInfo(obj, 2);
			sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
			sq_SetCurrentAttackInfo(obj, attackInfo);
			sq_CreateParticle("passiveobject/script_sqr_nut_qq506807329/atfighter/particle/atchaindriveexplosion.ptl", obj, 0, 0, 10, true, 5, 0, 5);
			local pooledObj = sq_CreateDrawOnlyObject(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atchaindrive/finish_shock1.ani", ENUM_DRAWLAYER_BOTTOM, true);
			local currentAni = pooledObj.getCurrentAnimation();
			currentAni.setImageRateFromOriginal(customData, customData);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(customData);
			break;
		case 227:
			local readData7 = reciveData.readDword();
			obj.getVar("subType").clear_vector();
			obj.getVar("subType").push_vector(readData7);
			switch (readData7) {
				case 1:
					local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atruinrain/atruinrainattackbox.ani");
					obj.setCurrentAnimation(ani);
					obj.getVar().clear_vector();
					local sq_var = obj.getVar();
					for (local customData1 = 0; customData1 < 7; customData1++) sq_var.push_vector(reciveData.readDword());
					obj.getVar("count").clear_vector();
					obj.getVar("count").push_vector(0);
					obj.getVar("aniobj").clear_obj_vector();
					obj.setTimeEvent(0, 50, -1, false);

					obj.getVar().clear_timer_vector();
					obj.getVar().push_timer_vector();
					local sq_var_timer = obj.getVar().get_timer_vector(0);
					sq_var_timer.setParameter(20, -1);
					sq_var_timer.resetInstant(0);
					break;
				case 2:
					local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atruinrain/bigstone/stonec_stone.ani");
					obj.setCurrentAnimation(ani);
					local attackInfo = sq_GetCustomAttackInfo(obj, 4);
					sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
					obj.getVar().clear_vector();
					obj.getVar().push_vector(reciveData.readDword());
					sq_SetChangeStatusIntoAttackInfo(attackInfo, 0, ACTIVESTATUS_BLEEDING, reciveData.readDword(), reciveData.readDword(), reciveData.readDword(), reciveData.readDword());
					sq_SetCurrentAttackInfo(obj, attackInfo);
					obj.getVar().push_vector(obj.getZPos());
					break;
			}
			break;
		case 228:
			local chr = obj.getTopCharacter();
			if (chr) chr.getVar().setBool(0, true);
			local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atfireworks/fireworks_end_explosion.ani");

			sq_ClearAttackBox(ani);
			sq_AddAttackBox(ani, -319, 80, 0, 625, 200, 237);
			obj.setCurrentAnimation(ani);
			local attackInfo = sq_GetCustomAttackInfo(obj, 6);
			sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
			sq_SetCurrentAttackInfo(obj, attackInfo);
			obj.getVar().clear_vector();
			obj.getVar().push_vector(reciveData.readDword());

			obj.getVar("atkobj").clear_vector();
			local atkobj = obj.getVar("atkobj");
			local readData8 = reciveData.readDword();
			for (local customData1 = 0; customData1 < readData8; customData1 += 2) {
				local readData9 = reciveData.readDword();
				local readData10 = reciveData.readDword();
				local customData2 = sq_GetObject(obj, readData9, readData10);
				if (customData2) {
					local appendage = CNSquirrelAppendage.sq_GetAppendage(customData2, "character/atfighter/fireworks/ap_fireworks.nut");
					if (appendage) {
						appendage.sq_var.clear_obj_vector();
						appendage.sq_var.push_obj_vector(obj);

						local customData3 = appendage.getTimer();
						customData3.Reset();
						customData3.Start(10000, 0);
						appendage.getVar("state").clear_vector();
						appendage.getVar("state").push_vector(2);
					}
				}
				atkobj.push_vector(readData9);
				atkobj.push_vector(readData10);
			}
			sq_SetMyShake(obj, 5, 300);
			break;
		case 229:
			local readData7 = reciveData.readDword();
			obj.getVar("subType").clear_vector();
			obj.getVar("subType").push_vector(readData7);
			switch (readData7) {
				case 1:
					local attackInfo = sq_GetCustomAttackInfo(obj, 7);
					sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
					sq_SetCurrentAttackInfo(obj, attackInfo);
					obj.getVar().clear_vector();
					obj.getVar().push_vector(0);
					obj.getVar().push_vector(reciveData.readDword());
					obj.getVar().push_vector(reciveData.readDword());
					obj.getVar().push_vector(reciveData.readDword());
					obj.getVar("atkobj").clear_obj_vector();
					local chr = obj.getTopCharacter();
					if (chr) {
						local readData8 = chr.getVar("atkobj").get_obj_vector_size();
						local atkobj1 = chr.getVar("atkobj");
						local atkobj = obj.getVar("atkobj");
						for (local customData1 = 0; customData1 < readData8; customData1++) {
							local customData2 = sq_GetCNRDObjectToActiveObject(atkobj1.get_obj_vector(customData1));
							if (customData2) {
								if (!customData2.isDead()) {
									if (obj.isMyControlObject()) sq_SendHitObjectPacket(obj, customData2, 0, 0, 0);
									sq_AddHitObject(obj, customData2);
								}
								atkobj.push_obj_vector(customData2);
							}
						}
					}
					local sq_var_particleCreater =
						obj.getVar().GetparticleCreaterMap("atcyclonecrashgroundcrashloop", "passiveobject/script_sqr_nut_qq506807329/atfighter/particle/atcyclonecrashgroundcrashloop.ptl", obj);
					sq_var_particleCreater.Restart(0);
					sq_var_particleCreater.SetPos(obj.getXPos(), obj.getYPos(), obj.getZPos() + 15);
					sq_AddParticleObject(obj, sq_var_particleCreater);
					if (obj.isMyControlObject()) obj.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
					break;
				case 2:
					local customData = 0.82;
					local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atcyclonecrash/grabcannonexplosion/grabcannonhit_02.ani");
					ani.setImageRateFromOriginal(customData, customData);
					ani.setAutoLayerWorkAnimationAddSizeRate(customData);
					sq_SetAttackBoundingBoxSizeRate(ani, customData, customData, customData);
					obj.setCurrentAnimation(ani);
					local attackInfo = sq_GetCustomAttackInfo(obj, 10);
					sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
					sq_SetCurrentAttackInfo(obj, attackInfo);
					sq_SetMyShake(obj, 6, 300);
					if (obj.isMyControlObject()) sq_flashScreen(obj, 0, 80, 0, 178, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
					break;
			}
			break;
		case 230:
			local readData7 = reciveData.readDword();
			obj.getVar("subType").clear_vector();
			obj.getVar("subType").push_vector(readData7);
			switch (readData7) {
				case 1:
					sq_SetCurrentAttackInfoFromCustomIndex(obj, 11);
					if (obj.isMyControlObject()) obj.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
					break;
				case 2:
					local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/chainbrake/nnfinish_ready_eff.ani");
					obj.setCurrentAnimation(ani);
					local attackInfo = sq_GetCustomAttackInfo(obj, 13);
					sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
					sq_SetCurrentAttackInfo(obj, attackInfo);
					break;
				case 3:
					local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/chainbrake/finishefftop_02.ani");
					obj.setCurrentAnimation(ani);
					local attackInfo = sq_GetCustomAttackInfo(obj, 12);
					sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
					sq_SetCurrentAttackInfo(obj, attackInfo);
					sq_CreateDrawOnlyObject(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/chainbrake/finisheffbot_03.ani", ENUM_DRAWLAYER_BOTTOM, true);
					sq_SetMyShake(obj, 5, 160);
					if (obj.isMyControlObject()) sq_flashScreen(obj, 40, 160, 400, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
					if (reciveData.readBool()) {
						local objectManager = obj.getObjectManager();
						local objectNumber = objectManager.getCollisionObjectNumber();
						for (local customData1 = 0; customData1 < objectNumber; customData1++) {
							local object = objectManager.getCollisionObject(customData1);
							if (object && obj.isEnemy(object) && object.isInDamagableState(obj) && object.isObjectType(OBJECTTYPE_ACTIVE) && sq_IsHoldable(obj, object) && sq_IsGrabable(obj, object) &&
								!sq_IsFixture(object)) {
								sq_AddHitObject(obj, object);
							}
						}
					}
					break;
			}
			break;
		case 231:
			local readData7 = reciveData.readDword();
			obj.getVar("subType").clear_vector();
			obj.getVar("subType").push_vector(readData7);
			switch (readData7) {
				case 1:
					local attackInfo = sq_GetCustomAttackInfo(obj, 14);
					sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
					obj.getVar("state").clear_vector();
					obj.getVar("state").push_vector(2);
					obj.getVar("speed").clear_vector();
					obj.getVar("speed").push_vector(reciveData.readDword());
					if (obj.isMyControlObject()) {
						local pIntVec = sq_GetGlobalIntVector();
						sq_IntVectorClear(pIntVec);
						sq_IntVectorPush(pIntVec, 2);
						obj.addSetStatePacket(10, pIntVec, STATE_PRIORITY_AUTO, false, "");
					}
					break;
				case 2:
					local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/finalextremestrike/e1_blueline.ani");
					obj.setCurrentAnimation(ani);
					local attackInfo = sq_GetCustomAttackInfo(obj, 15);
					sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
					sq_SetCurrentAttackInfo(obj, attackInfo);
					sq_SetMyShake(obj, 15, 500);

					if (obj.isMyControlObject()) {
						sq_flashScreen(obj, 0, 200, 100, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
						local pooledObj1 = sq_AddDrawOnlyAniFromParent(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/finalextremestrike/worda_normal1.ani", 0, 0, 190);
						local pooledObj2 = sq_AddDrawOnlyAniFromParent(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/finalextremestrike/wordb_normal1.ani", 0, 0, 220);
						sq_SetCurrentDirection(pooledObj1, ENUM_DIRECTION_RIGHT);
						sq_SetCurrentDirection(pooledObj2, ENUM_DIRECTION_RIGHT);
						local xPos1 = obj.getXPos();
						sq_setCurrentAxisPos(pooledObj1, 0, sq_GetDistancePos(xPos1, ENUM_DIRECTION_RIGHT, -195));
						sq_setCurrentAxisPos(pooledObj2, 0, sq_GetDistancePos(xPos1, ENUM_DIRECTION_RIGHT, 215));
					}
					break;
			}
			break;
		default:
			break;
	}
}

 
