
//[FLASH]  0 260 20 0 0 127 BOTT
//[SHAKE] 10 180


function checkExecutableSkill_SwordGhost38(obj)
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_SWORD_GHOST_38);
	
	if (isUse)
	{
		sq_flashScreen(obj, 200, 1500, 200, 180, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(1);
		obj.sq_AddSetStatePacket(STATE_SWORD_GHOST_38 , STATE_PRIORITY_IGNORE_FORCE, true);
		return true;

	}
	
	return false;
}

function checkCommandEnable_SwordGhost38(obj)
{
	if (!obj) return false;
	local state = obj.sq_GetState();
	
	if (state == STATE_STAND)
	
		return true;

		return true;

}

function onSetState_SwordGhost38(obj, state, datas, isResetTimer)
{	
	if(!obj) return;
	
	obj.sq_StopMove();
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	if(substate == 0)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_rampantmadnessattackb_body);
	}
	if(substate == 1)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_rampantmadnessattackb_body);
	}
	if(substate == 2)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_rampantmadnessattackc_body);

	}

}

function onKeyFrameFlag_SwordGhost38(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	local ani = obj.getCurrentAnimation();
	local delay = ani.getDelaySum(false);
	local ndelay = ani.getDelaySum(false);
	local speed = delay.tofloat() / ndelay.tofloat();
	if(substate == 0)
	{
		if (flagIndex == 4)
		{
			sq_flashScreen(obj, 0, 50, 80, 150, sq_RGB(255,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			obj.sq_SetShake(obj,8,160);
			obj.sq_StartWrite();
			obj.sq_WriteDword(23);
			obj.sq_SendCreatePassiveObjectPacket(24352, 0, 93, 1, 0);
			Common_Image_Als(obj,"character/swordman/effect/animation/rampantmadness/rampantmadnessattackcbottom_00.ani", 0, -1, 0, 0, 100, 0, speed);
		}
	}
	else if(substate == 1)
	{
		if (flagIndex == 4)
		{
			sq_flashScreen(obj, 0, 50, 80, 150, sq_RGB(255,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			obj.sq_SetShake(obj,8,160);
			obj.sq_StartWrite();
			obj.sq_WriteDword(24);
			obj.sq_SendCreatePassiveObjectPacket(24352, 0, 93, 1, 0);
			Common_Image_Als(obj,"character/swordman/effect/animation/rampantmadness/rampantmadnessattackcbottom_00.ani", 0, -1, 0, 0, 100, 0, speed);
		}
	}
	else if(substate == 2)
	{
		if (flagIndex == 6)
		{
			sq_flashScreen(obj, 0, 50, 150, 150, sq_RGB(255,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			obj.sq_SetShake(obj,10,300);
			obj.sq_StartWrite();
			obj.sq_WriteDword(25);
			obj.sq_SendCreatePassiveObjectPacket(24352, 0, 325, 1, 110);
			Common_Image_Als(obj,"character/swordman/effect/animation/rampantmadness/rampantmadnessattackcbottom_00.ani", 0, -1, 0, 0, 100, 0, speed);
		}
	}
	return true;
}


function onEndCurrentAni_SwordGhost38(obj)
{

	local substate = obj.getSkillSubState();

	if(substate == 0)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(1);
		obj.sq_AddSetStatePacket(STATE_SWORD_GHOST_38, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	else if(substate == 1)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(2);
		obj.sq_AddSetStatePacket(STATE_SWORD_GHOST_38, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	else if(substate == 2)
	{
	obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}