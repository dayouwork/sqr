
function checkExecutableSkill_ShowDown(CQYU5w6eBEmU)
{
	if (!CQYU5w6eBEmU) return false;
	local CQSkaPJlwKMlxG = CQYU5w6eBEmU.sq_IsUseSkill(SKILL_SHOWDOWN);
	
	if (CQSkaPJlwKMlxG)
	{
		CQYU5w6eBEmU.getVar("deepDuskUse").setBool(0, false);
		CQYU5w6eBEmU.sq_IntVectClear();
		CQYU5w6eBEmU.sq_IntVectPush(0);
		CQYU5w6eBEmU.sq_AddSetStatePacket(STATE_SHOWDOWN, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ShowDown(CQf65Ni5Hjy)
{
	if (!CQf65Ni5Hjy) return false;
	return true;
}

function onSetState_ShowDown(CQu7EgfaYo8Mc, CQMVjqCqIM, CQnDHIsj3gjO, CQGoUCmJyuGylD)
{
	if(!CQu7EgfaYo8Mc) return;
	local CQhq1fgoXBv = CQu7EgfaYo8Mc.sq_GetVectorData(CQnDHIsj3gjO, 0);
	CQu7EgfaYo8Mc.setSkillSubState(CQhq1fgoXBv);
	local CQpzunBhkdCl8 = sq_GetSkillLevel(CQu7EgfaYo8Mc, SKILL_SHOWDOWN);

	CQu7EgfaYo8Mc.sq_StopMove();
	switch(CQhq1fgoXBv)
	{
	case 0:
		if(CQpzunBhkdCl8 > 5)
			sq_SendMessage(CQu7EgfaYo8Mc, 3, 1, 0);
		CQu7EgfaYo8Mc.sq_PlaySound("SHOWDOWN");
		CQu7EgfaYo8Mc.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHOWDOWN1ST_BODY);
		Body5Blade(CQu7EgfaYo8Mc, "SHOWDOWN1ST_BODY");
		CQu7EgfaYo8Mc.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SHOWDOWNWIREATTACK);
		CQu7EgfaYo8Mc.sq_SetCurrentAttackBonusRate(CQu7EgfaYo8Mc.sq_GetBonusRateWithPassive(SKILL_SHOWDOWN, STATE_SHOWDOWN, 0,1.0));
		CQu7EgfaYo8Mc.getVar("licenseInfo").clear_vector();
		CQu7EgfaYo8Mc.getVar("licenseInfo").push_vector(CQu7EgfaYo8Mc.sq_GetBonusRateWithPassive(SKILL_SHOWDOWN, STATE_SHOWDOWN, 0,1.0));
		CQu7EgfaYo8Mc.getVar("licenseInfo").push_vector(CQu7EgfaYo8Mc.sq_GetBonusRateWithPassive(SKILL_SHOWDOWN, STATE_SHOWDOWN, 1, 1.0 + CQu7EgfaYo8Mc.sq_GetLevelData(SKILL_SHOWDOWN, 2, CQpzunBhkdCl8)*0.001));
		CQu7EgfaYo8Mc.setShowEquipmentLayer(10, false);
		CQu7EgfaYo8Mc.getVar("extraRate").setFloat(0, 0.0);
		changQingSetAnimationATSwordman(CQu7EgfaYo8Mc, "extraRate");
		CQu7EgfaYo8Mc.getVar("showDownDamager").clear_obj_vector();
		if(!CQu7EgfaYo8Mc.isMyControlObject()) break;
		sq_flashScreen(CQu7EgfaYo8Mc,200, 1800, 2000, 178, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 1:
		CQu7EgfaYo8Mc.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHOWDOWN2ST_BODY);
		Body5Blade(CQu7EgfaYo8Mc, "SHOWDOWN2ST_BODY");
		changQingSetAnimationATSwordman(CQu7EgfaYo8Mc, "extraRate");
		CQu7EgfaYo8Mc.getVar("licenseInfo").set_vector(0, 0);
		break;
	case 2:
		destroyObjectByVar(CQu7EgfaYo8Mc, "showDownPool");
		CQu7EgfaYo8Mc.sq_PlaySound("SHOWDOWN_SWISH_01");
		CQu7EgfaYo8Mc.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHOWDOWN3ST_BODY);
		Body5Blade(CQu7EgfaYo8Mc, "SHOWDOWN3ST_BODY");
		changQingSetAnimationATSwordman(CQu7EgfaYo8Mc, "extraRate");
		CQu7EgfaYo8Mc.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SHOWDOWNFINISH);
		CQu7EgfaYo8Mc.sq_SetCurrentAttackBonusRate(CQu7EgfaYo8Mc.sq_GetBonusRateWithPassive(SKILL_SHOWDOWN, STATE_SHOWDOWN, 1, 1.0 + CQu7EgfaYo8Mc.sq_GetLevelData(SKILL_SHOWDOWN, 2, CQpzunBhkdCl8)*0.001));
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQu7EgfaYo8Mc, "character/swordman/effect/animation/atshowdown/3st/showdown3stwireback_00.ani", 0, -1, 0), CQu7EgfaYo8Mc.getVar("aniSpeedRate").getFloat(0));
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQu7EgfaYo8Mc, "character/swordman/effect/animation/atshowdown/3st/showdown3stwirefront_00.ani", 0, 0, 0), CQu7EgfaYo8Mc.getVar("aniSpeedRate").getFloat(0));
		break;
	}
	CQu7EgfaYo8Mc.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onAttack_ShowDown(CQ39fEW1Dt, CQqNuZlD8C3M, CQKGf83bQzoK4u, CQTEAvFfNef)
{
	if(!CQ39fEW1Dt || CQTEAvFfNef)	return false;
	local CQswcotVxZPA5 = CQ39fEW1Dt.getSkillSubState();
	if(CQswcotVxZPA5 == 0)
	{
		CQ39fEW1Dt.getVar("licenseInfo").set_vector(0, 0);
		
		if(CQqNuZlD8C3M.isObjectType(17) && sq_IsHoldable(CQ39fEW1Dt, CQqNuZlD8C3M) && !CNSquirrelAppendage.sq_IsAppendAppendage(CQqNuZlD8C3M, "character/atswordman/5_blade/showdown/ap_showdown.nut"))
		{
			CQ39fEW1Dt.getVar("showDownDamager").push_obj_vector(CQqNuZlD8C3M);
			local CQ6xCJztJT = CNSquirrelAppendage.sq_AppendAppendage(CQqNuZlD8C3M, CQ39fEW1Dt, SKILL_SHOWDOWN, false, "character/atswordman/5_blade/showdown/ap_showdown.nut", true);
			sq_HoldAndDelayDie(CQqNuZlD8C3M, CQ39fEW1Dt, true, true, true, 0, 150, ENUM_DIRECTION_NEUTRAL, CQ6xCJztJT);
			sq_CreateDrawOnlyObject(CQ39fEW1Dt, "character/swordman/effect/animation/atshowdown/holdingwire/showdownholdingwire1stbottom_00.ani", 2, true);
		}
	
	}
	else
		CQ39fEW1Dt.getVar("licenseInfo").set_vector(1, 0);
	return true;
}

function onEndState_ShowDown(CQedr6LcREKQ, CQXM7cp7WJUx1t)
{
	if(!CQedr6LcREKQ) return;
	if(CQXM7cp7WJUx1t != STATE_SHOWDOWN)
	{
		CQedr6LcREKQ.setShowEquipmentLayer(10, true);
		destroyObjectByVar(CQedr6LcREKQ, "showDownPool");
		if(sq_GetSkillLevel(CQedr6LcREKQ, SKILL_SHOWDOWN) > 5)
			sq_SendMessage(CQedr6LcREKQ, 3, 0, 0);
	}
	
	if(!FORCEUSESKILLINFO_LICENSESTATE.rawin(CQXM7cp7WJUx1t))
		CQedr6LcREKQ.getVar("licenseInfo").clear_vector();
}

function onEndCurrentAni_ShowDown(CQxHsynO4jN)
{
	if(!CQxHsynO4jN) return;
	if(!CQxHsynO4jN.isMyControlObject()) return;
	local CQta6GdenoW3J = CQxHsynO4jN.getSkillSubState();
	switch(CQta6GdenoW3J)
	{
	case 2:
		CQxHsynO4jN.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQxHsynO4jN.sq_IntVectClear();
		CQxHsynO4jN.sq_IntVectPush(CQta6GdenoW3J + 1);
		CQxHsynO4jN.sq_AddSetStatePacket(STATE_SHOWDOWN, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_ShowDown(CQBes3XlAM6Z, CQvcTlaLTRaSKH)
{
	if (!CQBes3XlAM6Z) return false;
	local CQDYKWUaouh = sq_GetSkillLevel(CQBes3XlAM6Z, SKILL_SHOWDOWN);
	local CQRgmSMT9BDQL = CQBes3XlAM6Z.getSkillSubState();
	switch(CQRgmSMT9BDQL)
	{
	case 0:	
		if(CQvcTlaLTRaSKH == 405)
		{
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQBes3XlAM6Z, "character/swordman/effect/animation/atshowdown/1st/showdown1stback_00.ani", 0, -1, 0), CQBes3XlAM6Z.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQBes3XlAM6Z, "character/swordman/effect/animation/atshowdown/1st/showdown1stfront_00.ani", 0, 0, 0), CQBes3XlAM6Z.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQBes3XlAM6Z, "character/swordman/effect/animation/atshowdown/1st/showdown1stwireback_00.ani", 0, -1, 0), CQBes3XlAM6Z.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQBes3XlAM6Z, "character/swordman/effect/animation/atshowdown/1st/showdown1stwirefront_00.ani", 0, 0, 0), CQBes3XlAM6Z.getVar("aniSpeedRate").getFloat(0));
			destroyObjectByVar(CQBes3XlAM6Z, "showDownPool");
			local CQi321A3Qc = [
				"character/swordman/effect/animation/atshowdown/1st/showdown1stback_00.ani",
				"character/swordman/effect/animation/atshowdown/1st/showdown1stfront_00.ani",
				"character/swordman/effect/animation/atshowdown/1st/showdown1stwireback_00.ani",
				"character/swordman/effect/animation/atshowdown/1st/showdown1stwirefront_00.ani"
			];
			foreach(path in CQi321A3Qc)
			{
				local CQ1LokeHGtXR = sq_CreateDrawOnlyObject(CQBes3XlAM6Z, path, ENUM_DRAWLAYER_NORMAL, false);
				changQingSetFloatSizeATSwordman(CQ1LokeHGtXR, CQBes3XlAM6Z.getVar("aniSpeedRate").getFloat(0));
				CQBes3XlAM6Z.getVar("showDownPool").push_obj_vector(CQ1LokeHGtXR);
			}
			if(!CQBes3XlAM6Z.isMyControlObject()) break;
			sq_SetMyShake(CQBes3XlAM6Z, 8, 200);
		}
		break;
	case 2:
		if(CQvcTlaLTRaSKH == 405)
		{
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQBes3XlAM6Z, "character/swordman/effect/animation/atshowdown/3st/showdown3stback_00.ani", 0, -1, 0), CQBes3XlAM6Z.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_CreateDrawOnlyObject(CQBes3XlAM6Z, "character/swordman/effect/animation/atshowdown/3st/showdown3stcover_00.ani", 6, true), CQBes3XlAM6Z.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQBes3XlAM6Z, "character/swordman/effect/animation/atshowdown/3st/showdown3stfront_00.ani", 0, 0, 0), CQBes3XlAM6Z.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_CreateDrawOnlyObject(CQBes3XlAM6Z, "character/swordman/effect/animation/atshowdown/3st/showdown3stunder_00.ani", 6, true), CQBes3XlAM6Z.getVar("aniSpeedRate").getFloat(0));
		
			if(!CQBes3XlAM6Z.isMyControlObject()) break;
			sq_SetMyShake(CQBes3XlAM6Z, 20, 300);
		}
		else if(CQvcTlaLTRaSKH == 406)
		{
			
			for(local CQUOgwkmcCQ3GF = 0; CQUOgwkmcCQ3GF < CQBes3XlAM6Z.getVar("showDownDamager").get_obj_vector_size(); CQUOgwkmcCQ3GF++)
			{
				local CQHtoP1gsz2 = CQBes3XlAM6Z.getVar("showDownDamager").get_obj_vector(CQUOgwkmcCQ3GF);
				CQHtoP1gsz2 = sq_GetCNRDObjectToCollisionObject(CQHtoP1gsz2);
				if(!CQHtoP1gsz2) continue;
				CNSquirrelAppendage.sq_RemoveAppendage(CQHtoP1gsz2, "character/atswordman/5_blade/showdown/ap_showdown.nut");
			}
			if(!CQBes3XlAM6Z.isMyControlObject()) break;
			sq_flashScreen(CQBes3XlAM6Z,0, 30, 50, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
		}
		break;
	}
	return true;
}

function onProcCon_ShowDown(CQVXegORkm)
{
	if(!CQVXegORkm) return;
	local CQespSHumyITbF = CQVXegORkm.getSkillSubState();
	onProcConLicense(CQVXegORkm);
	
}

