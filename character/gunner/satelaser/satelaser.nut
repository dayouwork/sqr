
function onSetState_satelaser(obj, state, datas, isResetTimer) {
	if (!obj) return; 
	
	obj.sq_IsEnterSkillLastKeyUnits(SKILL_GUNNER_SATELASER);
	local SubState = obj.sq_GetVectorData(datas, 0); 
	obj.setSkillSubState(SubState); 
	obj.sq_StopMove(); 
	obj.sq_ZStop(); 
	switch (SubState) {
	case 10:
		obj.sq_SetSuperArmor(POD_VAR_SUPERARMOR);
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_GUNNER_SATELASER_STARTA_BODY); 
		local offsetX = obj.sq_GetDistancePos(obj.getXPos(), obj.sq_GetDirection(), 300);
		local vX = 600; 
		local vY = 600;
		obj.sq_AddAimPointMark(offsetX, obj.getYPos(), vX, vY);
		obj.sq_PlaySound("GN_SBEAM");
	break;
	case 11:
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_GUNNER_SATELASER_STARTB_BODY); 
	break;
	case 12:
		obj.sq_RemoveAimPointMark();
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_GUNNER_SATELASER_STARTC_BODY); 
		//local delaySum = obj.sq_GetDelaySum(); 
		//local atkCount  = 11;
		//obj.setTimeEvent(0, delaySum / atkCount, atkCount, true); 
		local offsetX=obj.getVar("offsetX").get_vector(0);
		local offsetY=obj.getVar("offsetY").get_vector(0);
		
		local carj5DHIJGkMT = obj.sq_GetDelaySum();
		//obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);

		local igMGhh4XRW = obj.sq_GetDelaySum();
		local uU4YmsOAs3Ufb9bH8CbrEgL = carj5DHIJGkMT.tofloat() / igMGhh4XRW.tofloat() * 100.0;

		local ani = "passiveobject/overwrite_skill/gunner/satelaser/animation/readya_01.ani";
		local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), offsetX);
		if(obj.getDirection()== ENUM_DIRECTION_LEFT){
			offsetY=-offsetY;
		}
		local posY = sq_GetDistancePos(obj.getYPos(), obj.getDirection(),offsetY);
		local size = obj.sq_GetLevelData(SKILL_GUNNER_SATELASER, 4,  sq_GetSkillLevel(obj, SKILL_GUNNER_SATELASER));
		CreateAniRate(obj, ani, ENUM_DRAWLAYER_NORMAL, posX, posY, 0, size.tofloat()/100.0, uU4YmsOAs3Ufb9bH8CbrEgL);
	break;
	case 13:
	break;
	}
}


function onEndCurrentAni_satelaser(obj)
{
	if (!obj) return;
	local subState = obj.getSkillSubState();
	if(subState == 10){}
	else if (subState == 11)
	{
		obj.sq_AddSetStatePacket(STATE_STAND , STATE_PRIORITY_USER , false);
	}else{
		obj.sq_RemoveSuperArmor(POD_VAR_SUPERARMOR);
		obj.sq_AddSetStatePacket(STATE_STAND , STATE_PRIORITY_USER , false);
	}
}

function onProc_satelaser(obj)
{
	local subState = obj.getSkillSubState();
	local pAni = obj.sq_GetCurrentAni();
	local frmIndex = obj.sq_GetCurrentFrameIndex(pAni);
	local currentT = sq_GetCurrentTime(pAni);
	local delayT = pAni.getDelaySum(false);

	local stateTimer = obj.sq_GetStateTimer();
	//local AttackKey = sq_IsEnterCommand(obj, E_ATTACK_COMMAND);
	
	if(subState == 10)
	{
		//sq_SetKeyxEnable(obj, E_ATTACK_COMMAND, true);
		if(!obj.isDownSkillLastKey() || currentT >= 2000)
		{
			local posX = obj.getXPos();
			local posY = obj.getYPos();
			local posZ = obj.getZPos();
			local direction = sq_GetDirection(obj);
			local aimPosX, aimPosY, offsetX, offsetY;

			if (direction == ENUM_DIRECTION_RIGHT) {
				aimPosX = obj.sq_GetAimPosX(posX, posY, false);
				aimPosY = obj.sq_GetAimPosY(posX, posY, false);
				offsetX = aimPosX - posX;
				offsetY = aimPosY - posY;
	
			} else if (direction == ENUM_DIRECTION_LEFT) {
				aimPosX = obj.sq_GetAimPosX(posX, posY, false);
				aimPosY = obj.sq_GetAimPosY(posX, posY, false);
				offsetX = posX - aimPosX;
				offsetY = aimPosY - posY;
	
			}
			obj.getVar("offsetX").clear_vector(); 
			obj.getVar("offsetX").push_vector(offsetX);
			obj.getVar("offsetY").clear_vector(); 
			obj.getVar("offsetY").push_vector(offsetY);
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(11);
			obj.sq_AddSetStatePacket(126, STATE_PRIORITY_USER, true);
		}
	}else if(subState==11){
	
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(12);
		obj.sq_AddSetStatePacket(126, STATE_PRIORITY_USER, true);
	
	}else if(subState==12){
		
		local aniIndex=sq_GetCurrentFrameIndex(obj);//ani
		if(aniIndex>=0&&!obj.getVar().getBool(0)){
			local offsetX=obj.getVar("offsetX").get_vector(0);
			local offsetY=obj.getVar("offsetY").get_vector(0);
			local skill_level= sq_GetSkillLevel(obj, SKILL_GUNNER_SATELASER);
			local lifetime = obj.sq_GetLevelData(SKILL_GUNNER_SATELASER, 2,skill_level);
			local sublaser_count = obj.sq_GetLevelData(SKILL_GUNNER_SATELASER, 3, skill_level);
			local size = obj.sq_GetLevelData(SKILL_GUNNER_SATELASER, 4,  skill_level);
			local attack_Interval = obj.sq_GetLevelData(SKILL_GUNNER_SATELASER, 5,  skill_level);
			obj.sq_StartWrite();
			obj.sq_WriteDword(54);
			obj.sq_WriteDword(0);
			obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(SKILL_GUNNER_SATELASER, -1, 0, 1.0)); 
			obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(SKILL_GUNNER_SATELASER, -1, 1, 1.0)); 
			obj.sq_WriteDword(attack_Interval); 
			obj.sq_WriteDword(lifetime);
			obj.sq_WriteDword(sublaser_count); 
			obj.sq_WriteDword(size); 
			obj.sq_SendCreatePassiveObjectPacket(24322, 0, offsetX, offsetY, 0);
			obj.getVar().setBool(0,true);
		}
	}


}


function onTimeEvent_satelaser(obj, timeEventIndex, timeEventCount) {
	if (!obj) return false;

	switch (timeEventIndex) {
	case 0:
	break;
	case 1:
	break;
	}
	return false;
}


