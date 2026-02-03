
function onSetState_thief_chainsaw(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();

	switch(subState)
	{
		case 0://chr action 1
			obj.sq_SetCurrentAnimation(26);
			local pAni = obj.getCurrentAnimation();
			local raw_delay = pAni.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local speed_delay = pAni.getDelaySum(false);
			local aniSpeed = raw_delay.tofloat() / speed_delay.tofloat();
			
			local hitbleed_level = sq_GetSkillLevel(obj, SKILL_HITBLEED);
			local bonusRate=hitbleed_level>0 ? sq_GetLevelData(obj, SKILL_HITBLEED, 1, hitbleed_level) : 100;
			
			obj.sq_SetCurrentAttackInfo(16);
			local damage = obj.sq_GetBonusRateWithPassive(41, -1, 0, bonusRate.tofloat()/100.0);
			obj.sq_SetCurrentAttackBonusRate(damage);
			
			local attackNum=sq_GetLevelData(obj, 41, 1, sq_GetSkillLevel(obj, 41));
			obj.setTimeEvent(0, speed_delay/attackNum/2, attackNum, false);
			
			local xDist=sq_GetDistancePos(sq_GetXPos(obj), obj.getDirection(), sq_GetIntData(obj, 41, 0)/2);
			obj.getVar("moveXDist").clear_vector();
			obj.getVar("moveXDist").push_vector(xDist);
			
			if(obj.isMyControlObject())
			{
				obj.sq_StartWrite();
				obj.sq_WriteDword(1);
				obj.sq_WriteDword(10);
				obj.sq_WriteDword(hitbleed_level);
				obj.sq_WriteDword(bonusRate);
				obj.sq_WriteDword((aniSpeed*100.0).tointeger());
				obj.sq_WriteDword(20);
				obj.sq_SendCreatePassiveObjectPacket(24346, 0, 0, 0, 0);
			}
		break;
		case 1://chr action 2
			obj.sq_SetCurrentAnimation(27);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			
			local hitbleed_level = sq_GetSkillLevel(obj, SKILL_HITBLEED);
			local bonusRate=hitbleed_level>0 ? sq_GetLevelData(obj, SKILL_HITBLEED, 1, hitbleed_level) : 100;
			
			obj.sq_SetCurrentAttackInfo(16);
			local damage = obj.sq_GetBonusRateWithPassive(41, -1, 2, bonusRate.tofloat()/100.0);
			obj.sq_SetCurrentAttackBonusRate(damage);
			
			local pAni = obj.getCurrentAnimation();
			local speed_delay = pAni.getDelaySum(false);
			local attackNum=sq_GetLevelData(obj, 41, 3, sq_GetSkillLevel(obj, 41));
			obj.setTimeEvent(1, speed_delay/attackNum/2, attackNum, false);
			
			local xDist=sq_GetDistancePos(sq_GetXPos(obj), obj.getDirection(), sq_GetIntData(obj, 41, 0)/2);
			obj.getVar("moveXDist").clear_vector();
			obj.getVar("moveXDist").push_vector(xDist);
		break;
		case 2://chr action 3
			obj.sq_SetCurrentAnimation(28);
			local pAni = obj.getCurrentAnimation();
			local raw_delay = pAni.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local speed_delay = pAni.getDelaySum(false);
			local aniSpeed = raw_delay.tofloat() / speed_delay.tofloat();
			
			local hitbleed_level = sq_GetSkillLevel(obj, SKILL_HITBLEED);
			local bonusRate=hitbleed_level>0 ? sq_GetLevelData(obj, SKILL_HITBLEED, 1, hitbleed_level) : 100;
			
			obj.sq_SetCurrentAttackInfo(17);
			local damage = obj.sq_GetBonusRateWithPassive(41, -1, 4, bonusRate.tofloat()/100.0);
			obj.sq_SetCurrentAttackBonusRate(damage);
			local hitEndUpForce=sq_GetLevelData(obj, 41, 6, sq_GetSkillLevel(obj, 41)) * 0.625;
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttacknUpForce(attackInfo, hitEndUpForce.tointeger());
			
			local attackNum=sq_GetLevelData(obj, 41, 5, sq_GetSkillLevel(obj, 41));
			obj.setTimeEvent(2, speed_delay/attackNum/2, attackNum, false);
			
			if(obj.isMyControlObject() && hitbleed_level>0)
			{
				obj.sq_StartWrite();
				obj.sq_WriteDword(1);
				obj.sq_WriteDword(10);
				obj.sq_WriteDword(hitbleed_level);
				obj.sq_WriteDword(bonusRate);
				obj.sq_WriteDword((aniSpeed*100.0).tointeger());
				obj.sq_WriteDword(20);
				obj.sq_SendCreatePassiveObjectPacket(24346, 0, 0, 0, 0);
			}
			
			if(obj.isMyControlObject() && hitbleed_level>0)
			{
				obj.sq_StartWrite();
				obj.sq_WriteDword(1);
				obj.sq_WriteDword(10);
				obj.sq_WriteDword(hitbleed_level);
				obj.sq_WriteDword(bonusRate);
				obj.sq_WriteDword((aniSpeed*100.0).tointeger());
				obj.sq_WriteDword(21);
				obj.sq_SendCreatePassiveObjectPacket(24346, 0, 0, 0, 0);
			}
			
			if(obj.isMyControlObject() && hitbleed_level>0)
			{
				obj.sq_StartWrite();
				obj.sq_WriteDword(1);
				obj.sq_WriteDword(10);
				obj.sq_WriteDword(hitbleed_level);
				obj.sq_WriteDword(bonusRate);
				obj.sq_WriteDword((aniSpeed*100.0).tointeger());
				obj.sq_WriteDword(22);
				obj.sq_SendCreatePassiveObjectPacket(24346, 0, 0, 0, 0);
			}
		break;
		case 3: //chr hitend action
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_CHAINSAWHITEND); //raw chr action,not new action
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			
			local hitEndCount = obj.getVar("hitEndCount").getInt(0);
			obj.sq_SetCurrentAttackInfo(ATTACKINFO_RORENTOCUT_HE);
			setChrHitEndAttackBonusRate(obj, 9, 9 + hitEndCount, 41, 7);
			
			local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
			hitEndCountDecrease(obj);
		break;
	}
}


function onProcCon_thief_chainsaw(obj) {
	if (!obj) return;

	local subState = obj.getSkillSubState();
	local hitEndCount = obj.getVar("hitEndCount").getInt(0);
	local currentAni = sq_GetCurrentAnimation(obj);
	local aniFrameIndex = sq_GetAnimationFrameIndex(currentAni);
	local frameNum = sq_GetAniFrameNumber(currentAni, 0);
	
	switch (subState) {
		case 2:
			if (obj.isMyControlObject() && hitEndCount > 0 && aniFrameIndex>=frameNum-1-3) {
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(3);
					obj.sq_AddSetStatePacket(STATE_THIEF_CHAINSAW, STATE_PRIORITY_USER, true);
					obj.sq_PlaySound("R_TF_HITEND");
			}
		break;
	}
}

function onEndCurrentAni_thief_chainsaw(obj)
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
			obj.sq_AddSetStatePacket(STATE_THIEF_CHAINSAW, STATE_PRIORITY_USER, true);
		break;
		case 1:
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(2);
			obj.sq_AddSetStatePacket(STATE_THIEF_CHAINSAW, STATE_PRIORITY_USER, true);
		break;
		case 2:
			obj.sq_IntVectClear();
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, true);
		break;
		case 3:
			obj.sq_IntVectClear();
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, true);
		break;
	}
}



function onTimeEvent_thief_chainsaw(obj, timeEventIndex, timeEventCount) {
	if (!obj) return false;
	
	local subState = obj.getSkillSubState();
	
	if (timeEventIndex == 0 && subState ==0){
		obj.resetHitObjectList();
	}
	if (timeEventIndex == 1 && subState ==1){
		obj.resetHitObjectList();
	}
	if (timeEventIndex == 2 && subState ==2){
		obj.resetHitObjectList();
	}
}


function onProc_thief_chainsaw(obj)
{
	if(!obj) return;

	local subState = obj.getSkillSubState();
	local pAni = obj.getCurrentAnimation();
	local currentT = sq_GetCurrentTime(pAni);
	local speed_delay = pAni.getDelaySum(false);
	
	switch(subState)
	{
		case 0:
			local xDist = obj.getVar("moveXDist").get_vector(0);
			local xAccel = sq_GetUniformVelocity(sq_GetXPos(obj), xDist, currentT, speed_delay);
			sq_MoveToNearMovablePos(obj, xAccel, sq_GetYPos(obj), 0, sq_GetXPos(obj), sq_GetYPos(obj), sq_GetZPos(obj), 20, -1, 3);
		break;
		case 1:
			local xDist = obj.getVar("moveXDist").get_vector(0);
			local xAccel = sq_GetUniformVelocity(sq_GetXPos(obj), xDist, currentT, speed_delay);
			sq_MoveToNearMovablePos(obj, xAccel, sq_GetYPos(obj), 0, sq_GetXPos(obj), sq_GetYPos(obj), sq_GetZPos(obj), 20, -1, 3);
		break;
	}
}
