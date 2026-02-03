
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ????��?1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?��{???????A???|?i?H???{?C


 
 
function setState_po_qq506807329new_atfighter_24375(obj, state, datas) {
	if (!obj) return;
	local skill_int = obj.getVar("skill").get_vector(0);
	switch (skill_int) {
		case 227:
			switch (state) {
				case 10:
					local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atruinrain/explosionb_dust.ani");
					obj.setCurrentAnimation(ani);
					local attackInfo = sq_GetCustomAttackInfo(obj, 5);
					sq_SetCurrentAttackBonusRate(attackInfo, obj.getVar().get_vector(0));
					sq_SetCurrentAttackInfo(obj, attackInfo);
					sq_CreateDrawOnlyObject(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atruinrain/stonewreckagefloor_crack.ani", ENUM_DRAWLAYER_BOTTOM, true);
					sq_CreateDrawOnlyObject(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atruinrain/explosionbground_shock.ani", ENUM_DRAWLAYER_BOTTOM, true);
					sq_AddDrawOnlyAniFromParent(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atruinrain/stonewreckagefront_stone.ani", 0, -1, 0);
					sq_CreateParticle("passiveobject/script_sqr_nut_qq506807329/atfighter/particle/atruinrainbigstone.ptl", obj, 0, 0, 40, true, 1, 0, 1);
					sq_SetMyShake(obj, 20, 200);
					obj.sq_PlaySound("RUINRAIN_ROCK");
					break;
			}
			break;
		case 67:
			if (state == 10) {
				local ani1 = sq_CreateAnimation("", "passiveobject/chang_qing_skill/atfighter/animation/atspiralgaleforce/forcel_loop_09.ani");
				obj.setCurrentAnimation(ani1);
				local bonus_int = obj.getVar("bonus").get_vector(0);
				local attackInfo1 = sq_GetCustomAttackInfo(obj, 0);
				sq_SetCurrentAttackBonusRate(attackInfo1, bonus_int);
				sq_SetCurrentAttackInfo(obj, attackInfo1);
			} else if (state == 11) {
				local ani1 = sq_CreateAnimation("", "passiveobject/chang_qing_skill/atfighter/animation/atspiralgaleforce/forcel_loop_09.ani");
				obj.setCurrentAnimation(ani1);
				local bonus_int = obj.getVar("bonus").get_vector(0);
				local attackInfo1 = sq_GetCustomAttackInfo(obj, 0);
				sq_SetCurrentAttackBonusRate(attackInfo1, bonus_int);
				sq_SetCurrentAttackInfo(obj, attackInfo1);
			} else if (state == 12) {
				local ani1 = sq_CreateAnimation("", "passiveobject/chang_qing_skill/atfighter/animation/atspiralgaleforce/forcel_loop_09.ani");
				obj.setCurrentAnimation(ani1);
				local bonus_int = obj.getVar("bonus").get_vector(1);
				local attackInfo1 = sq_GetCustomAttackInfo(obj, 0);
				sq_SetCurrentAttackBonusRate(attackInfo1, bonus_int);
				sq_SetCurrentAttackInfo(obj, attackInfo1);
			} else if (state == 13) {
				local ani1 = sq_CreateAnimation("", "passiveobject/chang_qing_skill/atfighter/animation/atspiralgaleforce/forcel_loop_09.ani");
				obj.setCurrentAnimation(ani1);
				local bonus_int = obj.getVar("bonus").get_vector(2);
				local attackInfo1 = sq_GetCustomAttackInfo(obj, 0);
				sq_SetCurrentAttackBonusRate(attackInfo1, bonus_int);
				sq_SetCurrentAttackInfo(obj, attackInfo1);
			}
			break;
		case 229:
			local xPos = obj.getXPos();
			local yPos = obj.getYPos();
			local zPos = obj.getZPos();
			switch (state) {
				case 10:
					onSetAllApObjPos_atfighter_cyclonecrash(obj, true, 0, 0, 50, 0, true, 180.0, true, obj.getDirection());
					local customData = 0.6727272727;
					local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atcyclonecrash/groundcrash/groundcrash_front_05.ani");
					ani.setImageRateFromOriginal(customData, customData);
					ani.setAutoLayerWorkAnimationAddSizeRate(customData);
					obj.setCurrentAnimation(ani);
					CreateAniRate(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atcyclonecrash/groundcrash/groundcrashfronteffect_front_08.ani", ENUM_DRAWLAYER_NORMAL, xPos, yPos,
						zPos, false, false);
					CreateAniRate(
						obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atcyclonecrash/groundcrash/groundcrash_bottom_01.ani", ENUM_DRAWLAYER_BOTTOM, xPos, yPos, zPos, 0.55, false);
					sq_SetMyShake(obj, 8, 500);
					if (obj.isMyControlObject()) sq_flashScreen(obj, 0, 80, 80, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
					break;
				case 11:
					local customData = 0.6851851852;
					local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atcyclonecrash/groundcrash/groundcrashloop_front_01.ani");
					ani.setImageRateFromOriginal(customData, customData);
					ani.setAutoLayerWorkAnimationAddSizeRate(customData);
					obj.setCurrentAnimation(ani);
					CreateAniRate(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atcyclonecrash/groundcrash/groundcrashloop_bottom_01.ani", ENUM_DRAWLAYER_BOTTOM, xPos, yPos, zPos,
						0.55, false);
					CreateAniRate(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atcyclonecrash/groundcrash/groundcrashloop_back_02.ani", ENUM_DRAWLAYER_NORMAL, xPos, yPos - 2,
						zPos, customData, false);
					CreateAniRate(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atcyclonecrash/groundcrash/groundcrashloopsmoke_front_01.ani", ENUM_DRAWLAYER_NORMAL, xPos, yPos,
						zPos, 0.65, false);
					local attackInfo = sq_GetCustomAttackInfo(obj, 8);
					sq_SetCurrentAttackBonusRate(attackInfo, obj.getVar().get_vector(2));
					sq_SetCurrentAttackInfo(obj, attackInfo);
					local sq_var_int = obj.getVar().get_vector(1);
					local delay = ani.getDelaySum(false);
					obj.getVar().clear_timer_vector();
					obj.getVar().push_timer_vector();
					local sq_var_timer = obj.getVar().get_timer_vector(0);
					sq_var_timer.setParameter(delay / sq_var_int, sq_var_int);
					sq_var_timer.resetInstant(0);
					sq_var_timer.setEventOnStart(true);
					break;
				case 12:
					local customData = 0.6851851852;
					local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atcyclonecrash/groundcrash/groundcrashend01_front_01.ani");
					ani.setImageRateFromOriginal(customData, customData);
					ani.setAutoLayerWorkAnimationAddSizeRate(customData);
					obj.setCurrentAnimation(ani);
					CreateAniRate(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atcyclonecrash/groundcrash/groundcrashend01_bottom_t00.ani", ENUM_DRAWLAYER_BOTTOM, xPos, yPos,
						zPos, 0.55, false);
					CreateAniRate(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atcyclonecrash/groundcrash/groundcrashend01_back_01.ani", ENUM_DRAWLAYER_NORMAL, xPos, yPos - 2,
						zPos, customData, false);
					if (obj.isMyControlObject()) sq_flashScreen(obj, ani.getDelaySum(false), 0, 0, 120, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
					break;
				case 13:
					onSetAllApObjPos_atfighter_cyclonecrash(obj, true, 0, 0, 0, 0, false, 0.0, false, 0);
					onDeleteAllApAndRestoreRotate_atfighter_cyclonecrash(obj);
					local customData = 0.74;
					local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atcyclonecrash/groundcrash/groundcrashend02_front_21.ani");
					ani.setImageRateFromOriginal(customData, customData);
					ani.setAutoLayerWorkAnimationAddSizeRate(customData);
					obj.setCurrentAnimation(ani);
					local attackInfo = sq_GetCustomAttackInfo(obj, 9);
					sq_SetCurrentAttackBonusRate(attackInfo, obj.getVar().get_vector(3));
					sq_SetCurrentAttackInfo(obj, attackInfo);
					CreateAniRate(obj, "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/atcyclonecrash/groundcrash/groundcrashend02_bottom_01.ani", ENUM_DRAWLAYER_BOTTOM, xPos, yPos,
						zPos, 0.67, false);
					sq_SetMyShake(obj, 8, 300);
					if (obj.isMyControlObject()) sq_flashScreen(obj, 0, 80, 0, 229, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
					break;
			}
			break;
		case 231:
			local subType_int = obj.getVar("subType").get_vector(0);
			switch (subType_int) {
				case 1:
					if (state != 10) break;
					local subState = sq_GetVectorData(datas, 0);
					local aniPath = "passiveobject/script_sqr_nut_qq506807329/atfighter/animation/finalextremestrike/b" + subState.tostring() + "_body.ani";
					local ani = sq_CreateAnimation("", aniPath);
					ani.setSpeedRate((obj.getVar("speed").get_vector(0)).tofloat());
					obj.setCurrentAnimation(ani);
					if (subState < 10)
						sq_SetMyShake(obj, 7, 80);
					else
						sq_SetMyShake(obj, 7, 40);
					sq_SetCurrentAttackInfoFromCustomIndex(obj, 14);
					break;
			}
			break;
	}
}

 
