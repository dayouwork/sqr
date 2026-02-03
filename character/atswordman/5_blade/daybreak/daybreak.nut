
function checkExecutableSkill_DayBreak(CQkwF1o16A8C)
{
	if (!CQkwF1o16A8C) return false;
	local CQFkCSPnTZz = getFormaidableTarget(CQkwF1o16A8C, CQkwF1o16A8C.sq_GetIntData(SKILL_DAYBREAK, 0));
	if(!CQFkCSPnTZz)
	{
		CQkwF1o16A8C.startCantUseSkillWarning();
		if (CQkwF1o16A8C.isMessage())
			sq_AddMessage(416);
		return false;
	}
	
	local CQYpam1RPuxDt5 = CQkwF1o16A8C.sq_IsUseSkill(SKILL_DAYBREAK);
	if (CQYpam1RPuxDt5)
	{
		CQkwF1o16A8C.sq_IntVectClear();
		CQkwF1o16A8C.sq_IntVectPush(0);
		CQkwF1o16A8C.sq_IntVectPush(sq_GetDistancePos(CQFkCSPnTZz.getXPos(), CQFkCSPnTZz.getDirection(), -100));
		CQkwF1o16A8C.sq_IntVectPush(CQFkCSPnTZz.getYPos());
		CQkwF1o16A8C.sq_AddSetStatePacket(STATE_DAYBREAK, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DayBreak(CQSQksSNkNL)
{
	if (!CQSQksSNkNL) return false;
	return true;
}

function onSetState_DayBreak(CQfzaXruiYmwy, CQu9jd6YVt, CQMNHnJ9QCyg, CQnGUpiAGx84eL)
{
	if(!CQfzaXruiYmwy) return;
	local CQGE1LYrdIs = CQfzaXruiYmwy.sq_GetVectorData(CQMNHnJ9QCyg, 0);
	CQfzaXruiYmwy.setSkillSubState(CQGE1LYrdIs);
	local CQhwi87zaZkDr = sq_GetSkillLevel(CQfzaXruiYmwy, SKILL_DAYBREAK);

	CQfzaXruiYmwy.sq_StopMove();
	switch(CQGE1LYrdIs)
	{
	case 0:
		CQfzaXruiYmwy.getVar("extraRate").setFloat(0, 0.0);
		CQfzaXruiYmwy.sq_PlaySound("DAYBREAK_START");
		CQfzaXruiYmwy.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DAYBREAKSTARTBODY_BODY);
		Body5Blade(CQfzaXruiYmwy, "DAYBREAKSTARTBODY_BODY");
		CQfzaXruiYmwy.setShowEquipmentLayer(10, false);
		changQingSetAnimationATSwordman(CQfzaXruiYmwy, "extraRate");
			
		CQfzaXruiYmwy.getVar("pos").clear_vector();
		CQfzaXruiYmwy.getVar("pos").push_vector(CQfzaXruiYmwy.sq_GetVectorData(CQMNHnJ9QCyg, 1));
		CQfzaXruiYmwy.getVar("pos").push_vector(CQfzaXruiYmwy.sq_GetVectorData(CQMNHnJ9QCyg, 2));
		break;
	case 1:
		CQfzaXruiYmwy.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DAYBREAKMOVEBODY_BODY);
		Body5Blade(CQfzaXruiYmwy, "DAYBREAKMOVEBODY_BODY");
		changQingSetAnimationATSwordman(CQfzaXruiYmwy, "extraRate");
		
		sq_MoveToNearMovablePos(CQfzaXruiYmwy, CQfzaXruiYmwy.getVar("pos").get_vector(0), CQfzaXruiYmwy.getVar("pos").get_vector(1), 0, CQfzaXruiYmwy.getXPos(), CQfzaXruiYmwy.getYPos(), CQfzaXruiYmwy.getZPos(), 800, -1, 3);
		break;
	case 2:
		CQfzaXruiYmwy.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DAYBREAKATTACK_BODY);
		Body5Blade(CQfzaXruiYmwy, "DAYBREAKATTACK_BODY");
		changQingSetAnimationATSwordman(CQfzaXruiYmwy, "extraRate");
		
		local CQpcfYKX1T = 0;
		for(local CQ3fSiqsWave = 0; CQ3fSiqsWave < CQfzaXruiYmwy.getVar("licenseInfo").size_vector(); CQ3fSiqsWave++)
			CQpcfYKX1T += CQfzaXruiYmwy.getVar("licenseInfo").get_vector(CQ3fSiqsWave);
		CQfzaXruiYmwy.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_DAYBREAKATTACKHITSEARCH);
		local CQq1fJglLKCYqJ = sq_GetCurrentAttackInfo(CQfzaXruiYmwy);
		sq_SetAddWeaponDamage(CQq1fJglLKCYqJ, CQpcfYKX1T > 0 ? true:false);
		sq_SetCurrentAttackBonusRate(CQq1fJglLKCYqJ, CQpcfYKX1T);
		break;
	case 3:
		CQfzaXruiYmwy.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DAYBREAKEND_BODY);
		Body5Blade(CQfzaXruiYmwy, "DAYBREAKEND_BODY");
		changQingSetAnimationATSwordman(CQfzaXruiYmwy, "extraRate");
		
		CQfzaXruiYmwy.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_DAYBREAKATTACK);
		CQfzaXruiYmwy.sq_SetCurrentAttackBonusRate(CQfzaXruiYmwy.sq_GetBonusRateWithPassive(SKILL_DAYBREAK, STATE_DAYBREAK, 0,1.0));
		
		if(!CQfzaXruiYmwy.isMyControlObject()) break;
		local CQKJS5B5hjw = CQfzaXruiYmwy.getVar("flashobj").getObject(0);
		if(CQKJS5B5hjw)
		{
			local CQTsYxOJAo45l = sq_GetCNRDObjectToFlashScreen(CQKJS5B5hjw);
			if(CQTsYxOJAo45l)
				CQTsYxOJAo45l.fadeOut();
		}
		
		break;
	}
	
}

function onEndState_DayBreak(CQsrCtQq61, CQXYrFhjmgfBz8)
{
	if(!CQsrCtQq61) return;
	if(CQXYrFhjmgfBz8 != STATE_DAYBREAK)
	{
		CQsrCtQq61.setShowEquipmentLayer(10, true);
		destroyObjectByVar(CQsrCtQq61, "dayBreakPool");
		if(!CQsrCtQq61.isMyControlObject()) return;
		local CQxR73F2BuP = CQsrCtQq61.getVar("flashobj").getObject(0);
		if(CQxR73F2BuP)
		{
			local CQP2ITtozNzs9 = sq_GetCNRDObjectToFlashScreen(CQxR73F2BuP);
			if(CQP2ITtozNzs9)
				CQP2ITtozNzs9.fadeOut();
		}
	}
}

function onEndCurrentAni_DayBreak(CQ93TrznEY)
{
	if(!CQ93TrznEY) return;
	if(!CQ93TrznEY.isMyControlObject()) return;
	local CQtLsS4RftUn = CQ93TrznEY.getSkillSubState();
	switch(CQtLsS4RftUn)
	{
	case 3:
		CQ93TrznEY.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ93TrznEY.sq_IntVectClear();
		CQ93TrznEY.sq_IntVectPush(CQtLsS4RftUn + 1);
		CQ93TrznEY.sq_AddSetStatePacket(STATE_DAYBREAK, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onAttack_DayBreak(CQBOTMHDeCNk5X, CQvtKjuy2xW, CQDbqQdYvI7N6, CQRj2OXVOZ)
{
	if(!CQBOTMHDeCNk5X || CQRj2OXVOZ)	return false;
	local CQi5oBaPjThs = CQBOTMHDeCNk5X.getSkillSubState();
	switch(CQi5oBaPjThs)
	{
	case 2:
		local CQMXgRUruaDt3 = "character/atswordman/5_bladeshadows/daybreak/ap_daybreak.nut";
		if(sq_IsHoldable(CQBOTMHDeCNk5X,CQvtKjuy2xW))
		{
			local CQnAFmf8C3 = CNSquirrelAppendage.sq_AppendAppendage(CQvtKjuy2xW, CQBOTMHDeCNk5X, SKILL_DAYBREAK, false, "character/atswordman/5_blade/daybreak/ap_daybreak.nut", true);
			if(CQnAFmf8C3)
				sq_HoldAndDelayDie(CQvtKjuy2xW, CQBOTMHDeCNk5X, true, true, true, 0, 0, ENUM_DIRECTION_NEUTRAL, CQnAFmf8C3);
		}
		break;
	case 3:
		local CQGugsCZqjXk = CQvtKjuy2xW.getCurrentAnimation() ? sq_GetObjectHeight(CQvtKjuy2xW)/2:20;
		sq_AddDrawOnlyAniFromParent(CQvtKjuy2xW, "character/swordman/effect/animation/atdaybreak/hiteffecta_00.ani", 0, 0, CQGugsCZqjXk);
		break;
	}

}

function onKeyFrameFlag_DayBreak(CQhUDXeeFoQ7Np, CQpkvdklx12)
{
	if (!CQhUDXeeFoQ7Np) return false;
	local CQ36Bn24agiHG = sq_GetSkillLevel(CQhUDXeeFoQ7Np, SKILL_DAYBREAK);
	local CQqCtpDa1u = CQhUDXeeFoQ7Np.getSkillSubState();
	local CQKS9LWqrBOP = CQhUDXeeFoQ7Np.getObjectManager();
	local CQTiO7lhKYTuAU = CQKS9LWqrBOP.getFieldXPos(CQhUDXeeFoQ7Np.getDirection() == 0 ? 400:400, ENUM_DRAWLAYER_NORMAL);
	local CQem8YKHgtH = CQKS9LWqrBOP.getFieldYPos(350, 0, ENUM_DRAWLAYER_NORMAL);
			
	switch(CQqCtpDa1u)
	{
	case 0:
		if(CQpkvdklx12 == 401)	
		{
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQhUDXeeFoQ7Np, "character/swordman/effect/animation/atdaybreak/daybreakstartfront_02.ani", 0, 0, 0), CQhUDXeeFoQ7Np.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQhUDXeeFoQ7Np, "character/swordman/effect/animation/atlicense/licenseback_00.ani", 0, 0, 0), CQhUDXeeFoQ7Np.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQhUDXeeFoQ7Np, "character/swordman/effect/animation/atlicense/licensefront_00.ani", 0, 0, 0), CQhUDXeeFoQ7Np.getVar("aniSpeedRate").getFloat(0));
			
		}
		else if(CQpkvdklx12 == 404)	
		{
			if(!CQhUDXeeFoQ7Np.isMyControlObject()) break;
			local CQXqOiooPC = sq_flashScreen(CQhUDXeeFoQ7Np, 180, 10000, 240, 250, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			CQhUDXeeFoQ7Np.getVar("flashobj").setObject(0,CQXqOiooPC);
		}
		break;
	case 1:
		
		break;
	case 2:
		if(CQpkvdklx12 == 401)	
		{
			if(!CQhUDXeeFoQ7Np.isMyControlObject()) break;
			local CQxlzHvb5zBd = "character/swordman/effect/animation/atdaybreak/daybreakattackbottom_00.ani";
			local CQP8L58MUIr1DL = createPooledObjectATSwordman(CQhUDXeeFoQ7Np, CQxlzHvb5zBd, 2, CQTiO7lhKYTuAU, CQem8YKHgtH, 0, CQhUDXeeFoQ7Np.getDirection(), false, false, false, CQhUDXeeFoQ7Np.getVar("aniSpeedRate").getFloat(0));
			destroyObjectByVar(CQhUDXeeFoQ7Np, "dayBreakPool");
			CQhUDXeeFoQ7Np.getVar("dayBreakPool").push_obj_vector(CQP8L58MUIr1DL);
			
		}
		else if(CQpkvdklx12 == 409)	
		{
			if(!CQhUDXeeFoQ7Np.isMyControlObject()) break;
			local CQxlzHvb5zBd = "character/swordman/effect/animation/atdaybreak/daybreakattackcover_01.ani";
			local CQP8L58MUIr1DL = createPooledObjectATSwordman(CQhUDXeeFoQ7Np, CQxlzHvb5zBd, ENUM_DRAWLAYER_COVER, CQTiO7lhKYTuAU, CQem8YKHgtH, 0, CQhUDXeeFoQ7Np.getDirection(), false, 1.4, 1.3, CQhUDXeeFoQ7Np.getVar("aniSpeedRate").getFloat(0));
			CQhUDXeeFoQ7Np.getVar("dayBreakPool").push_obj_vector(CQP8L58MUIr1DL);
			
		}
		else if(CQpkvdklx12 == 410)	
		{
			if(!CQhUDXeeFoQ7Np.isMyControlObject()) break;
			sq_SetMyShake(CQhUDXeeFoQ7Np, 10, 120);
		}
		else if(CQpkvdklx12 == 421)	
		{
			if(!CQhUDXeeFoQ7Np.isMyControlObject()) break;
			sq_SetMyShake(CQhUDXeeFoQ7Np, 25, 200);
		}
		break;
	case 3:
		if(CQpkvdklx12 == 405)	
		{
			local CQxlzHvb5zBd = "character/swordman/effect/animation/atdaybreak/daybreakendcover_07.ani";
			local CQP8L58MUIr1DL = createPooledObjectATSwordman(CQhUDXeeFoQ7Np, CQxlzHvb5zBd, ENUM_DRAWLAYER_COVER, CQTiO7lhKYTuAU, CQem8YKHgtH, 0, CQhUDXeeFoQ7Np.getDirection(), false, false, false, CQhUDXeeFoQ7Np.getVar("aniSpeedRate").getFloat(0));
			destroyObjectByVar(CQhUDXeeFoQ7Np, "dayBreakPool");
			CQhUDXeeFoQ7Np.getVar("dayBreakPool").push_obj_vector(CQP8L58MUIr1DL);
			
		}
		else if(CQpkvdklx12 == 416)	
		{
			local CQxlzHvb5zBd = "character/swordman/effect/animation/atdaybreak/daybreakendbottom_00.ani";
			local CQP8L58MUIr1DL = createPooledObjectATSwordman(CQhUDXeeFoQ7Np, CQxlzHvb5zBd, 2, CQTiO7lhKYTuAU, CQem8YKHgtH, 0, CQhUDXeeFoQ7Np.getDirection(), false, false, false, CQhUDXeeFoQ7Np.getVar("aniSpeedRate").getFloat(0));
			CQhUDXeeFoQ7Np.getVar("dayBreakPool").push_obj_vector(CQP8L58MUIr1DL);
			local CQiMGAj7YMq2y = CQhUDXeeFoQ7Np.sq_GetIntData(SKILL_DAYBREAK, 3) - 1;
			CQhUDXeeFoQ7Np.setTimeEvent(0, CQhUDXeeFoQ7Np.getCurrentAnimation().getDelaySum(16, 28)/CQiMGAj7YMq2y, CQiMGAj7YMq2y, true);
			if(!CQhUDXeeFoQ7Np.isMyControlObject()) break;
			sq_SetMyShake(CQhUDXeeFoQ7Np, 10, 500);
		}
		break;
	}
	return true;
}

function onTimeEvent_DayBreak(CQ1HnMMOIb, CQUaMjywhuyX, CQHeyQxTyB8DeE)
{
	if(!CQ1HnMMOIb) return false;
	CQ1HnMMOIb.resetHitObjectList();
	return false;
}

