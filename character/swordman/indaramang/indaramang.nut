function checkExecutableSkill_swordman_indaramang(obj)
{
	if(!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_SWORDMAN_INDARAMANG);
	if(isUse)
	{
		obj.sq_AddSetStatePacket(STATE_SWORDMAN_INDARAMANG, STATE_PRIORITY_USER, false);
		return true;
	}
	return false;
}

function checkCommandEnable_swordman_indaramang(obj)
{
	if(!obj) return false;
	local state = obj.sq_GetState();
	if(state == STATE_STAND)
		return true;
	if(state == STATE_ATTACK)
	{
		return obj.sq_IsCommandEnable(SKILL_SWORDMAN_INDARAMANG); 
	}
	return true;
}

function onSetState_swordman_indaramang(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_SWORDMAN_INDARAMANG);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
	SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onKeyFrameFlag_swordman_indaramang(obj, flagIndex)
{
	if(!obj) return false;
	if(flagIndex == 1)
	{
		local direction = obj.getDirection();
		local xPos = sq_GetDistancePos(obj.getXPos(), direction, 300);
		local yPos = obj.getYPos();
		local zPos = obj.getZPos();
		if(obj.sq_IsMyControlObject())
		{
			local delay = sq_GetCurrentAnimation(obj).getDelaySum(8, 15);
			sq_flashScreen(obj, 0, delay, 150, 80, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			local skill_level = sq_GetSkillLevel(obj, SKILL_SWORDMAN_INDARAMANG);
			local size = sq_GetLevelData(obj, SKILL_SWORDMAN_INDARAMANG, 0, skill_level);
			local LightningProbability = sq_GetLevelData(obj, SKILL_SWORDMAN_INDARAMANG, 4, skill_level);
			local LightningLevel = sq_GetLevelData(obj, SKILL_SWORDMAN_INDARAMANG, 5, skill_level);
			local LightningTime = sq_GetLevelData(obj, SKILL_SWORDMAN_INDARAMANG, 6, skill_level);
			local LightningDamage = sq_GetLevelData(obj, SKILL_SWORDMAN_INDARAMANG, 7, skill_level);
			local BoomDamage = obj.sq_GetBonusRateWithPassive(SKILL_SWORDMAN_INDARAMANG, STATE_SWORDMAN_INDARAMANG, 3, 1.0);
			obj.sq_StartWrite();
			obj.sq_WriteDword(4);
			obj.sq_WriteDword(size);
			obj.sq_WriteDword(BoomDamage);
			obj.sq_WriteDword(LightningProbability);
			obj.sq_WriteDword(LightningLevel);
			obj.sq_WriteDword(LightningTime);
			obj.sq_WriteDword(LightningDamage);
			obj.sq_SendCreatePassiveObjectPacket(24398, 0, 300, 0, 0);
		}
		local pooledObj = sq_CreatePooledObject(sq_CreateAnimation("", "character/swordman/effect/animation/indaramang/attack_wave.ani"), true);
		pooledObj.setCurrentPos(xPos, yPos, zPos);
		sq_SetCurrentDirection(pooledObj, direction);
		pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
		sq_AddObject(obj, pooledObj, OBJECTTYPE_DRAWONLY, false);
	}
	return true;
}

function onEndCurrentAni_swordman_indaramang(obj)
{
	if(!obj) return;
	if(!obj.sq_IsMyControlObject()) return;
	obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
}