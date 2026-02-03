
function checkExecutableSkill_ATGuillotine(CQmt3aHRxq)
{
	if (!CQmt3aHRxq) return false;
	local CQaQukucY = CQmt3aHRxq.sq_IsUseSkill(SKILL_GUILLOTINE);
	
	if (CQaQukucY)
	{
		CQmt3aHRxq.sq_IntVectClear();
		CQmt3aHRxq.sq_IntVectPush(0);
		CQmt3aHRxq.sq_AddSetStatePacket(STATE_GUILLOTINE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ATGuillotine(CQVn9E7P)
{
	if (!CQVn9E7P) return false;
	return true;
}
 
function onSetState_ATGuillotine(CQgzMveO, CQSsP4Sr, CQfIxzWlq6, CQutZWl5FQdU)
{
	if(!CQgzMveO) return;
	local CQMbwD3sx = CQgzMveO.sq_GetVectorData(CQfIxzWlq6, 0);
	CQgzMveO.setSkillSubState(CQMbwD3sx);
	local CQhhZ1Fq = sq_GetSkillLevel(CQgzMveO, SKILL_GUILLOTINE);
	
	switch(CQMbwD3sx)
	{
	case 0:
		CQgzMveO.sq_StopMove();
		if(IsOnDepravitySevenSins(CQgzMveO))
			CQgzMveO.setCurrentAnimation(CQgzMveO.getVar().GetAnimationMap("guillotine_ready_demonization", "character/priest/atanimation/guillotine_ready_demonization.ani"));
		else
			CQgzMveO.sq_SetCurrentAnimation(ANI_6_GUILLOTINE_READY_BODY);
		
		CQgzMveO.sq_SetCurrentAttackInfo(ATK_GUILLOTINE_GRABTRY);
		CQgzMveO.getVar("ATGuillotineGrabPos").clear_vector();
		CQgzMveO.getVar("ATGuillotineGrabDamager").clear_obj_vector();	
		CQgzMveO.getVar("ATGuillotineGrab").setBool(0, false);			
		break;
	case 1:		
		if(IsOnDepravitySevenSins(CQgzMveO))
			CQgzMveO.setCurrentAnimation(CQgzMveO.getVar().GetAnimationMap("guillotine_grab_demonization", "character/priest/atanimation/guillotine_grab_demonization.ani"));
		else
			CQgzMveO.sq_SetCurrentAnimation(ANI_6_GUILLOTINE_GRAB);
		
		CQgzMveO.sq_SetCurrentAttackInfo(ATK_GUILLOTINE_GRAB_FIRST);
		local CQp4wktj1m = CQgzMveO.sq_GetBonusRateWithPassive(SKILL_GUILLOTINE, STATE_GUILLOTINE, 2,1.0);
		CQgzMveO.sq_SetCurrentAttackBonusRate(CQp4wktj1m);
		sq_CreateDrawOnlyObject(CQgzMveO, "character/priest/effect/animation/atguillotine/guillotine_ready_smoke.ani", ENUM_DRAWLAYER_NORMAL, true);
		break;
	case 2:		
		if(IsOnDepravitySevenSins(CQgzMveO))
			CQgzMveO.setCurrentAnimation(CQgzMveO.getVar().GetAnimationMap("guillotine_smash_demonization", "character/priest/atanimation/guillotine_smash_demonization.ani"));
		else
			CQgzMveO.sq_SetCurrentAnimation(ANI_6_GUILLOTINE_SMASH);
		
		CQgzMveO.sq_SetCurrentAttackInfo(ATK_GUILLOTINE_SMASH);
		local CQp4wktj1m = CQgzMveO.sq_GetBonusRateWithPassive(SKILL_GUILLOTINE, STATE_GUILLOTINE, 1,1.0);
		CQgzMveO.sq_SetCurrentAttackBonusRate(CQp4wktj1m);
		break;
	}
	CQgzMveO.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndState_ATGuillotine(CQqPEPLpL, CQKyjNpnhbr)
{
	if(!CQqPEPLpL) return;
	local CQTnHhb1 = CQqPEPLpL.sq_GetIntData(SKILL_GUILLOTINE, 10);
	if(CQKyjNpnhbr != STATE_GUILLOTINE)
	{
		local CQsjUq9F6d = "character/atpriest/_4temptress/guillotine/ap_guillotine.nut";
		local CQ651IXboWgx = CNSquirrelAppendage.sq_AppendAppendage(CQqPEPLpL, CQqPEPLpL, SKILL_GUILLOTINE, false, CQsjUq9F6d, true);
		CQ651IXboWgx.getAppendageInfo().setValidTime(CQTnHhb1);
	}
}

function onEndCurrentAni_ATGuillotine(CQeXnCwfV)
{
	if(!CQeXnCwfV) return;
	if(!CQeXnCwfV.isMyControlObject()) return;
	local CQXAMfjBl8x = CQeXnCwfV.getSkillSubState();
	switch(CQXAMfjBl8x)
	{
	case 0:
		if(!CQeXnCwfV.getVar("ATGuillotineGrab").getBool(0))
		{
			CQeXnCwfV.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
			return;
		}
		CQeXnCwfV.sq_IntVectClear();
		CQeXnCwfV.sq_IntVectPush(CQeXnCwfV.getVar("ATGuillotineGrabDamager").get_obj_vector_size() == 0 ? 2:1);
		CQeXnCwfV.sq_AddSetStatePacket(STATE_GUILLOTINE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 1:
		CQeXnCwfV.sq_IntVectClear();
		CQeXnCwfV.sq_IntVectPush(1);
		CQeXnCwfV.sq_IntVectPush(0);
		CQeXnCwfV.sq_IntVectPush(200);
		CQeXnCwfV.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQeXnCwfV.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	}
}

function onChangeSkillEffect_ATGuillotine(CQxuuUMt, CQPUfEAcdL, CQ9TAZe8e51o)
{
	if(!CQxuuUMt) return;
	if(CQPUfEAcdL != SKILL_GUILLOTINE) return;
	local CQt7cxkP2 = CQ9TAZe8e51o.readDword();
	
}

function onAttack_ATGuillotine(CQBVCtHevJ8, CQvBcFul, CQDFC3cZjU, CQRpeT7auGG5)
{
	if(!CQBVCtHevJ8 || CQRpeT7auGG5)	return false;
	local CQiQ6rKq7 = CQBVCtHevJ8.getSkillSubState();
	if(CQiQ6rKq7 != 0) return false;
	CQBVCtHevJ8.getVar("ATGuillotineGrab").setBool(0, true);
	if(!CQvBcFul.isObjectType(17)) 	return false;
	if(CQBVCtHevJ8.getVar("ATGuillotineGrabDamager").get_obj_vector_size() > 0) return true;
	
	if(sq_IsHoldable(CQBVCtHevJ8,CQvBcFul) && sq_IsGrabable(CQBVCtHevJ8,CQvBcFul) && !sq_IsFixture(CQvBcFul))
	{
		local CQHzsAo4qyV = "character/atpriest/_4temptress/guillotine/ap_guillotine.nut";
		local CQj9TMRHDS = CNSquirrelAppendage.sq_AppendAppendage(CQvBcFul, CQBVCtHevJ8, SKILL_GUILLOTINE, false, CQHzsAo4qyV, true);
		if(!CQj9TMRHDS) return true;
		sq_HoldAndDelayDie(CQvBcFul, CQBVCtHevJ8, true, true, true, 150, 250, CQBVCtHevJ8.getDirection(), CQj9TMRHDS);
		
		local CQENKjVozd4r = CQvBcFul.getZPos() + sq_GetObjectHeight(CQvBcFul)*2/3;
		CQBVCtHevJ8.getVar("ATGuillotineGrabPos").push_vector(CQvBcFul.getXPos());
		CQBVCtHevJ8.getVar("ATGuillotineGrabPos").push_vector(CQvBcFul.getYPos());
		CQBVCtHevJ8.getVar("ATGuillotineGrabPos").push_vector(CQENKjVozd4r);
		
		CQBVCtHevJ8.getVar("ATGuillotineGrabDamager").push_obj_vector(CQvBcFul);
	}
	return true;
}

function onKeyFrameFlag_ATGuillotine(CQ4GmQIhE, CQQEJOqMMPR)
{
	if (!CQ4GmQIhE) return false;
	local CQLwmBgi = CQ4GmQIhE.getSkillSubState();
	local CQlx2RBbKe = sq_GetSkillLevel(CQ4GmQIhE, SKILL_GUILLOTINE);
	switch(CQQEJOqMMPR)
	{
	case 406:	
		if(CQ4GmQIhE.getVar("ATGuillotineGrab").getBool(0) && CQLwmBgi == 0 && CQ4GmQIhE.getVar("ATGuillotineGrabDamager").get_obj_vector_size() > 0)
		{
			CQ4GmQIhE.sq_IntVectClear();
			CQ4GmQIhE.sq_IntVectPush(1);
			CQ4GmQIhE.sq_AddSetStatePacket(STATE_GUILLOTINE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		
		if(CQLwmBgi == 1)	
		{
			if(CQ4GmQIhE.isMyControlObject())
			{
				sq_flashScreen(CQ4GmQIhE,0, 0, 240, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
				sq_SetMyShake(CQ4GmQIhE, 5, 160);
			}
		}
		return true;
	case 404:
		if(IsOnDepravitySevenSins(CQ4GmQIhE) && CQLwmBgi == 0 && CQ4GmQIhE.getVar("ATGuillotineGrab").getBool(0) && CQ4GmQIhE.getVar("ATGuillotineGrabDamager").get_obj_vector_size() > 0)	
		{
			CQ4GmQIhE.sq_IntVectClear();
			CQ4GmQIhE.sq_IntVectPush(1);
			CQ4GmQIhE.sq_AddSetStatePacket(STATE_GUILLOTINE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		return true;
	case 407:
		local CQIdimWfbLKF = "character/priest/effect/animation/atguillotine/gokeff_a.ani";
		sq_AddDrawOnlyAniFromParent(CQ4GmQIhE, CQIdimWfbLKF, 0 , 2,0);
		if(IsOnDepravitySevenSins(CQ4GmQIhE) && CQLwmBgi == 1)
		{
			if(CQ4GmQIhE.isMyControlObject())
			{
				sq_flashScreen(CQ4GmQIhE,0, 0, 240, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
				sq_SetMyShake(CQ4GmQIhE, 5, 160);
			}
		}
		return true;
	}
	return true;
}
