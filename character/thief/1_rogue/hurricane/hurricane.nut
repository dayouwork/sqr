
function ThiefHurricaneSlotDecrease(obj)
{
	if(!CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/thief/1_rogue/hurricane/ap_hurricane.nut"))
		return true;
	local loadSlot = obj.sq_GetSkillLoad(SKILL_THIEF_HURRICANE);
	if(loadSlot)
	{
		local remain_number = loadSlot.getRemainLoadNumber();
		if(remain_number > 0)
		{
			loadSlot.decreaseLoadCount(1);
			loadSlot.setStartCool();
			return true;
		}else{
			return false;
		}
	}
}


function onSetState_thief_hurricane(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();

	switch(subState)
	{
		case 0: //chr action start
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/thief/1_rogue/hurricane/ap_hurricane.nut")){
				local skill = sq_GetSkill(obj, SKILL_THIEF_HURRICANE);
				skill.resetCurrentCoolTime();
			}
			
			obj.sq_SetCurrentAnimation(51);  //raw chr action,not new action
			local pAni = obj.getCurrentAnimation();
			local raw_delay = pAni.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local speed_delay = pAni.getDelaySum(false);
			local aniSpeed = raw_delay.tofloat() / speed_delay.tofloat();
			
			local hitbleed_level = sq_GetSkillLevel(obj, SKILL_HITBLEED);
			local size = sq_GetIntData(obj, SKILL_THIEF_HURRICANE, 6);
			local attackGap=(sq_GetIntData(obj, SKILL_THIEF_HURRICANE, 3).tofloat() / aniSpeed).tointeger();
			local lastTime=sq_GetIntData(obj, SKILL_THIEF_HURRICANE, 0);
			local hitendRiseTime=(900.0 / aniSpeed).tointeger();
			local hitEndupForce=sq_GetLevelData(obj, SKILL_THIEF_HURRICANE, 2, sq_GetSkillLevel(obj, SKILL_THIEF_HURRICANE)).tofloat()/(hitendRiseTime.tofloat()/attackGap.tofloat());
			local bonusRate=hitbleed_level>0 ? sq_GetLevelData(obj, SKILL_HITBLEED, 1, hitbleed_level) : 100;
			
			obj.getVar("HurricaneSize").clear_vector();
			obj.getVar("HurricaneSize").push_vector(size);
			obj.getVar("hitendRiseTime").clear_vector();
			obj.getVar("hitendRiseTime").push_vector(hitendRiseTime);
			obj.getVar("hitbleedLevel").clear_vector();
			obj.getVar("hitbleedLevel").push_vector(hitbleed_level);
			obj.getVar("bonusRate").clear_vector();
			obj.getVar("bonusRate").push_vector(bonusRate);
			obj.getVar("aniSpeed").clear_vector();
			obj.getVar("aniSpeed").push_vector((aniSpeed*100.0).tointeger());
			
			if(obj.isMyControlObject())
			{
				obj.sq_StartWrite();
				obj.sq_WriteDword(1);
				obj.sq_WriteDword(4);
				obj.sq_WriteDword(hitbleed_level);
				obj.sq_WriteDword(size);
				obj.sq_WriteDword(attackGap);
				obj.sq_WriteDword(hitEndupForce.tointeger());
				obj.sq_WriteDword(lastTime);
				obj.sq_WriteDword(hitendRiseTime);
				obj.sq_WriteDword(bonusRate);
				obj.sq_WriteDword((aniSpeed*100.0).tointeger());
				obj.sq_SendCreatePassiveObjectPacket(24346, 0, 0, 0, 0);
			}
			
			obj.sq_PlaySound("R_TF_HURRICANE");
		break;
		case 1://chr action loop
			local lastTime=sq_GetIntData(obj, SKILL_THIEF_HURRICANE, 0);
			local deathhurricane_level = sq_GetSkillLevel(obj, SKILL_DEATHHURRICANE);
			local deathhurricane = sq_GetSkill(obj, SKILL_DEATHHURRICANE);

			obj.sq_SetCurrentAnimation(52); //raw chr action,not new action
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local pAni = obj.getCurrentAnimation();
			sq_ClearAttackBox(pAni); 

			obj.getVar("Clock").clear_ct_vector();
			obj.getVar("Clock").push_ct_vector();
			local loopClock = obj.getVar("Clock").get_ct_vector(0);
			loopClock.Reset();
			loopClock.Start(10000,0);
			
			if(deathhurricane_level>0 && !deathhurricane.isSealFunction()){
				local attackGap=sq_GetIntData(obj, SKILL_THIEF_HURRICANE, 3) /4;
				local knifeCount=lastTime/attackGap;
				obj.getVar("knifeCount").clear_vector();
				obj.getVar("knifeCount").push_vector(knifeCount);
				obj.setTimeEvent(0, attackGap,knifeCount, true); //knife
			}
			
			obj.setTimeEvent(1, lastTime, 1, false); //loop end
			break;
		break;
		case 2://chr action end
			obj.sq_SetCurrentAnimation(53);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
		break;
		case 3: //chr hitend action
			obj.sq_SetCurrentAnimation(52); //raw chr action,not new action
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local pAni = obj.getCurrentAnimation();
			sq_ClearAttackBox(pAni); 
			
			local size = obj.getVar("HurricaneSize").get_vector(0);
			local hitendRise=sq_GetIntData(obj, SKILL_THIEF_HURRICANE, 1);
			hitendRise=(hitendRise.tofloat()*(size.tofloat()/100.0)).tointeger();
			local hitendRiseT=obj.getVar("hitendRiseTime").get_vector(0);
			
			obj.getVar("Clock").push_ct_vector();
			local hitendClock = obj.getVar("Clock").get_ct_vector(1);
			hitendClock.Reset();
			hitendClock.Start(10000,0);
			
			obj.getVar("hitendRise").clear_vector();
			obj.getVar("hitendRise").push_vector(hitendRise);
			
			local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
			sq_CreateDrawOnlyObject(obj, "character/thief/effect/animation/excelstrikehit4effectscreenline.ani", ENUM_DRAWLAYER_CONTACT, true);
			obj.setTimeEvent(2,hitendRiseT+500, 1, false);
		break;
	}
}


function onAfterSetState_thief_hurricane(obj, state, datas, isResetTimer) {

	if (!obj) return;
	local subState = obj.getSkillSubState();
	local size = obj.getVar("HurricaneSize").get_vector(0);
	local aniSpeed = obj.getVar("aniSpeed").get_vector(0);
	local bonusRate=obj.getVar("bonusRate").get_vector(0);
	local hitbleed_level = sq_GetSkillLevel(obj, SKILL_HITBLEED);
	local deathhurricane_level = sq_GetSkillLevel(obj, SKILL_DEATHHURRICANE);

	switch (subState) {
		case 1:
			if(deathhurricane_level>0){
				THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/effect/dodgeplus1.ani", 0, 0, 0, size, aniSpeed.tofloat()/100.0, 0, 1, 0);
				THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/effect/dodgeplus2.ani", 0, 0, 0, size, aniSpeed.tofloat()/100.0, 0, 1, 0);
				THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/effect/dodgeplus3.ani", 0, 0, 0, size, aniSpeed.tofloat()/100.0, 0, 1, 0);
			}
			local range = (180.0*(sq_GetIntData(obj, SKILL_THIEF_HURRICANE, 7)/100.0)*(size.tofloat()/100.0)*(bonusRate.tofloat()/100.0)).tointeger();
			local attractPower = (sq_GetIntData(obj, SKILL_THIEF_HURRICANE, 8)*(bonusRate.tofloat()/100.0)).tointeger();
			local appendage = sq_AttractToMe(obj, range, 0, attractPower);
			obj.getVar().setAppendage(0, appendage);
		break;
		case 3:
			THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/effect/link_dust_normal.ani", 0, 0, 0, size, aniSpeed.tofloat()/100.0, 0, 1, 0);
			THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/effect/link_dodge.ani", 0, 0, 0, size, aniSpeed.tofloat()/100.0, 0, 1, 0);
			THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/effect/link_normal.ani", 0, 0, 0, size, aniSpeed.tofloat()/100.0, 0, 1, 0);
			THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/effect/link_tail_dodge_front.ani", 0, 0, 0, size, aniSpeed.tofloat()/100.0, 0, 1, 0);
			THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/effect/link_tail_dodge_back.ani", 0, 0, 0, size, aniSpeed.tofloat()/100.0, 0, 1, 0);
			
			if(hitbleed_level>0){
				local riseTime = obj.getVar("hitendRiseTime").get_vector(0);
				obj.setTimeEvent(3,riseTime*2/3, 1, false);
			}
		break;
	}
}

function onEndState_thief_hurricane(obj, new_state) {
	if (!obj) return;
	if (new_state != STATE_THIEF_HURRICANE) {
		local appendage = obj.getVar().getAppendage(0);
		if (appendage)
			appendage.setValid(false);
		removeAni(obj);
	}
}

function onProcCon_thief_hurricane(obj) {
	if (!obj) return;

	local subState = obj.getSkillSubState();
	local hitendUseT=sq_GetIntData(obj, SKILL_THIEF_HURRICANE, 5);
	local hitEndCount = obj.getVar("hitEndCount").getInt(0);

	switch (subState) {
		case 1:
			local loopClock=obj.getVar("Clock").get_ct_vector(0);
			local currentT=loopClock.Get();
			if (obj.isMyControlObject() && hitEndCount > 0 && currentT >= hitendUseT) {
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(3);
					obj.sq_AddSetStatePacket(STATE_THIEF_HURRICANE, STATE_PRIORITY_USER, true);
					obj.sq_PlaySound("R_TF_HITEND");
			}
		break;
	}
}

function onEndCurrentAni_thief_hurricane(obj)
{
	if(!obj) return;

	if(!obj.isMyControlObject())
	{
		return;
	}

	local subState = obj.getSkillSubState();
	switch(subState)
	{
		case 0:
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1);
			obj.sq_AddSetStatePacket(STATE_THIEF_HURRICANE, STATE_PRIORITY_USER, true);
		break;
		case 2:
			obj.sq_IntVectClear();
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, true);
		break;
	}
}



function onTimeEvent_thief_hurricane(obj, timeEventIndex, timeEventCount) {
	if (!obj) return false;
	
	local subState = obj.getSkillSubState();
	
	if (timeEventIndex == 0 && subState ==1) {
		local knifeCountOrder = obj.getVar("knifeCount").get_vector(0);
		obj.sq_StartWrite();
		obj.sq_WriteDword(1);
		obj.sq_WriteDword(0);
		obj.sq_WriteDword(obj.getVar("bonusRate").get_vector(0));
		obj.sq_WriteDword(knifeCountOrder);
		obj.sq_SendCreatePassiveObjectPacket(24346, 0, 0, 0, 80);
		obj.getVar("knifeCount").set_vector(0, knifeCountOrder - 1);
	}
	else if(timeEventIndex == 1 && subState ==1){
		removeAni(obj);
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(2);
		obj.sq_AddSetStatePacket(STATE_THIEF_HURRICANE, STATE_PRIORITY_USER, true);
	} 
	else if(timeEventIndex == 2 && subState ==3){
		local zDist = obj.getVar("hitendRise").get_vector(0);
		removeAni(obj);
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(1);
		obj.sq_IntVectPush(0);
		obj.sq_IntVectPush(zDist);
		obj.sq_AddSetStatePacket(STATE_JUMP, STATE_PRIORITY_USER, true);
	}
	else if(timeEventIndex == 3 && subState ==3){
		removeAni(obj);
	}
}




function onProc_thief_hurricane(obj)
{
	if(!obj) return;

	local subState = obj.getSkillSubState();
	local deathhurricane_level = sq_GetSkillLevel(obj, SKILL_DEATHHURRICANE);
	local hitbleed_level = sq_GetSkillLevel(obj, SKILL_HITBLEED);
	local bonusRate=obj.getVar("bonusRate").get_vector(0);
	local speed_move = sq_GetIntData(obj, SKILL_DEATHHURRICANE, 2)*(bonusRate.tofloat()/100.0);
	
	switch(subState)
	{
		case 1:
			if(deathhurricane_level>0){
				if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL))
					sq_SetVelocity(obj, 0, 200.0 * speed_move / 100.0);
				if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL))
					sq_SetVelocity(obj, 0, -200.0 * speed_move / 100.0);
				if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_DOWN, ENUM_SUBKEY_TYPE_ALL))
					sq_SetVelocity(obj, 1, 200.0 * speed_move / 100.0);
				if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_UP, ENUM_SUBKEY_TYPE_ALL))
					sq_SetVelocity(obj, 1, -200.0 * speed_move / 100.0);
			}
			if(sq_IsKeyDown(OPTION_HOTKEY_JUMP, ENUM_SUBKEY_TYPE_ALL) && obj.isMyControlObject())
				obj.setTimeEvent(1 ,10, 1, true);
		break;
		case 3:
			local hitendClock=obj.getVar("Clock").get_ct_vector(1);
			local currentT=hitendClock.Get();
			local zDist = obj.getVar("hitendRise").get_vector(0);
			local riseTime = obj.getVar("hitendRiseTime").get_vector(0);
			local zAccel = sq_GetAccel(0, zDist, currentT, riseTime,hitbleed_level>0 ? false : true);
			sq_MoveToNearMovablePos(obj, sq_GetXPos(obj), sq_GetYPos(obj),zAccel , sq_GetXPos(obj), sq_GetYPos(obj), sq_GetZPos(obj), 20, -1, 3);
			if(sq_GetZPos(obj)>=zDist)
				obj.setTimeEvent(2 ,10, 1, true);
		break;
	}
}