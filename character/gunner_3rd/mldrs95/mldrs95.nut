function checkExecutableSkill_MLDRS95(obj)  
{
	if (!obj) return false;
		local isUseSkill = obj.sq_IsUseSkill(SKILL_MLDRS95);
		if (isUseSkill)
		{
		obj.sq_AddSetStatePacket(STATE_MLDRS95, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
		}
		return false;
}

function checkCommandEnable_MLDRS95(obj)
{

		return true;

}

function onSetState_MLDRS95(obj, state, datas, isResetTimer)
{


	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	local skilllevel = sq_GetSkillLevel(obj, SKILL_MLDRS95);
	local isMyControlObject = obj.sq_IsMyControlObject();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_MLDRS95);
		obj.getVar("pos").clear_vector();
		obj.getVar("pos").set_vector(0, obj.getXPos());
		obj.getVar("pos").set_vector(1, obj.getYPos());
		obj.getVar("pos").set_vector(2, obj.getZPos());

	obj.getVar("flag").clear_vector();
	obj.getVar("flag").push_vector(0);

}

function onKeyFrameFlag_MLDRS95(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	local posX = obj.getXPos();
	local posY = obj.getYPos();
	local posZ = obj.getZPos();
	local dir = sq_GetDirection(obj);

		if(flagIndex == 0 )
		{

		return true;
		}else if(flagIndex == 8 )
		{
		obj.sq_AddStateLayerAnimation(0, obj.sq_CreateCNRDAnimation("effect/animation/mldrs-95/mldrs-95shotb_00.ani"), 0, 0);
		return true;
		}else if(flagIndex == 9 )
		{
		local size = 100;
		locakonhit(obj, "character/gunner/effect/animation/mldrs-95/mldrs-95shotc_07.ani", 0, 0, 0, 0, size, 0, 2, 1.0, 0);
		obj.sq_AddStateLayerAnimation(0, obj.sq_CreateCNRDAnimation("effect/animation/mldrs-95/mldrs-95shotc_00.ani"), 0, 0);
		local attackBonusRate = 0;
		attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_MLDRS95, STATE_MLDRS95, 1, 1.0);
		local attackBonusRate2 = 0;
		attackBonusRate2 = obj.sq_GetBonusRateWithPassive(SKILL_MLDRS95, STATE_MLDRS95, 1, 1.0);
		obj.sq_StartWrite();
		obj.sq_WriteDword(attackBonusRate);
		obj.sq_WriteDword(6);
		obj.sq_WriteDword(attackBonusRate2);
		obj.sq_SendCreatePassiveObjectPacket(24328, 0, 114, 0, 0);
		return true;
		}else if(flagIndex == 10 )
		{

		return true;
		}else if(flagIndex == 11 )
		{

		return true;
		}else if(flagIndex == 12 )
		{

		return true;
		}
}







function onEndCurrentAni_MLDRS95(obj)
{

	local substate = obj.getSkillSubState();

	obj.sq_AddSetStatePacket(STATE_STAND,STATE_PRIORITY_USER, false);
}

