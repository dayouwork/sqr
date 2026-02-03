//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////








function onAfterSetState_thief_risingcut_hitend(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	if(obj.isMyControlObject())
	{
		hitEndCountDecrease(obj);
		local skill_level = sq_GetSkillLevel(obj, 1);
		local time = sq_GetLevelData(obj, 1, 6, skill_level);
		local physicalAttack = sq_GetLevelData(obj, 1, 7, skill_level);
		local moveSpeed = sq_GetLevelData(obj, 1, 8, skill_level);
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 1, false, "character/thief/1_rogue/risingcut/ap_risingcut.nut", false);
		appendage.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(obj), 1, skill_level);
		appendage.sq_SetValidTime(time);
		CNSquirrelAppendage.sq_Append(appendage, obj, obj);
		local change_appendage = appendage.sq_getChangeStatus("RisingcutHitend");
		if(!change_appendage)
		{
			change_appendage = appendage.sq_AddChangeStatus("RisingcutHitend",obj, obj, 0, CHANGE_STATUS_TYPE_PHYSICAL_ATTACK, false, 0);
		}
		if(change_appendage)
		{
			change_appendage.clearParameter();
			change_appendage.addParameter(CHANGE_STATUS_TYPE_PHYSICAL_ATTACK, false, physicalAttack.tofloat());
			change_appendage.addParameter(CHANGE_STATUS_TYPE_MOVE_SPEED, false, moveSpeed.tofloat());
		}
	}
}

function onEnterFrame_thief_risingcut_hitend(obj, frameIndex)
{
	if(!obj) return;

	if(obj.isMyControlObject() && (frameIndex==2 || frameIndex==1))
	{
		local hitEndCount = obj.getVar("risingcutHitend").get_vector(0);
		setChrHitEndAttackPower(obj, 9, 9 + hitEndCount, 1, 10);
		setChrHitEndAttackBonusRate(obj, 9, 9 + hitEndCount, 1, 3);
	}
}



function onAfterSetState_thief_vanditcut_hitend(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	
	local subState = obj.sq_GetVectorData(datas, 0);
	obj.getVar("subState").clear_vector();
	obj.getVar("subState").push_vector(subState);
	
	switch(subState)
	{
		case 23: 
			if(obj.isMyControlObject())
			{
				hitEndCountDecrease(obj);
				local skill_level = sq_GetSkillLevel(obj, 16);
				local time = sq_GetLevelData(obj, 16, 9, skill_level);
				local attackSpeed = sq_GetLevelData(obj, 16, 10, skill_level);
				local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 16, false, "character/thief/1_rogue/vanditcut/ap_vanditcut.nut", false);
				appendage.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(obj), 16, skill_level);
				appendage.sq_SetValidTime(time);
				CNSquirrelAppendage.sq_Append(appendage, obj, obj);
				local change_appendage = appendage.sq_getChangeStatus("VanditcutHitend");
				if(!change_appendage)
				{
					change_appendage = appendage.sq_AddChangeStatus("VanditcutHitend",obj, obj, 0, CHANGE_STATUS_TYPE_ATTACK_SPEED, false, 0);
				}
				if(change_appendage)
				{
					change_appendage.clearParameter();
					change_appendage.addParameter(CHANGE_STATUS_TYPE_ATTACK_SPEED, false, attackSpeed.tofloat());
				}
			}
		break;
	}
}


function onEnterFrame_thief_vanditcut_hitend(obj, frameIndex)
{
	if(!obj) return;

	local subState = obj.getVar("subState").get_vector(0);
	
	switch(subState){
		case 23: //slantcutlbkick
			if(obj.isMyControlObject())
			{
				local hitEndCount = obj.getVar("vanditcutHitend").get_vector(0);
				setChrHitEndAttackPower(obj, 9, 9 + hitEndCount, 16, 5);
			}
		break;
		case 24: //slantcutlbswing
			if(obj.isMyControlObject())
			{
				local hitEndCount = obj.getVar("vanditcutHitend").get_vector(0);
				setChrHitEndAttackBonusRate(obj, 9, 9 + hitEndCount, 16, 6);
				setChrHitEndAttackPower(obj, 9, 9 + hitEndCount, 16, 7);
			}
		break;
	}
}


function onSetState_thief_shiningcut_hitend(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();

	switch(subState)
	{
		case 0:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_SHININGCUTHITEND); 
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			
			local hitEndCount = obj.getVar("hitEndCount").getInt(0);
			obj.sq_SetCurrentAttackInfo(ATTACKINFO_SHININGCUT_HE);
			setChrHitEndAttackBonusRate(obj, 9, 9 + hitEndCount, 3, 4);
			
			local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
			hitEndCountDecrease(obj);
			
			obj.sq_PlaySound("SHININGCUT_HITEND");
		break;
	}
}



function onEndCurrentAni_thief_shiningcut_hitend(obj)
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
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}


function onSetState_thief_excelstrike_hitend(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	local direction = obj.sq_GetVectorData(datas, 1);
	local charX_hitend = obj.sq_GetVectorData(datas, 2);
	local charZ_hitend = obj.sq_GetVectorData(datas, 3);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();
	obj.sq_ZStop();

	obj.getVar("excelstrikeDirec").clear_vector();
	obj.getVar("excelstrikeDirec").push_vector(direction);
	obj.getVar("excelstrikeXDist").clear_vector();
	obj.getVar("excelstrikeXDist").push_vector(charX_hitend);
	obj.getVar("excelstrikeZDist").clear_vector();
	obj.getVar("excelstrikeZDist").push_vector(charZ_hitend);
	obj.getVar("excelstrikeXStart").clear_vector();
	obj.getVar("excelstrikeXStart").push_vector(obj.getXPos());
	obj.getVar("excelstrikeZStart").clear_vector();
	obj.getVar("excelstrikeZStart").push_vector(obj.getZPos());
	
	switch(subState)
	{
		case 0: //Do not set StaticSpeedInfo
			obj.sq_SetCurrentAnimation(83);
			obj.setDirection(direction);
			
			local pAni = obj.getCurrentAnimation();
			local movetime=pAni.getDelaySum(0,1);
			obj.getVar("excelstrikeMovetime").clear_vector();
			obj.getVar("excelstrikeMovetime").push_vector(movetime);
		break;
		case 1: //Do not set StaticSpeedInfo
			obj.sq_SetCurrentAnimation(85);
			obj.setDirection(direction);
			
			local pAni = obj.getCurrentAnimation();
			local movetime=pAni.getDelaySum(0,2);
			obj.getVar("excelstrikeMovetime").clear_vector();
			obj.getVar("excelstrikeMovetime").push_vector(movetime);
			
			local emovetime=pAni.getDelaySum(0,4);
			obj.getVar("excelstrikeEMovetime").clear_vector();
			obj.getVar("excelstrikeEMovetime").push_vector(emovetime);
			obj.getVar("excelstrikeHitend").setBool(0,true);
		break;
	}
}


function onProc_thief_excelstrike_hitend(obj)
{
	if(!obj) return;

	local subState = obj.getSkillSubState();
	local pAni = obj.getCurrentAnimation();
	local currentT = sq_GetCurrentTime(pAni);

	local xStart=obj.getVar("excelstrikeXStart").get_vector(0);
	local xDist = obj.getVar("excelstrikeXDist").get_vector(0);
	local direction = obj.getVar("excelstrikeDirec").get_vector(0);
	local movetime=obj.getVar("excelstrikeMovetime").get_vector(0);
	local zStart = obj.getVar("excelstrikeZStart").get_vector(0);
	local zDist = obj.getVar("excelstrikeZDist").get_vector(0);

	switch(subState)
	{
		case 0:
			local xAccel = sq_GetUniformVelocity(xStart, xDist , currentT, movetime);
			sq_MoveToNearMovablePos(obj, xAccel, sq_GetYPos(obj),sq_GetZPos(obj), sq_GetXPos(obj), sq_GetYPos(obj), sq_GetZPos(obj), 20, -1, 3);
		break;
		case 1:
			local xAccel = sq_GetUniformVelocity(xStart, xDist, currentT, movetime);
			local zAccel = sq_GetUniformVelocity(zStart, zDist, currentT, movetime);
			sq_MoveToNearMovablePos(obj, xAccel, sq_GetYPos(obj), zAccel, sq_GetXPos(obj), sq_GetYPos(obj), sq_GetZPos(obj), 20, -1, 3);
		break;
	}
}


function onKeyFrameFlag_thief_excelstrike_hitend(obj, flagIndex)
{
	if(!obj) return false;

	local subState = obj.getSkillSubState();
	switch(subState)
	{
		case 0:
			switch(flagIndex)
			{
				case 1:
					if(obj.isMyControlObject())
					{
						obj.sq_StartWrite();
						obj.sq_WriteDword(1);
						obj.sq_WriteDword(5);
						obj.sq_WriteDword(obj.getVar("hitEndCount").getInt(0));
						obj.sq_SendCreatePassiveObjectPacket(24346, 0, 0, 0, 0);
						sq_SetMyShake(obj, 8, 200);
						sq_flashScreen(obj, 70, 140, 70, 100, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
						THals_ani(obj, "character/thief/effect/animation/excelstrikehit2effect.ani", 120, 0, obj.getObjectHeight()/2, 100, 1.0, 0, 0, 2);
						sq_CreateDrawOnlyObject(obj, "character/thief/effect/animation/excelstrikehit4effectscreenline.ani", ENUM_DRAWLAYER_CONTACT, true);
						local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
					}
				break;
			}
		break;
		case 1:
			switch(flagIndex)
			{
				case 1:
					if(obj.isMyControlObject())
					{
						obj.sq_StartWrite();
						obj.sq_WriteDword(1);
						obj.sq_WriteDword(5);
						obj.sq_WriteDword(obj.getVar("hitEndCount").getInt(0));
						obj.sq_SendCreatePassiveObjectPacket(24346, 0, 0, 0, 0);
						sq_SetMyShake(obj, 8, 200);
						sq_flashScreen(obj, 70, 140, 70, 100, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
					}
					THals_ani(obj, "character/thief/effect/animation/excelstrikehit4effect.ani", 0, 0, 0, 100, 1.0, 45 , 0,1);
				break;
				case 2:
					local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
				break;
				case 3:
					THals_ani(obj, "character/thief/effect/animation/excelstrikeadd/lbhit.ani", 0, 0, 0, 100, 1.0, 0, 0,1);
				break;
			}
		break;
	}
	return true;
}


function onEndCurrentAni_thief_excelstrike_hitend(obj)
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
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
		case 1:
			obj.getVar("excelstrikeHitend").setBool(0,false);
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1);
			obj.sq_IntVectPush(0);
			obj.sq_IntVectPush(0);
			obj.sq_AddSetStatePacket(STATE_JUMP, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}



function onSetState_thief_doublepierce_hitend(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();

	switch(subState)
	{
		case 0:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_DOUBLEPIERCEHITEND);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 0.8 , 0.8);
			local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
		break;
	}
}



function onEndCurrentAni_thief_doublepierce_hitend(obj)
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
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}



function onKeyFrameFlag_thief_doublepierce_hitend(obj, flagIndex)
{
	if(!obj) return false;

	local subState = obj.getSkillSubState();
	switch(subState)
	{
		case 0:
			switch(flagIndex)
			{
				case 10001:
					if(obj.isMyControlObject())
					{
						obj.sq_StartWrite();
						obj.sq_WriteDword(1);
						obj.sq_WriteDword(6);
						obj.sq_WriteDword(obj.getVar("hitEndCount").getInt(0));
						obj.sq_SendCreatePassiveObjectPacket(24346, 0, 150, 0, 90);
						sq_SetMyShake(obj, 8, 200);
						sq_CreateDrawOnlyObject(obj, "character/thief/effect/animation/excelstrikehit4effectscreenline.ani", ENUM_DRAWLAYER_CONTACT, true);
					}
				break;
			}
		break;
	}
	return true;
}



function onSetState_thief_lightningarrow_hitend(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();

	switch(subState)
	{
		case 0:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_LIGHTNINGARROWHITEND);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 0.8, 0.8);
			local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
		break;
	}
}



function onEndCurrentAni_thief_lightningarrow_hitend(obj)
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
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}



function onKeyFrameFlag_thief_lightningarrow_hitend(obj, flagIndex)
{
	if(!obj) return false;

	local subState = obj.getSkillSubState();
	switch(subState)
	{
		case 0:
			switch(flagIndex)
			{
				case 10001:
					if(obj.isMyControlObject())
					{
						obj.sq_StartWrite();
						obj.sq_WriteDword(1);
						obj.sq_WriteDword(7);
						obj.sq_WriteDword(obj.getVar("hitEndCount").getInt(0));
						obj.sq_SendCreatePassiveObjectPacket(24346, 0, 0, 0, 0);
						sq_SetMyShake(obj, 8, 200);
						sq_CreateDrawOnlyObject(obj, "character/thief/effect/animation/excelstrikehit4effectscreenline.ani", ENUM_DRAWLAYER_CONTACT, true);
					}
				break;
			}
		break;
	}
	return true;
}



function onSetState_thief_verticalspiral_hitend(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();

	switch(subState)
	{
		case 0:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_VERTICALSPIRALHITEND);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 0.8, 0.8);
			obj.sq_SetCurrentAttackInfo(51);
			local hitEndCount = obj.getVar("hitEndCount").getInt(0);
			setChrHitEndAttackBonusRate(obj, 9, 9 + hitEndCount, 33, 4);
			local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
			if(obj.isMyControlObject())
				sq_CreateDrawOnlyObject(obj, "character/thief/effect/animation/excelstrikehit4effectscreenline.ani", ENUM_DRAWLAYER_CONTACT, true);
			hitEndCountDecrease(obj);
			obj.sq_PlaySound("VERTICAL_SPIRAL_HITEND");
		break;
	}
}


function onEndCurrentAni_thief_verticalspiral_hitend(obj)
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
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}



function onSetState_thief_sonicassault_hitend(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();
	obj.sq_ZStop();
	local X = obj.getXPos();
	local Y = obj.getYPos();
	local Z = sq_GetZPos(obj);
	if (Z < 110)
	{
		obj.setCurrentPos(X, Y, 110);
	}
	switch(subState)
	{
		case 0:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_SONICASSAULTHITEND);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 0.7, 0.7);
			obj.sq_SetCurrentAttackInfo(51);
			local hitEndCount = obj.getVar("hitEndCount").getInt(0);
			setChrHitEndAttackBonusRate(obj, 9, 9 + hitEndCount, 34, 5);
			local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
			hitEndCountDecrease(obj);
		break;
	}
}



function onEndCurrentAni_thief_sonicassault_hitend(obj)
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
			obj.sq_IntVectPush(0);
			obj.sq_IntVectPush(0);
			obj.sq_AddSetStatePacket(STATE_JUMP, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}



function onKeyFrameFlag_thief_sonicassault_hitend(obj, flagIndex)
{
	if(!obj) return false;

	local subState = obj.getSkillSubState();
	switch(subState)
	{
		case 0:
			switch(flagIndex)
			{
				case 10001:
					if(obj.isMyControlObject())
					{
						sq_SetMyShake(obj, 8, 200);
						sq_flashScreen(obj, 70, 140, 70, 100, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
						sq_CreateDrawOnlyObject(obj, "character/thief/effect/animation/excelstrikehit4effectscreenline.ani", ENUM_DRAWLAYER_CONTACT, true);
					}
					THals_ani(obj, "character/thief/effect/animation/sonicassault/saheeffect_hit4.ani", 50, 0, 50, 100, 1.0, 60, 0, 1);
				break;
			}
		break;
	}
	return true;
}



function onSetState_thief_chainsawex_hitend(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();

	switch(subState)
	{
		case 0:
			local skill_level = sq_GetSkillLevel(obj, 76);
			local hitNum = sq_GetLevelData(obj, 76, 9, skill_level);
			local timeGap = sq_GetLevelData(obj, 76,10, skill_level);
			
			obj.getVar("hitNum").clear_vector();
			obj.getVar("hitNum").push_vector(hitNum);
			obj.getVar("timeGap").clear_vector();
			obj.getVar("timeGap").push_vector(timeGap);
			
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_CHAINSAWEXHITEND);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 0.5, 0.5);
			local pAni = obj.getCurrentAnimation();
			local delay = pAni.getDelaySum(false);
			sq_ClearAttackBox(pAni);
			
			if(obj.isMyControlObject())
			{
				obj.sq_StartWrite();
				obj.sq_WriteDword(1);
				obj.sq_WriteDword(9);
				obj.sq_WriteDword(obj.getVar("hitEndCount").getInt(0));
				obj.sq_WriteDword(hitNum);
				obj.sq_WriteDword(timeGap);
				obj.sq_WriteDword(delay);
				sq_SendCreatePassiveObjectPacket(obj, 24346, 0, 0, 0, 0, obj.getDirection());
			}
			
			local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
			hitEndCountDecrease(obj);
		break;
	}
}



function onEndCurrentAni_thief_chainsawex_hitend(obj)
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
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}



function onSetState_thief_verticalspiralex_hitend(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();

	switch(subState)
	{
		case 0:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_VERTICALSPIRALEXHITEND);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 0.5, 0.5);
			local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
		break;
	}
}



function onEndCurrentAni_thief_verticalspiralex_hitend(obj)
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
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}



function onKeyFrameFlag_thief_verticalspiralex_hitend(obj, flagIndex)
{
	if(!obj) return false;

	local subState = obj.getSkillSubState();
	switch(subState)
	{
		case 0:
			switch(flagIndex)
			{
				case 10001:
					if(obj.isMyControlObject())
					{
						obj.sq_StartWrite();
						obj.sq_WriteDword(1);
						obj.sq_WriteDword(8);
						obj.sq_WriteDword(obj.getVar("hitEndCount").getInt(0));
						obj.sq_SendCreatePassiveObjectPacket(24346, 0, 50, 0, 0);
						sq_SetMyShake(obj, 8, 200);
					}
				break;
			}
		break;
	}
	return true;
}







function procSkill_HitEnd(obj)
{
	local skill_level = sq_GetSkillLevel(obj, 9);
	if(skill_level > 0)
	{
		if(!CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/thief/1_rogue/hitend/ap_hitend.nut"))
		{
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 9, false, "character/thief/1_rogue/hitend/ap_hitend.nut", true);
		}
	}
}









function hitEnd(obj)
{
	local skill_level = sq_GetSkillLevel(obj, 9);
	if(skill_level <= 0) return;

	local x = 140;
	local y = 470;
	local line_buff_num = 27;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	hitEndUI(obj, x, y);
	hitEndEnergy(obj, x, y)

	local hitEndCount = obj.getVar("hitEndCount").getInt(0);
	switch(hitEndCount)
	{
		case 1:
			combooCount_1(obj, x + 15, y + 22);
			appearEffect_1(obj, x + 15, y + 22);
		break;
		case 2:
			combooCount_1(obj, x + 15, y + 22);
			combooCount_2(obj, x + 39, y + 15);
			appearEffect_2(obj, x + 39, y + 15);
		break;
		case 3:
			combooCount_1(obj, x + 15, y + 22);
			combooCount_2(obj, x + 39, y + 15);
			combooCount_3(obj, x + 60, y + 18);
			appearEffect_3(obj, x + 60, y + 15);
		break;
		case 4:
			combooCount_1(obj, x + 15, y + 22);
			combooCount_2(obj, x + 39, y + 15);
			combooCount_3(obj, x + 60, y + 18);
			combooCount_4(obj, x + 81, y + 15);
			appearEffect_4(obj, x + 81, y + 15);
		break;
		case 5:
			combooCount_1(obj, x + 15, y + 22);
			combooCount_2(obj, x + 39, y + 15);
			combooCount_3(obj, x + 60, y + 18);
			combooCount_4(obj, x + 81, y + 15);
			combooCount_5(obj, x + 102, y + 18);
			appearEffect_5(obj, x + 102, y + 18);
		break;
		case 6:
			combooCount_1(obj, x + 15, y + 22);
			combooCount_2(obj, x + 39, y + 15);
			combooCount_3(obj, x + 60, y + 18);
			combooCount_4(obj, x + 81, y + 15);
			combooCount_5(obj, x + 102, y + 18);
			combooCount_6(obj, x + 123, y + 15);
			appearEffect_6(obj, x + 123, y + 15);
		break;
		case 7:
			combooCount_1(obj, x + 15, y + 22);
			combooCount_2(obj, x + 39, y + 15);
			combooCount_3(obj, x + 60, y + 18);
			combooCount_4(obj, x + 81, y + 15);
			combooCount_5(obj, x + 102, y + 18);
			combooCount_6(obj, x + 123, y + 15);
			combooCount_7(obj, x + 144, y + 18);
			appearEffect_7(obj, x + 144, y + 18);
		break;
	}
}

function hitEndUI(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local bottom = obj.getVar().GetAnimationMap("bottom", "character/thief/effect/animation/swift/swift_bottom.ani");
	sq_AnimationProc(bottom);
	sq_drawCurrentFrame(bottom, x, y, false);
}

function hitEndEnergy(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}
	local hitEndEnergy = obj.getVar("hitEndEnergy").getInt(0);
	local hitEndEnergy_1 = obj.getVar().GetAnimationMap("hitEndEnergy_1", "character/thief/effect/animation/swift/gauge.ani");
	sq_SetAnimationCurrentTimeByFrame(hitEndEnergy_1, hitEndEnergy, true);
	sq_AnimationProc(hitEndEnergy_1);
	sq_drawCurrentFrame(hitEndEnergy_1, x, y+7, false);	
}

function combooCount_1(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local combooCount_1 = obj.getVar().GetAnimationMap("combooCount_1", "character/thief/effect/animation/swift/swift_buttonb_red.ani");
	sq_AnimationProc(combooCount_1);
	sq_drawCurrentFrame(combooCount_1, x, y, false);
}



function combooCount_2(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local combooCount_2 = obj.getVar().GetAnimationMap("combooCount_2", "character/thief/effect/animation/swift/swift_buttonb_red.ani");
	sq_AnimationProc(combooCount_2);
	sq_drawCurrentFrame(combooCount_2, x, y, false);
}



function combooCount_3(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local combooCount_3 = obj.getVar().GetAnimationMap("combooCount_3", "character/thief/effect/animation/swift/swift_buttonb_red.ani");
	sq_AnimationProc(combooCount_3);
	sq_drawCurrentFrame(combooCount_3, x, y, false);
}



function combooCount_4(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local combooCount_4 = obj.getVar().GetAnimationMap("combooCount_4", "character/thief/effect/animation/swift/swift_buttonb_red.ani");
	sq_AnimationProc(combooCount_4);
	sq_drawCurrentFrame(combooCount_4, x, y, false);
}



function combooCount_5(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local combooCount_5 = obj.getVar().GetAnimationMap("combooCount_5", "character/thief/effect/animation/swift/swift_buttonb_red.ani");
	sq_AnimationProc(combooCount_5);
	sq_drawCurrentFrame(combooCount_5, x, y, false);
}



function combooCount_6(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local combooCount_6 = obj.getVar().GetAnimationMap("combooCount_6", "character/thief/effect/animation/swift/swift_buttonb_red.ani");
	sq_AnimationProc(combooCount_6);
	sq_drawCurrentFrame(combooCount_6, x, y, false);
}



function combooCount_7(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local combooCount_7 = obj.getVar().GetAnimationMap("combooCount_7", "character/thief/effect/animation/swift/swift_buttonb_red.ani");
	sq_AnimationProc(combooCount_7);
	sq_drawCurrentFrame(combooCount_7, x, y, false);
}



function appearEffect_1(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local appearEffect_1 = obj.getVar().GetAnimationMap("appearEffect_1", "character/thief/effect/animation/swift/swift_appeareffect.ani");
	sq_AnimationProc(appearEffect_1);
	sq_drawCurrentFrame(appearEffect_1, x, y, false);

	if(obj.getVar("appearEffect").getInt(0) == 1)
	{
		sq_Rewind(appearEffect_1);
		obj.getVar("appearEffect").setInt(0, 0);
	}
}



function appearEffect_2(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local appearEffect_2 = obj.getVar().GetAnimationMap("appearEffect_2", "character/thief/effect/animation/swift/swift_appeareffect.ani");
	sq_AnimationProc(appearEffect_2);
	sq_drawCurrentFrame(appearEffect_2, x, y, false);

	if(obj.getVar("appearEffect").getInt(1) == 1)
	{
		sq_Rewind(appearEffect_2);
		obj.getVar("appearEffect").setInt(1, 0);
	}
}



function appearEffect_3(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local appearEffect_3 = obj.getVar().GetAnimationMap("appearEffect_3", "character/thief/effect/animation/swift/swift_appeareffect.ani");
	sq_AnimationProc(appearEffect_3);
	sq_drawCurrentFrame(appearEffect_3, x, y, false);

	if(obj.getVar("appearEffect").getInt(2) == 1)
	{
		sq_Rewind(appearEffect_3);
		obj.getVar("appearEffect").setInt(2, 0);
	}
}



function appearEffect_4(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local appearEffect_4 = obj.getVar().GetAnimationMap("appearEffect_4", "character/thief/effect/animation/swift/swift_appeareffect.ani");
	sq_AnimationProc(appearEffect_4);
	sq_drawCurrentFrame(appearEffect_4, x, y, false);

	if(obj.getVar("appearEffect").getInt(3) == 1)
	{
		sq_Rewind(appearEffect_4);
		obj.getVar("appearEffect").setInt(3, 0);
	}
}



function appearEffect_5(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local appearEffect_5 = obj.getVar().GetAnimationMap("appearEffect_5", "character/thief/effect/animation/swift/swift_appeareffect.ani");
	sq_AnimationProc(appearEffect_5);
	sq_drawCurrentFrame(appearEffect_5, x, y, false);

	if(obj.getVar("appearEffect").getInt(4) == 1)
	{
		sq_Rewind(appearEffect_5);
		obj.getVar("appearEffect").setInt(4, 0);
	}
}



function appearEffect_6(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local appearEffect_6 = obj.getVar().GetAnimationMap("appearEffect_6", "character/thief/effect/animation/swift/swift_appeareffect.ani");
	sq_AnimationProc(appearEffect_6);
	sq_drawCurrentFrame(appearEffect_6, x, y, false);

	if(obj.getVar("appearEffect").getInt(5) == 1)
	{
		sq_Rewind(appearEffect_6);
		obj.getVar("appearEffect").setInt(5, 0);
	}
}



function appearEffect_7(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local appearEffect_7 = obj.getVar().GetAnimationMap("appearEffect_7", "character/thief/effect/animation/swift/swift_appeareffect.ani");
	sq_AnimationProc(appearEffect_7);
	sq_drawCurrentFrame(appearEffect_7, x, y, false);

	if(obj.getVar("appearEffect").getInt(6) == 1)
	{
		sq_Rewind(appearEffect_7);
		obj.getVar("appearEffect").setInt(6, 0);
	}
}



function setChrHitEndAttackBonusRate(obj, damageBonusSkillIndex, damageBonusLevelInfo, skillIndex, levelInfo)
{
	local pAttack = sq_GetCurrentAttackInfo(obj);
	local skill_level = sq_GetSkillLevel(obj, damageBonusSkillIndex);
	local damageBonus = sq_GetLevelData(obj, damageBonusSkillIndex, damageBonusLevelInfo, skill_level);
	local attackBonusRate = obj.sq_GetBonusRateWithPassive(skillIndex, -1, levelInfo, 1.0 * (1 + damageBonus.tofloat() / 100));
	sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate.tointeger());
}



function setChrHitEndAttackPower(obj, damageBonusSkillIndex, damageBonusLevelInfo, skillIndex, levelInfo)
{
	local pAttack = sq_GetCurrentAttackInfo(obj);
	local skill_level = sq_GetSkillLevel(obj, damageBonusSkillIndex);
	local damageBonus = sq_GetLevelData(obj, damageBonusSkillIndex, damageBonusLevelInfo, skill_level);
	local attackPower = obj.sq_GetPowerWithPassive(skillIndex, -1, levelInfo, -1, 1.0 * (1 + damageBonus.tofloat() / 100));
	sq_SetCurrentAttackPower(pAttack, attackPower.tointeger());
}



function setHitEndAttackBonusRate(obj, damageBonusSkillIndex, damageBonusLevelInfo, skillIndex, levelInfo)
{
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	local pAttack = sq_GetCurrentAttackInfo(obj);
	local skill_level = sq_GetSkillLevel(parentChr, damageBonusSkillIndex);
	local damageBonus = sq_GetLevelData(parentChr, damageBonusSkillIndex, damageBonusLevelInfo, skill_level);
	local attackBonusRate = parentChr.sq_GetBonusRateWithPassive(skillIndex, -1, levelInfo, 1.0 * (1 + damageBonus.tofloat() / 100));
	sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate.tointeger());
}



function setHitEndAttackPower(obj, damageBonusSkillIndex, damageBonusLevelInfo, skillIndex, levelInfo)
{
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	local pAttack = sq_GetCurrentAttackInfo(obj);
	local skill_level = sq_GetSkillLevel(parentChr, damageBonusSkillIndex);
	local damageBonus = sq_GetLevelData(parentChr, damageBonusSkillIndex, damageBonusLevelInfo, skill_level);
	local attackPower = parentChr.sq_GetPowerWithPassive(skillIndex, -1, levelInfo, -1, 1.0 * (1 + damageBonus.tofloat() / 100));
	sq_SetCurrentAttackPower(pAttack, attackPower.tointeger());
}



/*function hitEndEnergy_1(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local hitEndEnergy_1 = obj.getVar().GetAnimationMap("hitEndEnergy_1", "character/thief/effect/animation/swift/gauge_1.ani");
	sq_AnimationProc(hitEndEnergy_1);
	sq_drawCurrentFrame(hitEndEnergy_1, x, y, false);
}



function hitEndEnergy_2(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local hitEndEnergy_2 = obj.getVar().GetAnimationMap("hitEndEnergy_2", "character/thief/effect/animation/swift/gauge_2.ani");
	sq_AnimationProc(hitEndEnergy_2);
	sq_drawCurrentFrame(hitEndEnergy_2, x, y, false);
}



function hitEndEnergy_3(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local hitEndEnergy_3 = obj.getVar().GetAnimationMap("hitEndEnergy_3", "character/thief/effect/animation/swift/gauge_3.ani");
	sq_AnimationProc(hitEndEnergy_3);
	sq_drawCurrentFrame(hitEndEnergy_3, x, y, false);
}



function hitEndEnergy_4(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local hitEndEnergy_4 = obj.getVar().GetAnimationMap("hitEndEnergy_4", "character/thief/effect/animation/swift/gauge_4.ani");
	sq_AnimationProc(hitEndEnergy_4);
	sq_drawCurrentFrame(hitEndEnergy_4, x, y, false);
}*/



function energyAppearEffect_1(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local energyAppearEffect_1 = obj.getVar().GetAnimationMap("energyAppearEffect_1", "character/thief/effect/animation/swift/gaugemax_light02.ani");
	sq_AnimationProc(energyAppearEffect_1);
	sq_drawCurrentFrame(energyAppearEffect_1, x, y, false);

	if(obj.getVar("energyAppearEffect").getInt(0) == 1)
	{
		sq_Rewind(energyAppearEffect_1);
		obj.getVar("energyAppearEffect").setInt(0, 0);
	}
}



function energyAppearEffect_2(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local energyAppearEffect_2 = obj.getVar().GetAnimationMap("energyAppearEffect_2", "character/thief/effect/animation/swift/gaugemax_light02.ani");
	sq_AnimationProc(energyAppearEffect_2);
	sq_drawCurrentFrame(energyAppearEffect_2, x, y, false);

	if(obj.getVar("energyAppearEffect").getInt(1) == 1)
	{
		sq_Rewind(energyAppearEffect_2);
		obj.getVar("energyAppearEffect").setInt(1, 0);
	}
}



function energyAppearEffect_3(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local energyAppearEffect_3 = obj.getVar().GetAnimationMap("energyAppearEffect_3", "character/thief/effect/animation/swift/gaugemax_light02.ani");
	sq_AnimationProc(energyAppearEffect_3);
	sq_drawCurrentFrame(energyAppearEffect_3, x, y, false);

	if(obj.getVar("energyAppearEffect").getInt(2) == 1)
	{
		sq_Rewind(energyAppearEffect_3);
		obj.getVar("energyAppearEffect").setInt(2, 0);
	}
}



function energyAppearEffect_4(obj, x, y)
{
	local line_buff_num = 9;
	if(sq_getMyBuffInfoCount() > line_buff_num)
	{
		local line_offset = 20;
		local line_num = sq_getMyBuffInfoCount() / line_buff_num;
		y = y - (line_offset * line_num);
	}

	local energyAppearEffect_4 = obj.getVar().GetAnimationMap("energyAppearEffect_4", "character/thief/effect/animation/swift/gaugemax_light02.ani");
	sq_AnimationProc(energyAppearEffect_4);
	sq_drawCurrentFrame(energyAppearEffect_4, x, y, false);

	if(obj.getVar("energyAppearEffect").getInt(3) == 1)
	{
		sq_Rewind(energyAppearEffect_4);
		obj.getVar("energyAppearEffect").setInt(3, 0);
	}
}