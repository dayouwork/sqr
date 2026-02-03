function checkExecutableSkill_darkflameslash(obj)
{
	if (!obj) return false;
	local isUseSkill = obj.sq_IsUseSkill(SKILL_DARKFLAMESLASH);
	if (isUseSkill)
	{
		sq_IntVectorClear(sq_GetGlobalIntVector());
		sq_IntVectorPush(sq_GetGlobalIntVector(),0);
		sq_AddSetStatePacketActiveObject(obj,STATE_DARKFLAMESLASH, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
		return true;
	}
	return false;
}

function checkCommandEnable_darkflameslash(obj)
{
	if(!obj) return false;
	local state = obj.sq_GetState();
	if(state == STATE_STAND)
		return true;
	if(state == STATE_ATTACK)
	{
		return obj.sq_IsCommandEnable(SKILL_DARKFLAMESLASH);
	}
	return true;
}

function onAttack_darkflameslash(obj, damager, boundingBox, isStuck)
{
	if (!obj) return;
	local subState = obj.getSkillSubState();
	if (subState == 4)
	{
		local x = sq_GetCenterXPos(boundingBox) - sq_GetXPos(damager);
		local z = sq_GetCenterZPos(boundingBox) - sq_GetZPos(damager);
		Common_Image_Als(damager,"character/swordman/effect/animation/darkflameslash/boom/newdfsexpa_eff_01.ani",
			x, -1, z, -0, 100, 1, 1.0);
		Common_Image_Als(damager,"character/swordman/effect/animation/darkflameslash/boom/newdfsexpb_eff_01.ani",
			x, -1, z, -0, 100, 1, 1.0);
		local Cot = damager.getVar("darkflame").get_vector(0);
		if (!Cot)
		{
			damager.getVar("darkflame").clear_vector();
			damager.getVar("darkflame").push_vector(1);
		}else
		if(Cot)
		{
			damager.getVar("darkflame").set_vector(0, Cot + 1);
		}
		sq_EffectLayerAppendage(damager, sq_RGB(0,0,0), 255, 100, 100, 300);
		local Group = sq_GetGroup(damager);
		local Unique = sq_GetUniqueId(damager);
		local damage = obj.sq_GetPowerWithPassive(82, -1, 7, -1, 1.0);
		obj.sq_StartWrite();
		obj.sq_WriteDword(20);
		obj.sq_WriteDword(Group);
		obj.sq_WriteDword(Unique);
		obj.sq_WriteDword(damage.tointeger());
		obj.sq_WriteDword(x);
		obj.sq_WriteDword(z);
		obj.sq_SendCreatePassiveObjectPacket(24398, 0, 0, 0, 0);
	}
}

function onSetState_darkflameslash(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();
	local skilllevel = sq_GetSkillLevel(obj, SKILL_DARKFLAMESLASH);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
		SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	if(subState == 0)
	{
		obj.sq_PlaySound("SM_KALRA_FIN");
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_MINGYANJIAN_READY);
	}
	else if(subState == 1)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_MINGYANJIAN_ONE);
		obj.sq_SetCurrentAttackInfo(ATTACKINFO_MINGYANJIAN_ONE);
		local attackBonusRate = obj.sq_GetBonusRateWithPassive(250 , STATE_DARKFLAMESLASH, 0, 1.0);
		obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
		Common_Image_Als(obj,"character/swordman/effect/animation/darkflameslash/dfsatka01_slash_01_dod.ani",
			-0, -0, -0, -0, 100, 1, 1.0);
		Common_Image_Als(obj,"character/swordman/effect/animation/darkflameslash/dfsatka02_smoke_01.ani",
			-0, -0, -0, -0, 100, 1, 1.0);
	}
	else if(subState == 2)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_MINGYANJIAN_TWO);
		obj.sq_SetCurrentAttackInfo(ATTACKINFO_MINGYANJIAN_TWO);
		local attackBonusRate = obj.sq_GetBonusRateWithPassive(250 , STATE_DARKFLAMESLASH, 1, 1.0);
		obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
		Common_Image_Als(obj,"character/swordman/effect/animation/darkflameslash/dfsatkb01_slash_02_doda.ani",
			-0, -0, -0, -0, 100, 1, 1.0);
		Common_Image_Als(obj,"character/swordman/effect/animation/darkflameslash/dfsatkb02_slash_02_dodb.ani",
			-0, -0, -0, -0, 100, 1, 1.0);
	}
	else if(subState == 3)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_MINGYANJIAN_THREE);
		obj.sq_SetCurrentAttackInfo(ATTACKINFO_MINGYANJIAN_THREE);
		local attackBonusRate = obj.sq_GetBonusRateWithPassive(250 , STATE_DARKFLAMESLASH, 2, 1.0);
		obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
	}
	else if(subState == 4)
	{
		sq_flashScreen(obj, 0, 120, 180, 130, sq_RGB(255, 255, 255), GRAPHICEFFECT_SPACE_DISTORT, ENUM_DRAWLAYER_BOTTOM);//��?
		sq_SetMyShake(obj,5,200);
		obj.sq_PlaySound("DARKFLAME_SLASH_FINISH");
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_MINGYANJIAN_END);
		obj.sq_SetCurrentAttackInfo(ATTACKINFO_MINGYANJIAN_END);
		local attackBonusRate = obj.sq_GetBonusRateWithPassive(250 , STATE_DARKFLAMESLASH, 3, 1.0);
		obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
	}
	local len = 20;
	local leftPress = sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL);
	local rightPress = sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL);
	if(sq_GetDirection(obj) == ENUM_DIRECTION_RIGHT && rightPress) len = 50;
	if(sq_GetDirection(obj) == ENUM_DIRECTION_LEFT && leftPress) len = 50;
	if(sq_GetDirection(obj) == ENUM_DIRECTION_RIGHT && leftPress) len = 0;
	if(sq_GetDirection(obj) == ENUM_DIRECTION_LEFT && rightPress) len = 0;
	local pAni = obj.sq_GetCurrentAni();
	local delay = pAni.getDelaySum(false);
	obj.getVar("darkflameslash").clear_vector();
	obj.getVar("darkflameslash").push_vector(obj.getXPos());
	obj.getVar("darkflameslash").push_vector(sq_GetDistancePos(sq_GetXPos(obj), obj.getDirection(), len));
	obj.getVar("darkflameslash").push_vector(delay);
}

function onProc_darkflameslash(obj)
{
	if(!obj) return;
	local subState = obj.getSkillSubState();
	local pAni = obj.getCurrentAnimation();
	local frmIndex = obj.sq_GetCurrentFrameIndex(pAni);
	local currentT = sq_GetCurrentTime(pAni);
	local starX = obj.getVar("darkflameslash").get_vector(0);
	local maxX = obj.getVar("darkflameslash").get_vector(1);
	local delay = obj.getVar("darkflameslash").get_vector(2);
	local xAccel = sq_GetAccel(starX, maxX, currentT, delay, true);
	if(subState > 0)
		sq_MoveToNearMovablePos(obj, xAccel, sq_GetYPos(obj), sq_GetZPos(obj), sq_GetXPos(obj), sq_GetYPos(obj), sq_GetZPos(obj), 20, -1, 3);
}

function onKeyFrameFlag_darkflameslash(obj, flagIndex)
{
	if(!obj) return;
	local subState = obj.getSkillSubState();
	switch(flagIndex)
	{
		case 1:
			obj.resetHitObjectList();
		break;
	}
	return true;
}

function onEndCurrentAni_darkflameslash(obj)
{
	local subState = obj.getSkillSubState();
	if(subState >= 0 && subState < 3)
	{
		sq_IntVectorClear(sq_GetGlobalIntVector());
		sq_IntVectorPush(sq_GetGlobalIntVector(),subState + 1);
		sq_AddSetStatePacketActiveObject(obj,STATE_DARKFLAMESLASH, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
	}else if(subState == 3)
	{
	local skill_level = sq_GetSkillLevel(obj, 82);
	if(skill_level >0)
		{
		sq_IntVectorClear(sq_GetGlobalIntVector());
		sq_IntVectorPush(sq_GetGlobalIntVector(),4);
		sq_AddSetStatePacketActiveObject(obj,STATE_DARKFLAMESLASH, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
		}
	else if(skill_level == 0)
		{
			obj.sq_AddSetStatePacket(STATE_STAND,STATE_PRIORITY_USER, false);
		}
	}else if(subState == 4)
	{
		obj.sq_AddSetStatePacket(STATE_STAND,STATE_PRIORITY_USER, false);
	}
}