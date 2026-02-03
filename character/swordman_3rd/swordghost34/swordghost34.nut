
//[FLASH]  0 260 20 0 0 127 BOTT
//[SHAKE] 10 180


function checkExecutableSkill_SwordGhost34(obj)
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_SWORD_GHOST_34);
	
	if (isUse)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(STATE_SWORD_GHOST_34 , STATE_PRIORITY_IGNORE_FORCE, true);
		return true;

	}
	
	return false;
}

function checkCommandEnable_SwordGhost34(obj)
{
	if (!obj) return false;
	local state = obj.sq_GetState();
	
	if (state == STATE_STAND)
	
		return true;

		return true;

}

function onSetState_SwordGhost34(obj, state, datas, isResetTimer)
{	
	if(!obj) return;
	
	obj.sq_StopMove();
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	if(substate == 0)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_gluttonycrevassebladeslash1);
		obj.sq_SetCurrentAttackInfo(CUSTOM_ATK_gluttonycrevassebladeslash1);
		local damage = obj.sq_GetBonusRateWithPassive(SKILL_SWORD_GHOST_34 , STATE_SWORD_GHOST_34, 0, 1.0);
		obj.sq_SetCurrentAttackBonusRate(damage);

	}
	if(substate == 1)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_gluttonycrevassebladeslash2);
		obj.sq_SetCurrentAttackInfo(CUSTOM_ATK_gluttonycrevassebladeslash2);
		local damage = obj.sq_GetBonusRateWithPassive(SKILL_SWORD_GHOST_34 , STATE_SWORD_GHOST_34, 1, 1.0);
		obj.sq_SetCurrentAttackBonusRate(damage);

	}


}

function onKeyFrameFlag_SwordGhost34(obj,flagIndex)
{
	if(!obj)
		return false;
		local substate = obj.getSkillSubState();

		if (flagIndex == 0)
		{
			sq_flashScreen(obj, 200, 3500, 500, 170, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		}

		if (flagIndex == 1)
		{
				obj.sq_StartWrite();
				obj.sq_WriteDword(14);
				obj.sq_SendCreatePassiveObjectPacket(24352, 0, 314, 0, 73);
		}
		if (flagIndex == 2)
		{
			obj.sq_SetShake(obj,5,100);//?��?
		}
		if (flagIndex == 4)
		{
			obj.sq_SetShake(obj,5,100);//?��?
		}
		if (flagIndex == 5)
		{
			obj.sq_SetShake(obj,5,100);//?��?
				obj.sq_StartWrite();
				obj.sq_WriteDword(12);
				obj.sq_SendCreatePassiveObjectPacket(24352, 0, 314, 0, 74);
		}
		return true;


}


function onEndCurrentAni_SwordGhost34(obj)
{

	local substate = obj.getSkillSubState();

	if(substate == 0)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(1);
		obj.sq_AddSetStatePacket(STATE_SWORD_GHOST_34, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(substate == 1)
	{
	obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}


}
