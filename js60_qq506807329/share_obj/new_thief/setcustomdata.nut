
function setCustomData_po_qq506807329new_thief_24378(obj, reciveData) {
	if (!obj) return;
	local skill = reciveData.readDword();
	obj.getVar("skill").clear_vector();
	obj.getVar("skill").push_vector(skill);
	local subType = reciveData.readDword();
	obj.getVar("subType").clear_vector();
	obj.getVar("subType").push_vector(subType);
	switch (skill) {
		case 226:

			switch (subType) {
				case 1:
					obj.getVar().setBool(0, reciveData.readBool());
					obj.getVar().setInt(1, reciveData.readDword());
					obj.getVar().setInt(2, reciveData.readDword());
					obj.getVar().setInt(3, reciveData.readDword());
					obj.getVar().setInt(4, reciveData.readDword());
					if (obj.isMyControlObject()) obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_0, null, STATE_PRIORITY_AUTO, false, "");
					break;
				case 2:
					local readBoolData = reciveData.readBool();

					if (readBoolData) {
						local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/thief/animation/livingdead/darkmatter/newdarkmatter2_01.ani");
						obj.setCurrentAnimation(ani);
						sq_SetCurrentAttackInfoFromCustomIndex(obj, 12);
					} else {
						local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/thief/animation/livingdead/darkmatter/newdarkmatter_01.ani");
						obj.setCurrentAnimation(ani);
						sq_SetCurrentAttackInfoFromCustomIndex(obj, 11);
					}
					local attackInfo = sq_GetCurrentAttackInfo(obj);
					sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
					break;
			}
			break;

		case 221:
			switch (subType) {
				case 1:
					local readData2 = reciveData.readDword();
					local readData3 = reciveData.readDword();
					local ani = null;
					local attackInfo = null;
					if (readData3 == 0) {
						obj.getVar().setBool(0, true);
						ani = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/thief/animation/distribution/", "Distribution_AttackLoop_A01.ani");
						attackInfo = sq_GetCustomAttackInfo(obj, 0);
						sq_SetCurrentAttackBonusRate(attackInfo, readData2);
					} else {
						obj.getVar().setBool(0, false);
						local customArr = [ "A", "B", "C", "D", "E", "F" ];
						ani = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/thief/animation/distribution/", "Distribution_AttackLoop_" + customArr[readData3] + "01.ani");
						attackInfo = sq_GetCustomAttackInfo(obj, 1);
						sq_SetCurrentAttackBonusRate(attackInfo, readData2);
					}
					obj.setCurrentAnimation(ani);
					sq_SetCurrentAttackInfo(obj, attackInfo);
					break;
				case 2:
					local ani = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/thief/animation/distribution/", "Distribution_AttackC_MoveHit.ani");
					obj.setCurrentAnimation(ani);

					local attackInfo = sq_GetCustomAttackInfo(obj, 2);
					sq_SetCurrentAttackInfo(obj, attackInfo);

					local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
					local hitEndCount_int = parentChr.getVar("hitEndCount").getInt(0);
					setHitEndAttackBonusRate(obj, 9, 9 + hitEndCount_int, 221, 1);
					hitEndCountDecrease(parentChr);

					break;
			}
			break;
		case 222:
			switch (subType) {
				case 1:
					local attackInfo = sq_GetCustomAttackInfo(obj, 3);
					sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
					sq_SetCurrentAttackInfo(obj, attackInfo);
					local radian = sq_ToRadian(reciveData.readFloat());
					sq_SetCustomRotate(obj, radian);
					obj.getVar().setInt(0, reciveData.readDword());
					local ani = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/thief/animation/novaremnant/", "novaremnant_att_eff.ani");
					obj.setCurrentAnimation(ani);
					local pooledObj = sq_AddDrawOnlyAniFromParent(obj, "passiveobject/script_sqr_nut_qq506807329/thief/animation/novaremnant/novaremnant_line_blade.ani", 0, -1, 0);
					local pooledObj1 = sq_AddDrawOnlyAniFromParent(obj, "passiveobject/script_sqr_nut_qq506807329/thief/animation/novaremnant/novaremnant_line_1.ani", 0, -1, 0);
					sq_SetCustomRotate(pooledObj, radian);
					sq_SetCustomRotate(pooledObj1, radian);
					break;
				case 2:
					local attackInfo = sq_GetCustomAttackInfo(obj, 4);
					sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
					sq_SetCurrentAttackInfo(obj, attackInfo);
					local ani = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/thief/animation/novaremnant/", "novaremnant_finish_boom_09.ani");
					obj.setCurrentAnimation(ani);
					if (obj.isMyControlObject()) {
						sq_SetShake(obj, 15, 240);
						sq_flashScreen(obj, 0, 80, 0, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
					}
					break;
				case 3:
					local attackInfo = sq_GetCustomAttackInfo(obj, 5);
					sq_SetCurrentAttackInfo(obj, attackInfo);

					local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
					local hitEndCount_int = parentChr.getVar("hitEndCount").getInt(0);
					setHitEndAttackBonusRate(obj, 9, 9 + hitEndCount_int, 222, 2);
					hitEndCountDecrease(parentChr);
					
					local ani = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/thief/animation/novaremnant/", "novaremnant_hitend_boom_1.ani");
					obj.setCurrentAnimation(ani);
					break;
			}
			break;
		case 223:
			switch (subType) {
				case 1:
					local parentObj = obj.getParent();
					if (parentObj) {
						obj.setMapFollowParent(parentObj);
						obj.setMapFollowType(1);
					}
					obj.getVar().setInt(0, reciveData.readDword());
					obj.getVar().setFloat(1, reciveData.readFloat());
					obj.getVar().setBool(2, true);
					obj.getVar().setBool(3, false);
					obj.getVar().setBool(4, false);
					break;
			}
			break;
		case 224:
			switch (subType) {
				case 1:
					local attackInfo = sq_GetCustomAttackInfo(obj, 6);
					sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
					sq_SetCurrentAttackInfo(obj, attackInfo);
					obj.getVar().setInt(0, reciveData.readDword());
					obj.getVar().setInt(1, reciveData.readDword());
					obj.getVar().setBool(2, false);
					break;
			}
			break;
		case 225:
			switch (subType) {
				case 1:
					local attackInfo = sq_GetCustomAttackInfo(obj, 7);
					sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
					sq_SetCurrentAttackInfo(obj, attackInfo);

					local ani = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/thief/animation/ballacreadvent/", "ballacrecast02_set08n.ani");
					obj.setCurrentAnimation(ani);
					sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/ballacreadvent/ballacrecast/ballacrecast01_set02d03.ani", 0, 0, 0);
					break;
				case 2:
					sq_AddDrawOnlyAniFromParent(obj, "passiveobject/script_sqr_nut_qq506807329/thief/animation/ballacreadvent/bigballacre01_hand.ani", 0, -1, 0);
					local pooledObj2 = sq_CreateDrawOnlyObject(obj, "passiveobject/script_sqr_nut_qq506807329/thief/animation/ballacreadvent/beadstart02_set07n.ani", ENUM_DRAWLAYER_NORMAL, false);
					pooledObj2.addCustomAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/thief/animation/ballacreadvent/beadloop_set01d.ani"));
					sq_setCurrentAxisPos(pooledObj2, 0, sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 175));
					obj.getVar("aniobj").clear_obj_vector();
					obj.getVar("aniobj").push_obj_vector(pooledObj2);
					sq_AddDrawOnlyAniFromParent(pooledObj2, "passiveobject/script_sqr_nut_qq506807329/thief/animation/ballacreadvent/beadstart01_set01d.ani", 0, 0, 0);

					local readData2 = reciveData.readDword();
					local attackInfo = sq_GetCustomAttackInfo(obj, 8);
					sq_SetCurrentAttackInfo(obj, attackInfo);
					sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(obj, 9), readData2);
					local ani = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/thief/animation/ballacreadvent/", "BigBallacre02_Finger.ani");
					obj.setCurrentAnimation(ani);
					obj.getVar().clear_timer_vector();
					obj.getVar().push_timer_vector();
					local sq_var_timer = obj.getVar().get_timer_vector(0);
					sq_var_timer.setParameter(reciveData.readDword(), -1);
					sq_var_timer.resetInstant(0);
					obj.getVar().setInt(0, reciveData.readDword());
					if (obj.isMyControlObject())
						sq_flashScreen(obj, ani.getDelaySum(0, 1), ani.getDelaySum(2, 54), ani.getDelaySum(55, 56), 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
					break;
				case 3:
					local attackInfo = sq_GetCustomAttackInfo(obj, 10);
					sq_SetCurrentAttackBonusRate(attackInfo, reciveData.readDword());
					sq_SetCurrentAttackInfo(obj, attackInfo);
					local ani = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/thief/animation/ballacreadvent/", "LastEffect_Set02D15.ani");
					obj.setCurrentAnimation(ani);
					break;
			}
			break;
	}
}


