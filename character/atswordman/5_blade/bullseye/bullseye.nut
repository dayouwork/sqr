
function checkExecutableSkill_BullsEye(CQ41NnYYJC)
{
	if (!CQ41NnYYJC) return false;
	local CQcVWFIA6MkKeq = CQ41NnYYJC.sq_IsUseSkill(SKILL_BULLSEYE);
	
	if (CQcVWFIA6MkKeq)
	{
		if(CQ41NnYYJC.sq_GetIntData(SKILL_BULLSEYE, 4) > 0)
			CQ41NnYYJC.endSkillCoolTime(SKILL_RUSTYNAIL);
		CQ41NnYYJC.getVar("deepDuskUse").setBool(0, false);
		CQ41NnYYJC.sq_IntVectClear();
		CQ41NnYYJC.sq_IntVectPush(CQ41NnYYJC.getZPos() > 0 ? 1:0);
		CQ41NnYYJC.sq_AddSetStatePacket(STATE_BULLSEYE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BullsEye(CQi2br6PBig8RH)
{
	if (!CQi2br6PBig8RH) return false;
	return true;
}

function onSetState_BullsEye(CQdn8gWWUw2rlC, CQyjOq8zVsi, CQN5zsLXl4dhz, CQbXOCpIom)
{
	if(!CQdn8gWWUw2rlC) return;
	local CQFAldbQ9HTV = CQdn8gWWUw2rlC.sq_GetVectorData(CQN5zsLXl4dhz, 0);
	CQdn8gWWUw2rlC.setSkillSubState(CQFAldbQ9HTV);
	local CQguLn95w2HFjZ = sq_GetSkillLevel(CQdn8gWWUw2rlC, SKILL_BULLSEYE);

	CQdn8gWWUw2rlC.sq_StopMove();
	CQdn8gWWUw2rlC.sq_ZStop();
	switch(CQFAldbQ9HTV)
	{
	case 0:
		CQdn8gWWUw2rlC.getVar("extraRate").setFloat(0, 0.0);
		CQdn8gWWUw2rlC.sq_PlaySound("BULLSEYE_START");
		CQdn8gWWUw2rlC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BULLSEYEATTACK1_BODY);
		Body5Blade(CQdn8gWWUw2rlC, "BULLSEYEATTACK1_BODY");
		CQdn8gWWUw2rlC.setShowEquipmentLayer(10, false);
		changQingSetAnimationATSwordman(CQdn8gWWUw2rlC, "extraRate");
		
		CQdn8gWWUw2rlC.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_BULLSEYE_LEAP);
		CQdn8gWWUw2rlC.sq_SetCurrentAttackBonusRate(CQdn8gWWUw2rlC.sq_GetBonusRateWithPassive(SKILL_BULLSEYE, STATE_BULLSEYE, 0,1.0));
		CQdn8gWWUw2rlC.getVar("licenseInfo").clear_vector();
		CQdn8gWWUw2rlC.getVar("licenseInfo").push_vector(CQdn8gWWUw2rlC.sq_GetBonusRateWithPassive(SKILL_BULLSEYE, STATE_BULLSEYE, 0,1.0));
		CQdn8gWWUw2rlC.getVar("licenseInfo").push_vector(0);
		CQdn8gWWUw2rlC.getVar("licenseInfo").push_vector(CQdn8gWWUw2rlC.sq_GetBonusRateWithPassive(SKILL_BULLSEYE, STATE_BULLSEYE, 1,1.0));
		
		CQdn8gWWUw2rlC.getVar("pos").clear_vector();
		CQdn8gWWUw2rlC.getVar("pos").push_vector(CQdn8gWWUw2rlC.getXPos());
		CQdn8gWWUw2rlC.getVar("pos").push_vector(sq_GetDistancePos(CQdn8gWWUw2rlC.getXPos(), CQdn8gWWUw2rlC.getDirection(), CQdn8gWWUw2rlC.sq_GetIntData(SKILL_BULLSEYE, 0)));
		CQdn8gWWUw2rlC.getVar("pos").push_vector(CQdn8gWWUw2rlC.getYPos());
		
		local CQoUQEZK1nn = sq_AddDrawOnlyAniFromParent(CQdn8gWWUw2rlC, "character/swordman/effect/animation/atbullseye/attack1/attack1wire_00.ani", 560, 0, 700);
		changQingSetFloatSizeATSwordman(CQoUQEZK1nn, CQdn8gWWUw2rlC.getVar("aniSpeedRate").getFloat(0));
		if(!CQdn8gWWUw2rlC.isMyControlObject()) break;
		sq_flashScreen(CQdn8gWWUw2rlC,200, 800, 200, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		break;
	case 1:
		CQdn8gWWUw2rlC.getVar("extraRate").setFloat(0, 0.0);
		CQdn8gWWUw2rlC.sq_PlaySound("BULLSEYE_START");
		CQdn8gWWUw2rlC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BULLSEYEATTACKAIR_BODY);
		Body5Blade(CQdn8gWWUw2rlC, "BULLSEYEATTACKAIR_BODY");
		CQdn8gWWUw2rlC.setShowEquipmentLayer(10, false);
		changQingSetAnimationATSwordman(CQdn8gWWUw2rlC, "extraRate");
		
		CQdn8gWWUw2rlC.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_BULLSEYE_LEAP);
		CQdn8gWWUw2rlC.sq_SetCurrentAttackBonusRate(CQdn8gWWUw2rlC.sq_GetBonusRateWithPassive(SKILL_BULLSEYE, STATE_BULLSEYE, 0,1.0));
		CQdn8gWWUw2rlC.getVar("licenseInfo").clear_vector();
		CQdn8gWWUw2rlC.getVar("licenseInfo").push_vector(0);
		CQdn8gWWUw2rlC.getVar("licenseInfo").push_vector(CQdn8gWWUw2rlC.sq_GetBonusRateWithPassive(SKILL_BULLSEYE, STATE_BULLSEYE, 0,1.0));
		CQdn8gWWUw2rlC.getVar("licenseInfo").push_vector(CQdn8gWWUw2rlC.sq_GetBonusRateWithPassive(SKILL_BULLSEYE, STATE_BULLSEYE, 1,1.0));
		
		CQdn8gWWUw2rlC.getVar("pos").clear_vector();
		CQdn8gWWUw2rlC.getVar("pos").push_vector(CQdn8gWWUw2rlC.getXPos());
		CQdn8gWWUw2rlC.getVar("pos").push_vector(sq_GetDistancePos(CQdn8gWWUw2rlC.getXPos(), CQdn8gWWUw2rlC.getDirection(), CQdn8gWWUw2rlC.sq_GetIntData(SKILL_BULLSEYE, 0)));
		CQdn8gWWUw2rlC.getVar("pos").push_vector(CQdn8gWWUw2rlC.getYPos());

		local CQJk4LQpYD = CQdn8gWWUw2rlC.getObjectManager().getFieldZPos(0, CQdn8gWWUw2rlC.getYPos(), ENUM_DRAWLAYER_NORMAL);
		local CQoUQEZK1nn = sq_AddDrawOnlyAniFromParent(CQdn8gWWUw2rlC, "character/swordman/effect/animation/atbullseye/attack1_air/bullseyeattackairwire_00.ani", 560, 0, 700);
		changQingSetFloatSizeATSwordman(CQoUQEZK1nn, CQdn8gWWUw2rlC.getVar("aniSpeedRate").getFloat(0));
		
		if(!CQdn8gWWUw2rlC.isMyControlObject()) break;
		sq_flashScreen(CQdn8gWWUw2rlC,200, 300, 200, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		sq_SetMyShake(CQdn8gWWUw2rlC, 6, 150);		
		break;
	case 2:
		CQdn8gWWUw2rlC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BULLSEYEATTACK2_BODY);
		Body5Blade(CQdn8gWWUw2rlC, "BULLSEYEATTACK2_BODY");
		CQdn8gWWUw2rlC.setShowEquipmentLayer(10, true);
		changQingSetAnimationATSwordman(CQdn8gWWUw2rlC, "extraRate");
		local CQaVhvN2hv5U6f = CQdn8gWWUw2rlC.sq_GetIntData(SKILL_BULLSEYE, 6)/100.0;	
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQdn8gWWUw2rlC), CQaVhvN2hv5U6f, CQaVhvN2hv5U6f, CQaVhvN2hv5U6f);
		
		CQdn8gWWUw2rlC.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_BULLSEYE_LAND);
		CQdn8gWWUw2rlC.sq_SetCurrentAttackBonusRate(CQdn8gWWUw2rlC.sq_GetBonusRateWithPassive(SKILL_BULLSEYE, STATE_BULLSEYE, 1,1.0));
		sq_MoveToNearMovablePos(CQdn8gWWUw2rlC, CQdn8gWWUw2rlC.getVar("pos").get_vector(1), CQdn8gWWUw2rlC.getVar("pos").get_vector(2), 0, CQdn8gWWUw2rlC.getXPos(), CQdn8gWWUw2rlC.getYPos(), CQdn8gWWUw2rlC.getZPos(), 800, -1, 3);
		if(!CQdn8gWWUw2rlC.isMyControlObject()) break;
		sq_flashScreen(CQdn8gWWUw2rlC,200, 300, 150, 204, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		break;
	}
}

function getScrollBasisPos_BullsEye(CQ5DGiPpyAE)
{
	if (!CQ5DGiPpyAE) return;
	local CQwohJenX8g87 = CQ5DGiPpyAE.getSkillSubState();

	if (CQ5DGiPpyAE.isMyControlObject())
	{
		local CQZqG5kRmr = sq_GetDistancePos(CQ5DGiPpyAE.getXPos(), CQ5DGiPpyAE.getDirection(), 300);
		local CQzQbxHFDOxJ = CQ5DGiPpyAE.getXPos();
		local CQOzNyuy76LI39 = sq_GetCurrentAnimation(CQ5DGiPpyAE);
		if (CQwohJenX8g87 == 0)	
		{
			if(sq_GetCurrentFrameIndex(CQ5DGiPpyAE) > 4)
			{
				CQzQbxHFDOxJ = sq_GetUniformVelocity(CQzQbxHFDOxJ, CQZqG5kRmr, CQ5DGiPpyAE.sq_GetStateTimer() - CQOzNyuy76LI39.getDelaySum(0, 4), CQOzNyuy76LI39.getDelaySum(4, 6));
				CQ5DGiPpyAE.sq_SetCameraScrollPosition(CQzQbxHFDOxJ, CQ5DGiPpyAE.getYPos(), 0); 
				return true;
			}
		}
		else if (CQwohJenX8g87 == 1)	
		{
			if(sq_GetCurrentFrameIndex(CQ5DGiPpyAE) > 1)
			{
				CQzQbxHFDOxJ = sq_GetUniformVelocity(CQzQbxHFDOxJ, CQZqG5kRmr, CQ5DGiPpyAE.sq_GetStateTimer() - CQOzNyuy76LI39.getDelaySum(0, 1), CQOzNyuy76LI39.getDelaySum(2, 6));
				CQ5DGiPpyAE.sq_SetCameraScrollPosition(CQzQbxHFDOxJ, CQ5DGiPpyAE.getYPos(), 0); 
				return true;
			}
		}
	}
	return false;
}

function onAttack_BullsEye(CQ89yFcYpQq, CQWNd36BNs1UL, CQVGAlJPe4, CQYExrirJm89)
{
	if(!CQ89yFcYpQq || CQYExrirJm89)	return false;
	CQ89yFcYpQq.getVar("licenseInfo").set_vector(CQ89yFcYpQq.getSkillSubState(), 0);
	
	if(CQ89yFcYpQq.getSkillSubState() < 2)
	{
		CQ89yFcYpQq.getVar("pos").set_vector(1, CQWNd36BNs1UL.getXPos());
		CQ89yFcYpQq.getVar("pos").set_vector(2, CQWNd36BNs1UL.getYPos() + 1);
	}
	return true;
}

function onEndCurrentAni_BullsEye(CQSwPSf8RHIMGV)
{
	if(!CQSwPSf8RHIMGV) return;
	if(!CQSwPSf8RHIMGV.isMyControlObject()) return;
	local CQfxx1CXO2k = CQSwPSf8RHIMGV.getSkillSubState();
	switch(CQfxx1CXO2k)
	{
	case 2:
		CQSwPSf8RHIMGV.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 0:
	case 1:
		CQSwPSf8RHIMGV.sq_IntVectClear();
		CQSwPSf8RHIMGV.sq_IntVectPush(2);
		CQSwPSf8RHIMGV.sq_AddSetStatePacket(STATE_BULLSEYE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_BullsEye(CQudXjIs4nGOJ, CQMMewqlnD)
{
	if (!CQudXjIs4nGOJ) return false;
	local CQnJ5Og5CfVi = sq_GetSkillLevel(CQudXjIs4nGOJ, SKILL_BULLSEYE);
	local CQGsaBBaTveqDX = CQudXjIs4nGOJ.getSkillSubState();
	switch(CQGsaBBaTveqDX)
	{
	case 0:
		if(CQMMewqlnD == 404 && CQudXjIs4nGOJ.isMyControlObject())
			sq_SetMyShake(CQudXjIs4nGOJ, 5, 100);
		else if(CQMMewqlnD == 409)
			CQudXjIs4nGOJ.setShowEquipmentLayer(10, true);
		else if(CQMMewqlnD == 410)
		{
			
			sq_CreateDrawOnlyObject(CQudXjIs4nGOJ, "character/swordman/effect/animation/atbullseye/attack1/attack1back_00.ani", ENUM_DRAWLAYER_NORMAL, true);
			changQingSetFloatSizeATSwordman(sq_CreateDrawOnlyObject(CQudXjIs4nGOJ, "character/swordman/effect/animation/atbullseye/attack1/attack1bottom_00.ani", 2, true), CQudXjIs4nGOJ.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQudXjIs4nGOJ, "character/swordman/effect/animation/atbullseye/attack1/attack1front_00.ani", 0, 0, 0), CQudXjIs4nGOJ.getVar("aniSpeedRate").getFloat(0));
		
			if(!CQudXjIs4nGOJ.isMyControlObject()) break;
			sq_SetMyShake(CQudXjIs4nGOJ, 6, 150);
		}
		break;
	case 1:
		if(CQMMewqlnD == 402)
		{
			
			local CQhrkgWqFA4 = sq_CreateDrawOnlyObject(CQudXjIs4nGOJ, "character/swordman/effect/animation/atbullseye/attack1/attack1back_00.ani", ENUM_DRAWLAYER_NORMAL, true);
			sq_setCurrentAxisPos(CQhrkgWqFA4, 2, 0);
			CQhrkgWqFA4 = sq_CreateDrawOnlyObject(CQudXjIs4nGOJ, "character/swordman/effect/animation/atbullseye/attack1/attack1bottom_00.ani", 2, true);
			sq_setCurrentAxisPos(CQhrkgWqFA4, 2, 0);
			changQingSetFloatSizeATSwordman(CQhrkgWqFA4, CQudXjIs4nGOJ.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQudXjIs4nGOJ, "character/swordman/effect/animation/atbullseye/attack1/attack1front_00.ani", 0, 0, -CQudXjIs4nGOJ.getZPos()), CQudXjIs4nGOJ.getVar("aniSpeedRate").getFloat(0));
			
		}
		break;
	case 2:
		if(CQMMewqlnD == 408)
		{
			
			
		}
		else if(CQMMewqlnD == 409)
		{
			
			changQingSetFloatSizeATSwordman(sq_CreateDrawOnlyObject(CQudXjIs4nGOJ, "character/swordman/effect/animation/atbullseye/attack2/attack2bottom_00.ani", 2, true), CQudXjIs4nGOJ.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQudXjIs4nGOJ, "character/swordman/effect/animation/atbullseye/attack2/attack2back_00.ani", 0, -1, 0), CQudXjIs4nGOJ.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQudXjIs4nGOJ, "character/swordman/effect/animation/atbullseye/attack2/attack2front_00.ani", 0, 0, 0), CQudXjIs4nGOJ.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQudXjIs4nGOJ, "character/swordman/effect/animation/atbullseye/attack2/bullseyeattack2_01.ani", 0, 0, 0), CQudXjIs4nGOJ.getVar("aniSpeedRate").getFloat(0));
			
			if(!CQudXjIs4nGOJ.isMyControlObject()) break;
			sq_flashScreen(CQudXjIs4nGOJ,0, 100, 50, 178, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQudXjIs4nGOJ, 15, 200);
		}
		break;
	case 2:
		if(!CQudXjIs4nGOJ.isMyControlObject()) break;
		break;
	}
	return true;
}

function onProcCon_BullsEye(CQqYamlj88ofF)
{
	if(!CQqYamlj88ofF) return;
	local CQKRjs3HQrf2 = CQqYamlj88ofF.getSkillSubState();
	onProcConLicense(CQqYamlj88ofF);
	
}

