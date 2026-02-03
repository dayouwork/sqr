
//[FLASH]  0 260 20 0 0 127 BOTT
//[SHAKE] 10 180


function checkExecutableSkill_SwordGhost32(obj)
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_SWORD_GHOST_32);
	
	if (isUse)
	{
		obj.sq_AddSetStatePacket(STATE_SWORD_GHOST_32 , STATE_PRIORITY_USER, false);
		return true;
	}
	
	return false;
}

function checkCommandEnable_SwordGhost32(obj)
{
	if (!obj) return false;
	local state = obj.sq_GetState();
	
	if (state == STATE_STAND)
	
		return true;

		return true;
}

function onSetState_SwordGhost32(obj, state, datas, isResetTimer)
{	
	if(!obj) return;
	
		obj.sq_StopMove();
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_InvisibleswordCut);
		obj.sq_SetCurrentAttackInfo(CUSTOM_ATK_InvisibleswordCut);
		local damage = obj.sq_GetBonusRateWithPassive(SKILL_SWORD_GHOST_32 , STATE_SWORD_GHOST_32, 0, 1.0);
		obj.sq_SetCurrentAttackBonusRate(damage);
		obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);

}

function onKeyFrameFlag_SwordGhost32(obj,flagIndex)
{
	if(!obj)
		return false;


		if (flagIndex == 0)
		{
			obj.sq_SetShake(obj,10,180);//?�動
			sq_flashScreen(obj, 0, 20, 260, 180, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		}

		if (flagIndex == 1)
		{

			obj.sq_StartWrite();
			obj.sq_WriteDword(5);
			obj.sq_SendCreatePassiveObjectPacket(24352, 0, 0, 0, 0);
		}
		return true;


}


function onEndCurrentAni_SwordGhost32(obj)
{
	obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
}
