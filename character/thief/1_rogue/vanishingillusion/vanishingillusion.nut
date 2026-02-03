

function checkExecutableSkill_vanishingillusion(obj) {
	if (!obj) return false;
	
	local isUse = obj.sq_IsUseSkill(SKILL_THIEF_VANISHINGILLUSION);
	
	if (isUse) {
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(STATE_THIEF_VANISHINGILLUSION, STATE_PRIORITY_USER, true);
		return true;
	}
	
	return false;
}




function checkCommandEnable_vanishingillusion(obj) {
	
	if (!obj) return false;
	
	return true;
}




function onSetState_vanishingillusion(obj, state, datas, isResetTimer) {
	if (!obj) return;
	
	local SubState = obj.sq_GetVectorData(datas, 0); 
	obj.setSkillSubState(SubState); 
	obj.sq_StopMove(); 
	
	switch (SubState) {
		case 0:
			obj.getVar("illusionXPos").clear_vector();
			obj.getVar("illusionYPos").clear_vector();
			obj.getVar("illusionXPos").push_vector(obj.getXPos());
			obj.getVar("illusionYPos").push_vector(obj.getYPos());
			if (obj.getZPos() > 0) {
				obj.sq_SetCurrentAnimation(CUSTOM_ANI_VANISHINGILLUSION_START_BODY_JUMP); 
			} else {
				obj.sq_SetCurrentAnimation(CUSTOM_ANI_VANISHINGILLUSION_START_BODY); 
			}
			local pAni = obj.getCurrentAnimation();
			local raw_delay = pAni.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 0.8, 0.8);
			local speed_delay = pAni.getDelaySum(false);
			local aniSpeed = raw_delay.tofloat() / speed_delay.tofloat();
			
			obj.getVar("aniSpeed").clear_vector();
			obj.getVar("aniSpeed").push_vector((aniSpeed*100.0).tointeger());
			obj.getVar("illusionType").setInt(0,0);
		break;
		case 1:
			obj.setCurrentAnimation(null);
			sq_MoveToNearMovablePos(obj, sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 350), obj.getYPos(), obj.getZPos(), obj.getXPos(), obj.getYPos(), obj.getZPos(), 20, -1, 5);
			
			local aniSpeed=obj.getVar("aniSpeed").get_vector(0);
			local lastTime=(1000.0/(aniSpeed.tofloat()/100.0)).tointeger();
			obj.setTimeEvent(1, lastTime, 1, false); 
			
			if (obj.sq_IsMyControlObject()) {
				local speedRateNew = 1.0/(aniSpeed.tofloat()/100.0);
				sq_flashScreen(obj, 10, lastTime, (300 * speedRateNew).tointeger(), 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
				
				local attackBonusRate = sq_GetBonusRateWithPassive(obj, SKILL_THIEF_VANISHINGILLUSION, STATE_THIEF_VANISHINGILLUSION, 0, 1.0);
				local rawX=obj.getVar("illusionXPos").get_vector(0);
				local rawY=obj.getVar("illusionYPos").get_vector(0);
				obj.getVar("illusionXPos").set_vector(0, 0);
				obj.getVar("illusionYPos").set_vector(0, 0);
				
				obj.sq_StartWrite();
				obj.sq_WriteDword(1);
				obj.sq_WriteDword(11);
				obj.sq_WriteDword(10);
				obj.sq_WriteDword(attackBonusRate);
				obj.sq_WriteDword(aniSpeed);
				sq_SendCreatePassiveObjectPacketPos(obj , 24346, 0, rawX , rawY , 0);
			}
		break;
		case 2:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_VANISHINGILLUSION_MOVEEND_BODY); 
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 0.8, 0.8);
			sq_MoveToNearMovablePos(obj, sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 350), obj.getYPos(), obj.getZPos(), obj.getXPos(), obj.getYPos(), obj.getZPos(), 20, -1, 5);
			
			obj.getVar("defaultCatchSet").setBool(0,false);
			obj.getVar("defaultCatch").setBool(0,false);
		break;
		case 3:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_VANISHINGILLUSION_HITENDSTART_BODY); 
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 0.8, 0.8);
			
			local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
			
			if(obj.isMyControlObject())
			{
				local speedRateNew = 1.0/(obj.getVar("aniSpeed").get_vector(0).tofloat()/100.0);
				sq_SetMyShake(obj, 8, 200);
				sq_flashScreen(obj, 70, (240 * speedRateNew).tointeger()+200, 70, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
				sq_CreateDrawOnlyObject(obj, "character/thief/effect/animation/excelstrikehit4effectscreenline.ani", ENUM_DRAWLAYER_CONTACT, true);
			}
		break;
		case 4:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_VANISHINGILLUSION_HITEND_BODY); 
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 0.8, 0.8);
			sq_MoveToNearMovablePos(obj, sq_GetDistancePos(obj.getXPos(), 1-obj.getDirection(), 700), obj.getYPos(), obj.getZPos(), obj.getXPos(), obj.getYPos(), obj.getZPos(), 20, -1, 5);
			
			obj.sq_SetCurrentAttackInfo(ATTACKINFO_VANISHINGILLUSION);
			local hitEndCount = obj.getVar("hitEndCount").getInt(0);
			setChrHitEndAttackBonusRate(obj, 9, 9 + hitEndCount, SKILL_THIEF_VANISHINGILLUSION, 1);
			hitEndCountDecrease(obj);
		break;
	}
}



function onKeyFrameFlag_vanishingillusion(obj, flagIndex) {
	if (!obj) return false;
	
	local subState = obj.getSkillSubState();
	
	switch (subState) {
		case 0:
			if (flagIndex == 1 && obj.sq_IsMyControlObject()){
				local speedRateNew = 1.0/(obj.getVar("aniSpeed").get_vector(0).tofloat()/100.0);
				sq_flashScreen(obj, (270 * speedRateNew).tointeger(), (300 * speedRateNew).tointeger(), (300 * speedRateNew).tointeger(), 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			} 
			break;
		case 2:
			switch (flagIndex) {
				case 1000:
					THals_ani(obj, "character/thief/effect/animation/vanishingillusion/moveend/moveend_front_00.ani", 0, 0, 0, 100.0, 1.0, 0, 0, 1);
					break;
				case 1001:
					THals_ani(obj, "character/thief/effect/animation/vanishingillusion/moveend/moveend_back_00.ani", 0, -1, 0, 100.0, 1.0, 0, 0, 0);
					break;
			}
			break;
		case 3:
			switch (flagIndex) {
				case 1000:
					THals_ani(obj, "character/thief/effect/animation/vanishingillusion/hitendstart/hitendstart_front_00.ani", 0, -1, 0, 100.0, 1.0, 0, 0, 0);
					break;
			}
			break;
		case 4:
			switch (flagIndex) {
				case 1000:
					THals_ani(obj, "character/thief/effect/animation/vanishingillusion/hitend/hitend_front_00.ani", 0, 0, 0, 100.0, 1.0, 0, 0, 1);
					THals_ani(obj, "character/thief/effect/animation/vanishingillusion/hitend/hitend_back_00.ani", 0, 0, 0, 100.0, 1.0, 0, 0, 1);
					THals_ani(obj, "character/thief/effect/animation/vanishingillusion/hitend/hitendslash_00.ani", 0, 0, 0, 100.0, 1.0, 0, 0, 1);
					break;
				case 1001:
					THals_ani(obj, "character/thief/effect/animation/vanishingillusion/hitend/hitendgroundsmoke_back_00.ani", 0, -1, 0, 100.0, 1.0, 0, 0, 0);
					break;
				case 1002:
					THals_ani(obj, "character/thief/effect/animation/vanishingillusion/hitend/hitendgroundsmoke_front_00.ani", 0, 0, 0, 100.0, 1.0, 0, 0, 1);
					break;
			}
			break;
	}
	return true;
}




function onTimeEvent_vanishingillusion(obj, timeEventIndex, timeEventCount) {
	if (!obj) return false;
	
	local subState = obj.getSkillSubState();
	
	if(timeEventIndex == 1 && subState ==1){
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(2);
		obj.sq_AddSetStatePacket(STATE_THIEF_VANISHINGILLUSION, STATE_PRIORITY_USER, true);
	}
}




function onEndCurrentAni_vanishingillusion(obj) {
	if (!obj) return;
	
	local subState = obj.getSkillSubState();
	switch (subState) {
	case 0:
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(1);
		obj.sq_AddSetStatePacket(STATE_THIEF_VANISHINGILLUSION, STATE_PRIORITY_USER, true);
		break;
	case 2:
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
		break;
	case 3:
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(4);
		obj.sq_AddSetStatePacket(STATE_THIEF_VANISHINGILLUSION, STATE_PRIORITY_USER, true);
		break;
	case 4:
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
		break;
	}
}




function onProcCon_vanishingillusion(obj) {
	if (!obj) return;
	
	local subState = obj.getSkillSubState();
	if (subState == 2) {
		local currentAni = sq_GetCurrentAnimation(obj);
		local aniFrameIndex = sq_GetAnimationFrameIndex(currentAni);
		local hitEndCount_int = obj.getVar("hitEndCount").getInt(0);
		if (aniFrameIndex > 5) {
			if (obj.isMyControlObject() && hitEndCount_int > 0) {
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(3);
					obj.sq_AddSetStatePacket(STATE_THIEF_VANISHINGILLUSION, STATE_PRIORITY_USER, true);
					return;
			}
		}
	}
}


function onProc_vanishingillusion(obj)
{
	if(!obj) return;

	local subState = obj.getSkillSubState();
	
	switch(subState)
	{
		case 1:
			if(obj.isMyControlObject() && obj.getVar("defaultCatch").getBool(0) && !obj.getVar("defaultCatchSet").getBool(0)){
				local illusion_type={[0]=CUSTOM_ANI_VANISHINGILLUSION_TYPEB_00,[1]=CUSTOM_ANI_VANISHINGILLUSION_TYPEA_00,[2]=CUSTOM_ANI_VANISHINGILLUSION_TYPEC_00};
				local aniSpeed=obj.getVar("aniSpeed").get_vector(0);
				local rand = obj.getVar("illusionType").getInt(0);
				obj.getVar("illusionType").setInt(0,(rand+1)%3);
				
				obj.sq_StartWrite();
				obj.sq_WriteDword(1);
				obj.sq_WriteDword(11);
				obj.sq_WriteDword(11);
				obj.sq_WriteDword(illusion_type[rand]);
				obj.sq_WriteDword(aniSpeed);
				obj.sq_SendCreatePassiveObjectPacket(24346, 0, 0, 0, 0);
				obj.getVar("defaultCatchSet").setBool(0,true);
				obj.getVar("illusionXPos").set_vector(0, obj.getXPos());
				obj.getVar("illusionYPos").set_vector(0, obj.getYPos());
			}
		break;
	}
}