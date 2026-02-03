
function checkExecutableSkill_TalismanOfLightning(CQhJ3WUPCFO4)
{
	if (!CQhJ3WUPCFO4) return false;
	if(IsOnDepravitySevenSins(CQhJ3WUPCFO4)) return false;
	
	local CQpsoDMxq = CQhJ3WUPCFO4.sq_IsUseSkill(SKILL_TALISMANOFLIGHTNING);
	
	if (CQpsoDMxq)
	{
		CQhJ3WUPCFO4.sq_IntVectClear();
		CQhJ3WUPCFO4.sq_IntVectPush(0);
		CQhJ3WUPCFO4.sq_AddSetStatePacket(STATE_TALISMANOFLIGHTNING, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_TalismanOfLightning(CQ3Wg2A7FbJ)
{
	if (!CQ3Wg2A7FbJ) return false;
	if(IsOnDepravitySevenSins(CQ3Wg2A7FbJ)) return false;
	
	return true;
}

function onSetState_TalismanOfLightning(CQmvokeZxSnp, CQJggekea, CQk3FA2T1Yr, CQaLvND4)
{
	if(!CQmvokeZxSnp) return;
	local CQ5OBhYaL7 = CQmvokeZxSnp.sq_GetVectorData(CQk3FA2T1Yr, 0);
	CQmvokeZxSnp.setSkillSubState(CQ5OBhYaL7);
	local CQwttq7mgwg6 = sq_GetSkillLevel(CQmvokeZxSnp, SKILL_TALISMANOFLIGHTNING);

	switch(CQ5OBhYaL7)
	{
	case 0:
		CQmvokeZxSnp.sq_StopMove();
		CQmvokeZxSnp.sq_SetCurrentAnimation(ANI_ATPRIEST_TALISMANOFLIGHTNING_CAST_BODY);
		if(IsOnHolyFlame(CQmvokeZxSnp))
			CQmvokeZxSnp.sq_AddStateLayerAnimation(4,CQmvokeZxSnp.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/talismanoflightning_cast_body.ani"), 0, 0);
		break;
	case 1:
		local CQZb9IKhP = sq_getGrowType(CQmvokeZxSnp) == 3 ? ANI_ATPRIEST_TALISMANOFLIGHTNING_SHOT_BODY:ANI_ATPRIEST_TALISMANOFLIGHTNING_SHOT_BODY_MIKO;
		CQmvokeZxSnp.sq_SetCurrentAnimation(CQZb9IKhP);
		if(IsOnHolyFlame(CQmvokeZxSnp))
			CQmvokeZxSnp.sq_AddStateLayerAnimation(4,CQmvokeZxSnp.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/talismanoflightning_shot_body.ani"), 0, 0);
		break;
	}
	CQmvokeZxSnp.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_TalismanOfLightning(CQ8hPVoH55c)
{
	if(!CQ8hPVoH55c) return;
	if(!CQ8hPVoH55c.isMyControlObject()) return;
	local CQW48Yviiq = CQ8hPVoH55c.getSkillSubState();
	switch(CQW48Yviiq)
	{
	case 1:
		CQ8hPVoH55c.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ8hPVoH55c.sq_IntVectClear();
		CQ8hPVoH55c.sq_IntVectPush(CQW48Yviiq + 1);
		CQ8hPVoH55c.sq_AddSetStatePacket(STATE_TALISMANOFLIGHTNING, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_TalismanOfLightning(CQVZOi8gVHqW, CQYXzJIMl)
{
	if (!CQVZOi8gVHqW) return false;
	local CQSAZ5qDGUu = sq_GetSkillLevel(CQVZOi8gVHqW, SKILL_TALISMANOFLIGHTNING);
	switch(CQYXzJIMl)
	{
	case 402:
		if(CQVZOi8gVHqW.isMyControlObject())
		{
			local CQfuwxhv = CQVZOi8gVHqW.sq_GetBonusRateWithPassive(SKILL_TALISMANOFLIGHTNING, STATE_TALISMANOFLIGHTNING, 0,1.0);
			local CQum4tNdef = sq_getGrowType(CQVZOi8gVHqW) == 3 ? CQVZOi8gVHqW.sq_GetIntData(SKILL_TALISMANOFLIGHTNING, 3):0;
			local CQMTEFPV2bkG = CQVZOi8gVHqW.sq_GetIntData(SKILL_TALISMANOFLIGHTNING, 1);
			CQVZOi8gVHqW.sq_StartWrite();
			CQVZOi8gVHqW.sq_WriteDword(SKILL_TALISMANOFLIGHTNING);
			CQVZOi8gVHqW.sq_WriteDword(CQum4tNdef + 100);
			CQVZOi8gVHqW.sq_WriteDword(CQfuwxhv);
			CQVZOi8gVHqW.sq_SendCreatePassiveObjectPacket(24382, 0, CQMTEFPV2bkG, 0, 0);
		}
		return true;
	}
	return true;
}


function po_setCustomData_TalismanOfLightning(CQn7j3wWv, CQGVET4xO9b)
{
	local CQhDhrG7 = CQn7j3wWv.getCustomAnimation(1);
	local CQpoGSyIyP = CQGVET4xO9b.readDword() / 100.0;
    CQhDhrG7.setImageRateFromOriginal(CQpoGSyIyP, CQpoGSyIyP);
    CQhDhrG7.setAutoLayerWorkAnimationAddSizeRate(CQpoGSyIyP);
    sq_SetAttackBoundingBoxSizeRate(CQhDhrG7, CQpoGSyIyP, CQpoGSyIyP, CQpoGSyIyP);
    CQn7j3wWv.setCurrentAnimation(CQhDhrG7);
	local CQ3qnMxw674l = sq_GetCustomAttackInfo(CQn7j3wWv, 1);
    sq_SetCurrentAttackBonusRate(CQ3qnMxw674l, CQGVET4xO9b.readDword());
	sq_SetCurrentAttackInfo(CQn7j3wWv, CQ3qnMxw674l);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFLIGHTNING, po_setCustomData_TalismanOfLightning);


function po_onEndCurrentAni_TalismanOfLightning(CQqlMj5Tm)
{
	if(CQqlMj5Tm.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQqlMj5Tm);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFLIGHTNING,po_onEndCurrentAni_TalismanOfLightning);


function po_onKeyFrameFlag_TalismanOfLightning(CQQUfCDeBu, CQIcZrOaM)
{
	if(CQIcZrOaM == 400 && CQQUfCDeBu.isMyControlObject())
	{
		sq_flashScreen(CQQUfCDeBu,0, 0, 25, 30, sq_RGB(255, 255, 255), 1, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQQUfCDeBu, 2, 50);
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFLIGHTNING,po_onKeyFrameFlag_TalismanOfLightning);
