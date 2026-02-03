
function checkExecutableSkill_CometBlade(CQzb9GFXWgOhw7)
{
	if (!CQzb9GFXWgOhw7) return false;
	local CQOhP4vr4i = CQzb9GFXWgOhw7.sq_IsUseSkill(SKILL_COMETBLADE);
	
	if (CQOhP4vr4i)
	{
		CQzb9GFXWgOhw7.sq_IntVectClear();
		CQzb9GFXWgOhw7.sq_IntVectPush(0);
		CQzb9GFXWgOhw7.sq_AddSetStatePacket(STATE_COMETBLADE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_CometBlade(CQ84xl8lnFHV)
{
	if (!CQ84xl8lnFHV) return false;
	return true;
}

function onEndState_CometBlade(CQYZXWZ5CfnNUJ, CQSPwSEsTtBHc)
{
	if(!CQYZXWZ5CfnNUJ) return;
	if(CQSPwSEsTtBHc != STATE_COMETBLADE)
		CQYZXWZ5CfnNUJ.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, true);
	
	if(CQYZXWZ5CfnNUJ.getSkillSubState() == 0)
	{
		local CQfAZ1nQoS = 100.0/CQYZXWZ5CfnNUJ.sq_GetIntData(SKILL_COMETBLADE, 35);
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQYZXWZ5CfnNUJ), CQfAZ1nQoS, CQfAZ1nQoS, CQfAZ1nQoS);
		if(sq_GetIntData(CQYZXWZ5CfnNUJ, SKILL_COMETBLADE, 1) != 0 && CQSPwSEsTtBHc == 0)
			CQYZXWZ5CfnNUJ.setDirection(sq_GetOppositeDirection(CQYZXWZ5CfnNUJ.getDirection()));
	}
}

function onSetState_CometBlade(CQuuwkdj995t, CQMU5wPJwrEnT8, CQnkEPwpHZg, CQG6jNjhY7S8z)
{
	if(!CQuuwkdj995t) return;
	local CQhCHgM1Iw = CQuuwkdj995t.sq_GetVectorData(CQnkEPwpHZg, 0);
	CQuuwkdj995t.setSkillSubState(CQhCHgM1Iw);
	local CQpSUqAF2KLH = sq_GetSkillLevel(CQuuwkdj995t, SKILL_COMETBLADE);

	CQuuwkdj995t.sq_StopMove();
	CQuuwkdj995t.sq_ZStop();
	switch(CQhCHgM1Iw)
	{
	case 0:
		CQuuwkdj995t.sq_SetCurrentAnimation(ATSWORDMAN_ANI_COMETBLADE03ATKB_BODY);
		CQuuwkdj995t.sq_SetStaticMoveInfo(0, 1400, 1400, false);	
		CQuuwkdj995t.sq_SetMoveDirection(CQuuwkdj995t.getDirection(), ENUM_DIRECTION_NEUTRAL);
		CQuuwkdj995t.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_COMETBLADECUT);
		CQuuwkdj995t.sq_SetCurrentAttackBonusRate(CQuuwkdj995t.sq_GetBonusRateWithPassive(SKILL_COMETBLADE, STATE_COMETBLADE, 1,1.0));
		sq_AddDrawOnlyAniFromParent(CQuuwkdj995t, "character/swordman/effect/animation/atcometblade/cutsmoke.ani", 0, 0, 0);
		CQuuwkdj995t.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON,false);
		local CQ3i1IrbtkqIj6 = CQuuwkdj995t.sq_GetIntData(SKILL_COMETBLADE, 35)/100.0;
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQuuwkdj995t), CQ3i1IrbtkqIj6, CQ3i1IrbtkqIj6, CQ3i1IrbtkqIj6);
		break;
	case 1:
		CQuuwkdj995t.sq_SetCurrentAnimation(ATSWORDMAN_ANI_COMETBLADE02ATKA_BODY);
		CQuuwkdj995t.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_COMETBLADESTARTMOTION);
		CQuuwkdj995t.sq_SetCurrentAttackBonusRate(CQuuwkdj995t.sq_GetBonusRateWithPassive(SKILL_COMETBLADE, STATE_COMETBLADE, 2,1.0));
		break;
	case 2:
		CQuuwkdj995t.sq_SetCurrentAnimation(ATSWORDMAN_ANI_COMETBLADE04ATKLIFT_BODY);
		CQuuwkdj995t.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_COMETBLADEFINISHLIFT);
		CQuuwkdj995t.sq_SetCurrentAttackBonusRate(CQuuwkdj995t.sq_GetBonusRateWithPassive(SKILL_COMETBLADE, STATE_COMETBLADE, 2,1.0));
		CQuuwkdj995t.getVar("pos").clear_vector();
		CQuuwkdj995t.getVar("pos").push_vector(CQuuwkdj995t.getXPos());
		CQuuwkdj995t.getVar("pos").push_vector(sq_GetDistancePos(CQuuwkdj995t.getXPos(), CQuuwkdj995t.getDirection(), -100));
		sq_AddDrawOnlyAniFromParent(CQuuwkdj995t, "character/swordman/effect/animation/atcometblade/startattacksmoke.ani", 0, 0, 0);
		break;
	case 3:
		CQuuwkdj995t.sq_SetCurrentAnimation(ATSWORDMAN_ANI_COMETBLADE04ATKFIXSWORD_BODY);
		CQuuwkdj995t.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_COMETBLADEFINISHFIXSWORD);
		CQuuwkdj995t.sq_SetCurrentAttackBonusRate(CQuuwkdj995t.sq_GetBonusRateWithPassive(SKILL_COMETBLADE, STATE_COMETBLADE, 2,1.0));
		CQuuwkdj995t.getVar("pos").clear_vector();
		CQuuwkdj995t.getVar("pos").push_vector(CQuuwkdj995t.getXPos());
		CQuuwkdj995t.getVar("pos").push_vector(sq_GetDistancePos(CQuuwkdj995t.getXPos(), CQuuwkdj995t.getDirection(), -100));
		break;
	case 4:	
		CQuuwkdj995t.sq_SetCurrentAnimation(ATSWORDMAN_ANI_COMETBLADE04ATKREADYSMASH_BODY);
		CQuuwkdj995t.getVar("pos").clear_vector();
		CQuuwkdj995t.getVar("pos").push_vector(CQuuwkdj995t.getXPos());
		CQuuwkdj995t.getVar("pos").push_vector(sq_GetDistancePos(CQuuwkdj995t.getXPos(), CQuuwkdj995t.getDirection(), -200));
		break;
	case 5:
		CQuuwkdj995t.sq_SetCurrentAnimation(ATSWORDMAN_ANI_COMETBLADE04ATKSMASH_BODY);
		CQuuwkdj995t.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_COMETBLADEFINISHSMASH);
		CQuuwkdj995t.sq_SetCurrentAttackBonusRate(CQuuwkdj995t.sq_GetBonusRateWithPassive(SKILL_COMETBLADE, STATE_COMETBLADE, 3,1.0));
		sq_AddDrawOnlyAniFromParent(CQuuwkdj995t, "character/swordman/effect/animation/atcometblade/finishfixsword_eff2_a.ani", 0, 0, -CQuuwkdj995t.getZPos());
		sq_CreateParticle("character/swordman/effect/particle/atcometbladefinishleaf.ptl",CQuuwkdj995t,-200,0,0,false,25,100,10);		
		sq_CreateParticle("character/swordman/effect/particle/atcometbladefinishleaf.ptl",CQuuwkdj995t,0,0,-100,false,25,100,10);		
		sq_CreateParticle("character/swordman/effect/particle/atcometbladefinishleaf.ptl",CQuuwkdj995t,200,0,-200,false,25,100,10);	
		break;
	}
	CQuuwkdj995t.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_CometBlade(CQqqnC6fZq1)
{
	if(!CQqqnC6fZq1) return;
	if(!CQqqnC6fZq1.isMyControlObject()) return;
	local CQKlMfJBUHyn5 = CQqqnC6fZq1.getSkillSubState();
	switch(CQKlMfJBUHyn5)
	{
	case 0:
	case 1:
	case 5:
		CQqqnC6fZq1.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQqqnC6fZq1.sq_IntVectClear();
		CQqqnC6fZq1.sq_IntVectPush(CQKlMfJBUHyn5 + 1);
		CQqqnC6fZq1.sq_AddSetStatePacket(STATE_COMETBLADE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_CometBlade(CQT8unitSg)
{
	if(!CQT8unitSg) return;
	local CQsBfEYc7iI8 = CQT8unitSg.getSkillSubState();
	switch(CQsBfEYc7iI8)
	{
	case 2:
		local CQ6FSZ78pFkN1Z = CQT8unitSg.getVar("pos").get_vector(0);
		local CQepc8KPNfG = CQT8unitSg.getVar("pos").get_vector(1);
		local CQXQCvmextvL2 = sq_GetCurrentAnimation(CQT8unitSg);
		local CQxzcoRlJV = CQXQCvmextvL2.getDelaySum(0, 6);
		local CQP9CJVZR9ei = CQT8unitSg.sq_GetStateTimer();
		local CQ9Nr6OaOr4qBK = sq_GetUniformVelocity(CQ6FSZ78pFkN1Z, CQepc8KPNfG, CQP9CJVZR9ei, CQxzcoRlJV);
		if(CQT8unitSg.isMovablePos(CQ9Nr6OaOr4qBK, CQT8unitSg.getYPos()))
			sq_setCurrentAxisPos(CQT8unitSg, 0, CQ9Nr6OaOr4qBK);
		local CQvM6xQT3ZozL = sq_GetUniformVelocity(0, 200, CQP9CJVZR9ei, CQxzcoRlJV);
		sq_setCurrentAxisPos(CQT8unitSg, 2, CQvM6xQT3ZozL);
		break;
	case 3:
		local CQ6FSZ78pFkN1Z = CQT8unitSg.getVar("pos").get_vector(0);
		local CQepc8KPNfG = CQT8unitSg.getVar("pos").get_vector(1);
		local CQXQCvmextvL2 = sq_GetCurrentAnimation(CQT8unitSg);
		local CQxzcoRlJV = CQXQCvmextvL2.getDelaySum(0, 0);
		local CQP9CJVZR9ei = CQT8unitSg.sq_GetStateTimer();
		local CQ9Nr6OaOr4qBK = sq_GetUniformVelocity(CQ6FSZ78pFkN1Z, CQepc8KPNfG, CQP9CJVZR9ei, CQxzcoRlJV);
		if(CQT8unitSg.isMovablePos(CQ9Nr6OaOr4qBK, CQT8unitSg.getYPos()))
			sq_setCurrentAxisPos(CQT8unitSg, 0, CQ9Nr6OaOr4qBK);
		local CQvM6xQT3ZozL = sq_GetUniformVelocity(200, 100, CQP9CJVZR9ei, CQxzcoRlJV);
		sq_setCurrentAxisPos(CQT8unitSg, 2, CQvM6xQT3ZozL);
		break;
	case 4:
		local CQ6FSZ78pFkN1Z = CQT8unitSg.getVar("pos").get_vector(0);
		local CQepc8KPNfG = CQT8unitSg.getVar("pos").get_vector(1);
		local CQXQCvmextvL2 = sq_GetCurrentAnimation(CQT8unitSg);
		local CQxzcoRlJV = CQXQCvmextvL2.getDelaySum(0, 1);
		local CQP9CJVZR9ei = CQT8unitSg.sq_GetStateTimer();
		local CQ9Nr6OaOr4qBK = sq_GetUniformVelocity(CQ6FSZ78pFkN1Z, CQepc8KPNfG, CQP9CJVZR9ei, CQxzcoRlJV);
		if(CQT8unitSg.isMovablePos(CQ9Nr6OaOr4qBK, CQT8unitSg.getYPos()))
			sq_setCurrentAxisPos(CQT8unitSg, 0, CQ9Nr6OaOr4qBK);
		local CQvM6xQT3ZozL = sq_GetUniformVelocity(100, 200, CQP9CJVZR9ei, CQxzcoRlJV);
		sq_setCurrentAxisPos(CQT8unitSg, 2, CQvM6xQT3ZozL);
		break;
	case 5:
		local CQXQCvmextvL2 = sq_GetCurrentAnimation(CQT8unitSg);
		local CQxzcoRlJV = CQXQCvmextvL2.getDelaySum(0, 0);
		local CQP9CJVZR9ei = CQT8unitSg.sq_GetStateTimer();
		local CQvM6xQT3ZozL = sq_GetUniformVelocity(200, 0, CQP9CJVZR9ei, CQxzcoRlJV);
		sq_setCurrentAxisPos(CQT8unitSg, 2, CQvM6xQT3ZozL);
		break;
	}
}

function onKeyFrameFlag_CometBlade(CQd6L5l3HjT, CQvCQz3Efp)
{
	if (!CQd6L5l3HjT) return false;
	local CQDSLtomIHn = sq_GetSkillLevel(CQd6L5l3HjT, SKILL_COMETBLADE);
	local CQRiQDvg3gBYY = CQd6L5l3HjT.getSkillSubState();
	switch(CQRiQDvg3gBYY)
	{
	case 0:
		switch(CQvCQz3Efp)
		{
		case 400:
			if(!CQd6L5l3HjT.isMyControlObject()) break;
			sq_flashScreen(CQd6L5l3HjT,50, 200, 400, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQd6L5l3HjT, 10, 200);
			break;
		case 407:	
			CQd6L5l3HjT.sq_StopMove();
			break;
		}
		break;
	case 1:
		if(sq_GetCurrentFrameIndex(CQd6L5l3HjT) <= 22)
			CQd6L5l3HjT.resetHitObjectList();
		if(CQvCQz3Efp == 422 && CQd6L5l3HjT.isMyControlObject())
		{
			sq_flashScreen(CQd6L5l3HjT,50, 100, 300, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQd6L5l3HjT, 5, 100);
		}
		break;
	case 3:
		switch(CQvCQz3Efp)
		{
		case 401:	
			if(!CQd6L5l3HjT.isMyControlObject()) break;
			sq_flashScreen(CQd6L5l3HjT,30, 150, 200, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQd6L5l3HjT, 10, 200);
			break;
		case 402:	
			sq_AddDrawOnlyAniFromParent(CQd6L5l3HjT, "character/swordman/effect/animation/atcometblade/finishfixsword.ani", 0, 0, -CQd6L5l3HjT.getZPos());
			local CQim328Gvu = sq_CreateDrawOnlyObject(CQd6L5l3HjT, "character/swordman/effect/animation/atcometblade/finishfloor_00.ani", 2, true);
			sq_setCurrentAxisPos(CQim328Gvu, 2, 0);
			break;
		}
		break;
	case 5:
		switch(CQvCQz3Efp)
		{
		case 401:	
			sq_AddDrawOnlyAniFromParent(CQd6L5l3HjT, "character/swordman/effect/animation/atcometblade/liftattackeffect.ani", 0, 0, 0);
			sq_AddDrawOnlyAniFromParent(CQd6L5l3HjT, "character/swordman/effect/animation/atcometblade/finishsmokesmash.ani", 0, 0, -CQd6L5l3HjT.getZPos());
			if(!CQd6L5l3HjT.isMyControlObject()) break;
			sq_flashScreen(CQd6L5l3HjT,30, 150, 250, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQd6L5l3HjT, 20, 200);
			break;
		case 402:	
			local CQim328Gvu = sq_CreateDrawOnlyObject(CQd6L5l3HjT, "character/swordman/effect/animation/atcometblade/cometbladewave_eff_00.ani", 2, true);
			sq_setCurrentAxisPos(CQim328Gvu, 0, sq_GetDistancePos(CQd6L5l3HjT.getXPos(), CQd6L5l3HjT.getDirection(), 200));
			sq_setCurrentAxisPos(CQim328Gvu, 2, 0);
			break;
		}
		break;
	}
	return true;
}

function onProcCon_CometBlade(CQU7hepvjfEClZ)
{
	if(!CQU7hepvjfEClZ) return;
	local CQHVGAbNutb = CQU7hepvjfEClZ.getSkillSubState();
	switch(CQHVGAbNutb)
	{
	case 0:
	case 1:
		if(sq_GetIntData(CQU7hepvjfEClZ, SKILL_COMETBLADE, 1) != 0)		
		{
			if(sq_GetCurrentFrameIndex(CQU7hepvjfEClZ) > 17)
				CQU7hepvjfEClZ.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
			break;
		}
		if(sq_GetCurrentFrameIndex(CQU7hepvjfEClZ) >= (CQHVGAbNutb == 0 ? 8:25))
		{
			CQU7hepvjfEClZ.setSkillCommandEnable(SKILL_COMETBLADE, true);
			local CQjDnMBS7CVHz = CQU7hepvjfEClZ.sq_IsEnterSkill(SKILL_COMETBLADE);
			sq_SetKeyxEnable(CQU7hepvjfEClZ, E_ATTACK_COMMAND, true);
			if(CQjDnMBS7CVHz != -1 || sq_IsEnterCommand(CQU7hepvjfEClZ, E_ATTACK_COMMAND))
			{
				CQU7hepvjfEClZ.sq_IntVectClear();
				CQU7hepvjfEClZ.sq_IntVectPush(CQHVGAbNutb == 0 ? 2:CQHVGAbNutb + 1);
				CQU7hepvjfEClZ.sq_AddSetStatePacket(STATE_COMETBLADE, STATE_PRIORITY_IGNORE_FORCE, true);
			}
		}
		break;
	}
	
}
