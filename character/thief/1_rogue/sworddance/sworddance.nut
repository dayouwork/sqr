//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////








function checkCommandEnable_sworddance(obj)
{
	return true;
}



function checkExecutableSkill_sworddance(obj)
{
	if(!obj) return false;

	local isUse = obj.sq_IsUseSkill(SKILL_SWORDDANCE);
	if(isUse)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(STATE_SWORDDANCE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}



function onSetState_sworddance(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();

	switch(subState)
	{
		case 0:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_SWORDDANCE1);
			obj.sq_PlaySound("TF_BLADEGUST");

			local hitEndCount = obj.getVar("hitEndCount").getInt(0);
			obj.sq_SetCurrentAttackInfo(ATTACKINFO_SWORDDANCE_1);
			setChrHitEndAttackBonusRate(obj, 9, 9 + hitEndCount, SKILL_SWORDDANCE, 0);
		break;
		case 1:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_SWORDDANCE2);
			obj.sq_PlaySound("TF_HITEND_01");

			local hitEndCount = obj.getVar("hitEndCount").getInt(0);
			if(hitEndCount > 0)
			{
				obj.getVar("hitEndCount").setInt(0, hitEndCount - 1);
				obj.getVar("appearEffect").setInt(0, 1);
				obj.getVar("appearEffect").setInt(1, 1);
				obj.getVar("appearEffect").setInt(2, 1);
				obj.getVar("appearEffect").setInt(3, 1);
				obj.getVar("appearEffect").setInt(4, 1);
				obj.getVar("appearEffect").setInt(5, 1);
				obj.getVar("appearEffect").setInt(6, 1);
			}

			obj.sq_SetCurrentAttackInfo(ATTACKINFO_SWORDDANCE_2);
			setChrHitEndAttackBonusRate(obj, 9, 9 + hitEndCount, SKILL_SWORDDANCE, 1);
			local hitEndEffect = sq_AddDrawOnlyAniFromParent(obj, "character/thief/effect/animation/linkedblastup.ani", 0, 0, 50);
		break;
	}
}



function onEndCurrentAni_sworddance(obj)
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
			obj.sq_IntVectClear();
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}



function onProc_sworddance(obj)
{
	if(!obj) return;

	local subState = obj.getSkillSubState();
	local pAni = sq_GetCurrentAnimation(obj);
	switch(subState)
	{
		case 0:
		case 1:
			local xSpeed = sq_GetIntData(obj, SKILL_SWORDDANCE, 0);
			local ySpeed = sq_GetIntData(obj, SKILL_SWORDDANCE, 1);
			xSpeed = xSpeed.tofloat();
			ySpeed = ySpeed.tofloat();
			if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL))
				sq_SetVelocity(obj, 0, -xSpeed);
			else if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL))
				sq_SetVelocity(obj, 0, xSpeed);
			if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_UP, ENUM_SUBKEY_TYPE_ALL))
				sq_SetVelocity(obj, 1, -ySpeed);
			else if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_DOWN, ENUM_SUBKEY_TYPE_ALL))
				sq_SetVelocity(obj, 1, ySpeed);
		break;
	}
	return true;
}



function onProcCon_sworddance(obj)
{
	if(!obj) return;

	local subState = obj.getSkillSubState();
	local pAni = obj.getCurrentAnimation();
	local frameIndex = sq_GetAnimationFrameIndex(pAni);
	local hitEndCount = obj.getVar("hitEndCount").getInt(0);

	switch(subState)
	{
		case 0:
		case 1:
			if(frameIndex >= 4 && hitEndCount > 0)
			{
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(1);
					obj.sq_AddSetStatePacket(STATE_SWORDDANCE, STATE_PRIORITY_IGNORE_FORCE, true);
			}
		break;
	}
}


