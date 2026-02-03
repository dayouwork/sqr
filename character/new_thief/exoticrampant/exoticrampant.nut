




function checkExecutableSkill_thief_exoticrampant(obj) {
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(220);
	if (isUse) {
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_IntVectPush(obj.sq_GetIntData(220, 0));
		obj.sq_IntVectPush(1);
		obj.sq_AddSetStatePacket(220, STATE_PRIORITY_USER, true);
		return true;
	}
	return false;
}




function checkCommandEnable_thief_exoticrampant(obj) {
	if (!obj) return false;
	local state = obj.sq_GetState();
	if (state == STATE_STAND) return true;
	if (state == STATE_ATTACK) {
		return obj.sq_IsCommandEnable(220);
	}
	return true;
}



function onSetState_thief_exoticrampant(obj, state, datas, isResetTimer) {
	if (!obj) return;
	obj.sq_StopMove();
	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	switch (subState) {
		case 0:
			local subState1 = obj.sq_GetVectorData(datas, 1) - 1;
			obj.getVar().clear_vector();
			obj.getVar().push_vector(subState1);
			if (obj.sq_GetVectorData(datas, 2) != -1) obj.sq_PlaySound("TF_EXOTIC_RAMPANT");
			obj.sq_SetCurrentAnimation(120);
			obj.sq_SetCurrentAttackInfo(44);
			local attackRate = obj.sq_GetBonusRateWithPassive(220, 220, 0, 1.0);
			obj.sq_SetCurrentAttackBonusRate(attackRate);
			obj.sq_AddStateLayerAnimation(-1, obj.sq_GetCustomAni(121), 0, 0);
			local ani = obj.getCurrentAnimation();
			local cdelay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = cdelay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "passiveobject/skillre/thief/animation/exoticrampant/talisman/exoticrampantattackwhite.ani", 50, 50, 0, 0, 100, 0, 1, speed, 0);
			locakonhit(obj, "passiveobject/skillre/thief/animation/exoticrampant/talisman/exoticrampantattackwhite.ani", 50, -50, 0, 0, 100, 0, 1, speed, 0);
			break;
		case 1:
			obj.sq_PlaySound("TF_DIVINGARROW_FIN");
			obj.sq_SetCurrentAnimation(122);
			obj.sq_SetCurrentAttackInfo(45);
			local attackRate = obj.sq_GetBonusRateWithPassive(220, 220, 1, 1.0);
			obj.sq_SetCurrentAttackBonusRate(attackRate);
			obj.sq_AddStateLayerAnimation(-1, obj.sq_GetCustomAni(123), 0, 0);
			local ani = obj.getCurrentAnimation();
			local cdelay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = cdelay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "passiveobject/skillre/thief/animation/exoticrampant/talisman/exoticrampantfinalattackwhite.ani", 50, 50, 0, 0, 100, 0, 1, speed, 0);
			locakonhit(obj, "passiveobject/skillre/thief/animation/exoticrampant/talisman/exoticrampantfinalattackwhite.ani", 50, -50, 0, 0, 100, 0, 1, speed, 0);
			break;
		case 2:
			obj.sq_PlaySound("R_TF_HITEND");

			obj.sq_SetCurrentAnimation(124);
			obj.sq_SetCurrentAttackInfo(46);
			local hitEndCount_int = obj.getVar("hitEndCount_int").getInt(0);
			setChrHitEndAttackBonusRate(obj, 9, 9 + hitEndCount_int, 220, 2);
			sq_CreateDrawOnlyObject(obj, "character/thief/effect/animation/excelstrikehit4effectscreenline.ani", ENUM_DRAWLAYER_CONTACT, true);
			local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
			hitEndCountDecrease(obj);
			local ani = obj.getCurrentAnimation();
			local cdelay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = cdelay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "passiveobject/skillre/thief/animation/exoticrampant/talisman/exoticrampantattackhitendwhite.ani", 50, 50, 0, 0, 100, 0, 1, speed, 0);
			locakonhit(obj, "passiveobject/skillre/thief/animation/exoticrampant/talisman/exoticrampantattackhitendwhite.ani", 50, -50, 0, 0, 100, 0, 1, speed, 0);
			break;
	}
	local delay = obj.sq_GetDelaySum();
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	local delay1 = obj.sq_GetDelaySum();
	obj.getVar("speedRate").setFloat(0, delay.tofloat() / delay1.tofloat());
	obj.getVar("speedRate").setFloat(1, delay1.tofloat() / delay.tofloat());
}


function onKeyFrameFlag_thief_exoticrampant(obj, flagIndex) {
	if (!obj) return false;
	local subState = obj.getSkillSubState();
	switch (subState) {
		case 0:
			if (flagIndex == 0 || flagIndex == 1) obj.resetHitObjectList();
			break;
		case 1:
			if (obj.sq_IsMyControlObject()) switch (flagIndex) {
					case 1:
						sq_myFlashScreen_qq506807329(obj, 0, 10, 0, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM, false);
						break;
					case 2:
						sq_myFlashScreen_qq506807329(obj, 0, 10, 0, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM, false);
						break;
				}
			break;
	}
	return true;
}



function onEndCurrentAni_thief_exoticrampant(obj) {
	if (!obj) return;
	if (!obj.sq_IsMyControlObject()) return;
	local subState = obj.getSkillSubState();
	if (subState == 0) {
		local sq_var_int = obj.getVar().get_vector(0);
		if (sq_var_int > 0) {
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(subState);
			obj.sq_IntVectPush(sq_var_int);
			obj.sq_AddSetStatePacket(220, STATE_PRIORITY_USER, true);
			return;
		}
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(subState + 1);
		obj.sq_AddSetStatePacket(220, STATE_PRIORITY_USER, true);
	}

	else if (subState == 2)
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
}




function onProcCon_thief_exoticrampant(obj) {
	if (!obj) return;
	local subState = obj.getSkillSubState();
	if (subState == 1) {
		local currentAni = sq_GetCurrentAnimation(obj);
		if (sq_IsEnd(currentAni)) {
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
			return;
		}
		local aniFrameIndex = sq_GetAnimationFrameIndex(currentAni);
		local frameNum = sq_GetAniFrameNumber(currentAni, 0);
		local hitEndCount_int = obj.getVar("hitEndCount").getInt(0);
		if (aniFrameIndex >= frameNum - 1 - 3) {
			if (obj.isMyControlObject() && hitEndCount_int > 0) {
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(subState + 1);
					obj.sq_AddSetStatePacket(220, STATE_PRIORITY_USER, true);
					return;
			}
		}
	}
}


