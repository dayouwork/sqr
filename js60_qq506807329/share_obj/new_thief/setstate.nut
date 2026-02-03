
function setState_po_qq506807329new_thief_24378(obj, state, datas) {
	if (!obj) return;
	obj.getVar("state").clear_vector();
	obj.getVar("state").push_vector(state);
	local skill_int = obj.getVar("skill").get_vector(0);
	local subType_int = obj.getVar("subType").get_vector(0);
	switch (skill_int) {
		case 226:

			switch (subType_int) {
				case 1:
					switch (state) {
						case PASSIVEOBJ_SUB_STATE_0:
							local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/thief/Animation/LivingDead/start_LivingDead.ani");
							ani.setSpeedRate((obj.getVar().getInt(4)).tofloat());
							obj.setCurrentAnimation(ani);
							break;
						case PASSIVEOBJ_SUB_STATE_1:
							local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/thief/Animation/LivingDead/Attact1Start_LivingDead.ani");
							ani.setSpeedRate((obj.getVar().getInt(4)).tofloat());
							obj.setCurrentAnimation(ani);

							local pooledObj = sq_CreateDrawOnlyObject(obj, "passiveobject/script_sqr_nut_qq506807329/thief/animation/livingdead/loopmagiccircle.ani", ENUM_DRAWLAYER_BOTTOM, true);
							obj.getVar("aniObj").clear_obj_vector();
							obj.getVar("aniObj").push_obj_vector(pooledObj);
							sq_moveWithParent(obj, pooledObj);
							break;
						case PASSIVEOBJ_SUB_STATE_2:
							local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/thief/Animation/LivingDead/Attack1Loop_LivingDead.ani");
							ani.setSpeedRate((obj.getVar().getInt(4)).tofloat());
							obj.setCurrentAnimation(ani);
							break;
						case PASSIVEOBJ_SUB_STATE_3:
							local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/thief/Animation/LivingDead/Attack2Start_LivingDead.ani");
							ani.setSpeedRate((obj.getVar().getInt(4)).tofloat());
							obj.setCurrentAnimation(ani);
							break;
						case PASSIVEOBJ_SUB_STATE_4:
							local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/thief/Animation/LivingDead/Attack2Loop_LivingDead.ani");
							ani.setSpeedRate((obj.getVar().getInt(4)).tofloat());
							obj.setCurrentAnimation(ani);
							if (obj.isMyControlObject()) {
								sq_BinaryStartWrite();
								sq_BinaryWriteDword(SKILL_THIEF_LIVINGDEAD);
								sq_BinaryWriteDword(2);
								sq_BinaryWriteBool(obj.getVar().getBool(0));
								sq_BinaryWriteDword(obj.getVar().getInt(3));
								sq_SendCreatePassiveObjectPacket(obj, 24378, 0, 50, 0, 40, obj.getDirection());
							}
							obj.setTimeEvent(0, obj.getVar().getInt(1), 1, false);
							obj.setTimeEvent(1, obj.getVar().getInt(2), 0, false);

							break;
						case PASSIVEOBJ_SUB_STATE_5:
							obj.removeAllTimeEvent();
							local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/thief/Animation/LivingDead/End_LivingDead.ani");
							ani.setSpeedRate((obj.getVar().getInt(4)).tofloat());
							obj.setCurrentAnimation(ani);
							break;
					}
					break;
				case 2:
					switch (state) {
						case PASSIVEOBJ_SUB_STATE_0:
							local currentT = sq_GetObjectTime(obj);
							obj.getVar().setInt(0, currentT);
							obj.getVar().setInt(1, 500);
							break;
					}
					break;
			}
			break;
	}
}



