
function checkExecutableSkill_Catharsis(CQxSqyxftG1HN)
{
	if (!CQxSqyxftG1HN) return false;
	if(CQxSqyxftG1HN.getState() == 6 && CQxSqyxftG1HN.sq_GetIntData(SKILL_CATHARSIS, 24) == 0)	
		return false;
	
	if(CQxSqyxftG1HN.sq_GetIntData(SKILL_CATHARSIS, 24) != 0)	
	{
		local CQL9RkuB1e2 = getFormaidableTarget(CQxSqyxftG1HN, 500);
		if(!CQL9RkuB1e2)
		{
			CQxSqyxftG1HN.startCantUseSkillWarning();
			if (CQxSqyxftG1HN.isMessage())
				sq_AddMessage(416);
			return false;
		}
		else
		{
			local CQlNDecAWLu5f = CQxSqyxftG1HN.sq_IsUseSkill(SKILL_CATHARSIS);
			if (CQlNDecAWLu5f)
			{
				CQxSqyxftG1HN.sq_IntVectClear();
				CQxSqyxftG1HN.sq_IntVectPush(1);
				CQxSqyxftG1HN.sq_IntVectPush(CQL9RkuB1e2.getXPos());
				CQxSqyxftG1HN.sq_IntVectPush(CQL9RkuB1e2.getYPos());
				CQxSqyxftG1HN.sq_IntVectPush(CQL9RkuB1e2.getCurrentAnimation() ? sq_GetObjectHeight(CQL9RkuB1e2)/2:20);
				CQxSqyxftG1HN.sq_IntVectPush(sq_GetGroup(CQL9RkuB1e2));
				CQxSqyxftG1HN.sq_IntVectPush(sq_GetUniqueId(CQL9RkuB1e2));
				CQxSqyxftG1HN.sq_AddSetStatePacket(STATE_CATHARSIS, STATE_PRIORITY_IGNORE_FORCE, true);
				return true;
			}
		}
	}
	else
	{
		local CQlNDecAWLu5f = CQxSqyxftG1HN.sq_IsUseSkill(SKILL_CATHARSIS);
		if (CQlNDecAWLu5f)
		{
			CQxSqyxftG1HN.sq_IntVectClear();
			CQxSqyxftG1HN.sq_IntVectPush(0);
			CQxSqyxftG1HN.sq_AddSetStatePacket(STATE_CATHARSIS, STATE_PRIORITY_IGNORE_FORCE, true);
			return true;
		}
	}
	return false;
}

function checkCommandEnable_Catharsis(CQ7ESNK8hQOF)
{
	if (!CQ7ESNK8hQOF) return false;
	if(CQ7ESNK8hQOF.getState() == 6 && CQ7ESNK8hQOF.sq_GetIntData(SKILL_CATHARSIS, 24) < 1)
		return false;
	return true;
}

function onSetState_Catharsis(CQrwYgoXAJTE7O, CQCxVqRr6hH, CQcdWIVlombvV, CQA17CI5BG)
{
	if(!CQrwYgoXAJTE7O) return;
	local CQdJIfqszRr5 = CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 0);
	CQrwYgoXAJTE7O.setSkillSubState(CQdJIfqszRr5);
	local CQyslUgqGy5VLr = sq_GetSkillLevel(CQrwYgoXAJTE7O, SKILL_CATHARSIS);

	CQrwYgoXAJTE7O.sq_StopMove();
	CQrwYgoXAJTE7O.sq_ZStop();
	switch(CQdJIfqszRr5)
	{
	case 0:
		CQrwYgoXAJTE7O.getVar("extraRate").setFloat(0, 0.0);
		CQrwYgoXAJTE7O.sq_PlaySound("RG_SW_CATHARSIS_01");
		CQrwYgoXAJTE7O.sq_SetCurrentAnimation(ATSWORDMAN_ANI_CATHARSISDASHATTACK_BODY);	
		Body5Blade(CQrwYgoXAJTE7O, "CATHARSISDASHATTACK_BODY");
		changQingSetAnimationATSwordman(CQrwYgoXAJTE7O, "extraRate");
		CQrwYgoXAJTE7O.setShowEquipmentLayer(10, false);
		
		destroyObjectByVar(CQrwYgoXAJTE7O, "CatharsisPool");
		CQrwYgoXAJTE7O.getVar("licenseInfo").clear_vector();
		CQrwYgoXAJTE7O.getVar("licenseInfo").push_vector(CQrwYgoXAJTE7O.sq_GetBonusRateWithPassive(SKILL_CATHARSIS, STATE_CATHARSIS, 0,1.0));
		CQrwYgoXAJTE7O.getVar("licenseInfo").push_vector(CQrwYgoXAJTE7O.sq_GetBonusRateWithPassive(SKILL_CATHARSIS, STATE_CATHARSIS, 1,1.0));
		CQrwYgoXAJTE7O.getVar("licenseInfo").push_vector(CQrwYgoXAJTE7O.sq_GetBonusRateWithPassive(SKILL_CATHARSIS, STATE_CATHARSIS, 3,1.0)*CQrwYgoXAJTE7O.sq_GetIntData(SKILL_CATHARSIS, 22));
		CQrwYgoXAJTE7O.getVar("licenseInfo").push_vector(CQrwYgoXAJTE7O.sq_GetBonusRateWithPassive(SKILL_CATHARSIS, STATE_CATHARSIS, 2,1.0));
		CQrwYgoXAJTE7O.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_CATHARSISDASHATTACK);
		CQrwYgoXAJTE7O.sq_SetCurrentAttackBonusRate(CQrwYgoXAJTE7O.sq_GetBonusRateWithPassive(SKILL_CATHARSIS, STATE_CATHARSIS, 0,1.0));
		local CQNrIEBjdDp = sq_AddDrawOnlyAniFromParent(CQrwYgoXAJTE7O, "character/swordman/effect/animation/atcatharsis/dashattack/catharsisdashattackeffect.ani", 0, 0, 0)
		changQingSetFloatSizeATSwordman(CQNrIEBjdDp, CQrwYgoXAJTE7O.getVar("aniSpeedRate").getFloat(0));
		sq_moveWithParent(CQrwYgoXAJTE7O, CQNrIEBjdDp);
		CQrwYgoXAJTE7O.getVar("CatharsisPool").push_obj_vector(CQNrIEBjdDp);
		
		CQrwYgoXAJTE7O.getVar("catharsisDamager").clear_obj_vector();
		CQrwYgoXAJTE7O.getVar("pos").clear_vector();
		CQrwYgoXAJTE7O.getVar("pos").push_vector(CQrwYgoXAJTE7O.getXPos());
		CQrwYgoXAJTE7O.getVar("pos").push_vector(sq_GetDistancePos(CQrwYgoXAJTE7O.getXPos(), CQrwYgoXAJTE7O.getDirection(), CQrwYgoXAJTE7O.sq_GetIntData(SKILL_CATHARSIS, 20)));
		break;
	case 1:
		CQrwYgoXAJTE7O.getVar("extraRate").setFloat(0, 0.0);
		CQrwYgoXAJTE7O.getVar("licenseInfo").clear_vector();
		CQrwYgoXAJTE7O.getVar("licenseInfo").push_vector(0);
		CQrwYgoXAJTE7O.getVar("licenseInfo").push_vector(CQrwYgoXAJTE7O.sq_GetBonusRateWithPassive(SKILL_CATHARSIS, STATE_CATHARSIS, 1,1.0));
		CQrwYgoXAJTE7O.getVar("licenseInfo").push_vector(CQrwYgoXAJTE7O.sq_GetBonusRateWithPassive(SKILL_CATHARSIS, STATE_CATHARSIS, 3,1.0)*CQrwYgoXAJTE7O.sq_GetIntData(SKILL_CATHARSIS, 22));
		CQrwYgoXAJTE7O.getVar("licenseInfo").push_vector(CQrwYgoXAJTE7O.sq_GetBonusRateWithPassive(SKILL_CATHARSIS, STATE_CATHARSIS, 2,1.0));
		CQrwYgoXAJTE7O.sq_SetCurrentAnimation(ATSWORDMAN_ANI_CATHARSISATTACK01_BODY);
		Body5Blade(CQrwYgoXAJTE7O, "CATHARSISATTACK01_BODY");
		changQingSetAnimationATSwordman(CQrwYgoXAJTE7O, "extraRate");
		CQrwYgoXAJTE7O.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_CATHARSISWHITEKNIFEATTACK);
		CQrwYgoXAJTE7O.sq_SetCurrentAttackBonusRate(CQrwYgoXAJTE7O.sq_GetBonusRateWithPassive(SKILL_CATHARSIS, STATE_CATHARSIS, 1,1.0));
		
		if(CQrwYgoXAJTE7O.sq_GetIntData(SKILL_CATHARSIS, 24) > 0)
		{
			local CQbYTZWJedgEX = sq_GetObject(CQrwYgoXAJTE7O, CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 4), CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 5));
			CQbYTZWJedgEX = sq_GetCNRDObjectToCollisionObject(CQbYTZWJedgEX);
			if(CQbYTZWJedgEX)
			{
				sq_SendHitObjectPacket(CQrwYgoXAJTE7O, CQbYTZWJedgEX, 0, 0, CQbYTZWJedgEX.getCurrentAnimation() ? sq_GetObjectHeight(CQbYTZWJedgEX)/2:20);
				if(sq_IsHoldable(CQrwYgoXAJTE7O, CQbYTZWJedgEX) && CQbYTZWJedgEX.isObjectType(17))
				{
					CQrwYgoXAJTE7O.getVar("catharsisDamager").push_obj_vector(CQbYTZWJedgEX);
					local CQFRK9lo2W = CNSquirrelAppendage.sq_AppendAppendage(CQbYTZWJedgEX, CQrwYgoXAJTE7O, SKILL_CATHARSIS, false, "character/atswordman/5_blade/catharsis/ap_catharsis.nut", true);
					if(CQFRK9lo2W)
						sq_HoldAndDelayDie(CQbYTZWJedgEX, CQrwYgoXAJTE7O, true, true, true, 0, 150, ENUM_DIRECTION_NEUTRAL, CQFRK9lo2W);
				}
			}
		}
		CQrwYgoXAJTE7O.getVar("pos").clear_vector();
		CQrwYgoXAJTE7O.getVar("pos").push_vector(CQrwYgoXAJTE7O.getXPos());
		CQrwYgoXAJTE7O.getVar("pos").push_vector(CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 1));
		CQrwYgoXAJTE7O.getVar("pos").push_vector(CQrwYgoXAJTE7O.getYPos());
		CQrwYgoXAJTE7O.getVar("pos").push_vector(CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 2));
		CQrwYgoXAJTE7O.getVar("pos").push_vector(CQrwYgoXAJTE7O.getZPos());
		CQrwYgoXAJTE7O.getVar("pos").push_vector(CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 3));
		sq_AddDrawOnlyAniFromParent(CQrwYgoXAJTE7O, "character/swordman/effect/animation/atcatharsis/attack01/attack01hitback_00.ani", 0, 0, 0).setCurrentPos(CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 1), CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 2), CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 3));
		sq_AddDrawOnlyAniFromParent(CQrwYgoXAJTE7O, "character/swordman/effect/animation/atcatharsis/attack01/attack01hitfront_02.ani", 0, 0, 0).setCurrentPos(CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 1), CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 2), CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 3));
		sq_AddDrawOnlyAniFromParent(CQrwYgoXAJTE7O, "character/swordman/effect/animation/atcatharsis/jumpattack/jumpattackfront_01.ani", 0, 0, 0).setCurrentPos(CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 1), CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 2), CQrwYgoXAJTE7O.sq_GetVectorData(CQcdWIVlombvV, 3));
		
		if(!CQrwYgoXAJTE7O.isMyControlObject()) break;
		sq_SetMyShake(CQrwYgoXAJTE7O, 5, 100);
		local CQg2qv4hvXxt = sq_flashScreen(CQrwYgoXAJTE7O,500, 12150, 200, 200, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		CQrwYgoXAJTE7O.getVar("flashobj").setObject(0,CQg2qv4hvXxt);
		break;
	case 2:	
		CQrwYgoXAJTE7O.sq_SetCurrentAnimation(ATSWORDMAN_ANI_CATHARSISJUMPFLY_BODY);
		Body5Blade(CQrwYgoXAJTE7O, "CATHARSISJUMPFLY_BODY");
		changQingSetAnimationATSwordman(CQrwYgoXAJTE7O, "extraRate");
		CQrwYgoXAJTE7O.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_CATHARSISWHITEKNIFEATTACK);
		CQrwYgoXAJTE7O.sq_SetCurrentAttackBonusRate(CQrwYgoXAJTE7O.sq_GetBonusRateWithPassive(SKILL_CATHARSIS, STATE_CATHARSIS, 1,1.0));
		
		CQrwYgoXAJTE7O.getVar("pos").clear_vector();
		CQrwYgoXAJTE7O.getVar("pos").push_vector(CQrwYgoXAJTE7O.getXPos());
		CQrwYgoXAJTE7O.getVar("pos").push_vector(sq_GetDistancePos(CQrwYgoXAJTE7O.getXPos(), CQrwYgoXAJTE7O.getDirection(), CQrwYgoXAJTE7O.sq_GetIntData(SKILL_CATHARSIS, 20)));
		CQrwYgoXAJTE7O.getVar("pos").push_vector(CQrwYgoXAJTE7O.getZPos());
		CQrwYgoXAJTE7O.getVar("pos").push_vector(CQrwYgoXAJTE7O.getZPos() + 200);
		
		
		if(!CQrwYgoXAJTE7O.isMyControlObject()) break;
		sq_SetMyShake(CQrwYgoXAJTE7O, 5, 150);
		break;
	case 3:	
		CQrwYgoXAJTE7O.sq_SetCurrentAnimation(ATSWORDMAN_ANI_CATHARSISJUMPFLYDOWN_BODY);
		Body5Blade(CQrwYgoXAJTE7O, "CATHARSISJUMPFLYDOWN_BODY");
		changQingSetAnimationATSwordman(CQrwYgoXAJTE7O, "extraRate");
		
		break;
	case 4:
		CQrwYgoXAJTE7O.sq_SetCurrentAnimation(ATSWORDMAN_ANI_CATHARSISATTACK02_BODY);
		Body5Blade(CQrwYgoXAJTE7O, "CATHARSISATTACK02_BODY");
		changQingSetAnimationATSwordman(CQrwYgoXAJTE7O, "extraRate");
		CQrwYgoXAJTE7O.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_CATHARSISSLASHATTACK);
		CQrwYgoXAJTE7O.sq_SetCurrentAttackBonusRate(CQrwYgoXAJTE7O.sq_GetBonusRateWithPassive(SKILL_CATHARSIS, STATE_CATHARSIS, 2,1.0));
		sq_AddDrawOnlyAniFromParent(CQrwYgoXAJTE7O, "character/swordman/effect/animation/atcatharsis/attack02/dustback_00.ani", 0, 0, 0);
		sq_AddDrawOnlyAniFromParent(CQrwYgoXAJTE7O, "character/swordman/effect/animation/atcatharsis/attack02/dustsparkfront_04.ani", 0, 0, 0);
		sq_CreateDrawOnlyObject(CQrwYgoXAJTE7O, "character/swordman/effect/animation/atcatharsis/attack02/shockbottom_00.ani", 2, true);
		
		for(local CQoK3oG1O8LnJw = 0; CQoK3oG1O8LnJw < CQrwYgoXAJTE7O.getVar("catharsisDamager").get_obj_vector_size(); CQoK3oG1O8LnJw++)
		{
			local CQbYTZWJedgEX = CQrwYgoXAJTE7O.getVar("catharsisDamager").get_obj_vector(CQoK3oG1O8LnJw);
			CQbYTZWJedgEX = sq_GetCNRDObjectToCollisionObject(CQbYTZWJedgEX);
			if(!CQbYTZWJedgEX) continue;
			CNSquirrelAppendage.sq_RemoveAppendage(CQbYTZWJedgEX, "character/atswordman/5_blade/catharsis/ap_catharsis.nut");
		}
		
		if(!CQrwYgoXAJTE7O.isMyControlObject()) break;
		sq_flashScreen(CQrwYgoXAJTE7O,50, 100, 50, 178, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		sq_SetMyShake(CQrwYgoXAJTE7O, 18, 240);	
		break;
	}
	
}

function onEndState_Catharsis(CQ31GWk2AiAb, CQ6AW8RvFwy)
{
	if(!CQ31GWk2AiAb) return;
	local CQYs6rWAhWRN = CQ31GWk2AiAb.getSkillSubState();
	destroyObjectByVar(CQ31GWk2AiAb, "CatharsisPool");
	if(CQ6AW8RvFwy != STATE_CATHARSIS)
	{
		if(CQ31GWk2AiAb.isMyControlObject())
		{
			local CQpSVkCAXcBh = CQ31GWk2AiAb.getVar("flashobj").getObject(0);
			if(CQpSVkCAXcBh)
			{
				local CQR9sCRWt3Bo = sq_GetCNRDObjectToFlashScreen(CQpSVkCAXcBh);
				if(CQR9sCRWt3Bo)
					CQR9sCRWt3Bo.fadeOut();
			}
		}
		CQ31GWk2AiAb.setShowEquipmentLayer(10, true);
	}
	
	if(!FORCEUSESKILLINFO_LICENSESTATE.rawin(CQ6AW8RvFwy))
		CQ31GWk2AiAb.getVar("licenseInfo").clear_vector();
}

function onAttack_Catharsis(CQiNkfV9ZUWwfE, CQ1HaUICUo6, CQUakEQISMERR, CQHeJZhz7b)
{
	if(!CQiNkfV9ZUWwfE || CQHeJZhz7b)	return false;
	local CQjcm8N6pSDX = CQiNkfV9ZUWwfE.getSkillSubState();
	if(CQjcm8N6pSDX == 0 && CQ1HaUICUo6.isObjectType(17))
	{
		CQiNkfV9ZUWwfE.getVar("licenseInfo").set_vector(0, 0);
		if(sq_IsHoldable(CQiNkfV9ZUWwfE, CQ1HaUICUo6) && CQ1HaUICUo6.isObjectType(17))
		{
			local CQEf1vtKNBcSVp = CQ1HaUICUo6.getCurrentAnimation() ? sq_GetObjectHeight(CQ1HaUICUo6)/2:20;
			CQiNkfV9ZUWwfE.getVar("catharsisDamager").push_obj_vector(CQ1HaUICUo6);
			local CQ41iozQwcZ = CNSquirrelAppendage.sq_AppendAppendage(CQ1HaUICUo6, CQiNkfV9ZUWwfE, SKILL_CATHARSIS, false, "character/atswordman/5_blade/catharsis/ap_catharsis.nut", true);
			if(CQ41iozQwcZ)
				sq_HoldAndDelayDie(CQ1HaUICUo6, CQiNkfV9ZUWwfE, true, true, true, 0, 150, ENUM_DIRECTION_NEUTRAL, CQ41iozQwcZ);
		}
		if(CQiNkfV9ZUWwfE.isMyControlObject())
		{
			CQiNkfV9ZUWwfE.sq_IntVectClear();
			CQiNkfV9ZUWwfE.sq_IntVectPush(CQjcm8N6pSDX + 1);
			CQiNkfV9ZUWwfE.sq_IntVectPush(CQ1HaUICUo6.getXPos());
			CQiNkfV9ZUWwfE.sq_IntVectPush(CQ1HaUICUo6.getYPos());
			CQiNkfV9ZUWwfE.sq_IntVectPush(sq_GetCenterZPos(CQUakEQISMERR));
			CQiNkfV9ZUWwfE.sq_AddSetStatePacket(STATE_CATHARSIS, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	else if(CQjcm8N6pSDX == 2)
		CQiNkfV9ZUWwfE.getVar("licenseInfo").set_vector(1, 0);
	else if(CQjcm8N6pSDX == 4)
		CQiNkfV9ZUWwfE.getVar("licenseInfo").set_vector(3, 0);
	return true;
}

function onEndCurrentAni_Catharsis(CQQJRJ4kHPqwB)
{
	if(!CQQJRJ4kHPqwB) return;
	if(!CQQJRJ4kHPqwB.isMyControlObject()) return;
	local CQLsD6GJfC = CQQJRJ4kHPqwB.getSkillSubState();
	switch(CQLsD6GJfC)
	{
	case 4:
	case 0:
		CQQJRJ4kHPqwB.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQQJRJ4kHPqwB.sq_IntVectClear();
		CQQJRJ4kHPqwB.sq_IntVectPush(CQLsD6GJfC + 1);
		CQQJRJ4kHPqwB.sq_AddSetStatePacket(STATE_CATHARSIS, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_Catharsis(CQlrRcypIzub)
{
	if(!CQlrRcypIzub) return;
	local CQIYSyxU3s9jZi = CQlrRcypIzub.getSkillSubState();
	switch(CQIYSyxU3s9jZi)
	{
	case 0:
		local CQ7RYGZ2b5I = CQlrRcypIzub.getVar("pos").get_vector(0);
		local CQrgV4aFXTkBX = CQlrRcypIzub.getVar("pos").get_vector(1);
		local CQC3WlUukE = sq_GetUniformVelocity(CQ7RYGZ2b5I, CQrgV4aFXTkBX, CQlrRcypIzub.sq_GetStateTimer(), sq_GetCurrentAnimation(CQlrRcypIzub).getDelaySum(0, 2));
		if(CQlrRcypIzub.isMovablePos(CQC3WlUukE, CQlrRcypIzub.getYPos()))
			sq_setCurrentAxisPos(CQlrRcypIzub, 0, CQC3WlUukE);
		break;
	case 2:
		local CQcL8WfRD2ba = sq_GetCurrentAnimation(CQlrRcypIzub);
		local CQAPISCB8UVWJn = CQcL8WfRD2ba.getDelaySum(0, 5);
		local CQ9yl1sAQoe = CQlrRcypIzub.sq_GetStateTimer();
		local CQC3WlUukE = sq_GetAccel(CQlrRcypIzub.getXPos(), CQlrRcypIzub.getVar("pos").get_vector(1), CQ9yl1sAQoe, CQAPISCB8UVWJn, false);
		local CQDjlw18xvp = sq_GetAccel(CQlrRcypIzub.getZPos(), CQlrRcypIzub.getVar("pos").get_vector(3), CQ9yl1sAQoe, CQAPISCB8UVWJn, false);
		if(CQlrRcypIzub.isMovablePos(CQC3WlUukE, CQlrRcypIzub.getYPos()))
			sq_setCurrentAxisPos(CQlrRcypIzub, 0, CQC3WlUukE);
		sq_setCurrentAxisPos(CQlrRcypIzub, 2, CQDjlw18xvp);
		break;
	case 3:
		local CQcL8WfRD2ba = sq_GetCurrentAnimation(CQlrRcypIzub);
		local CQAPISCB8UVWJn = CQcL8WfRD2ba.getDelaySum(0, 1);
		local CQ9yl1sAQoe = CQlrRcypIzub.sq_GetStateTimer();
		local CQC3WlUukE = sq_GetAccel(CQlrRcypIzub.getXPos(), CQlrRcypIzub.getVar("pos").get_vector(0), CQ9yl1sAQoe, CQAPISCB8UVWJn, true);
		local CQDjlw18xvp = sq_GetAccel(CQlrRcypIzub.getZPos(), 0, CQ9yl1sAQoe, CQAPISCB8UVWJn, true);
		if(CQlrRcypIzub.isMovablePos(CQC3WlUukE, CQlrRcypIzub.getYPos()))
			sq_setCurrentAxisPos(CQlrRcypIzub, 0, CQC3WlUukE);
		sq_setCurrentAxisPos(CQlrRcypIzub, 2, CQDjlw18xvp);
		break;
	}
}

function onKeyFrameFlag_Catharsis(CQjkF7vQAzMUw, CQE6gY84Ts)
{
	if (!CQjkF7vQAzMUw) return false;
	local CQ4CFuLJo589 = sq_GetSkillLevel(CQjkF7vQAzMUw, SKILL_CATHARSIS);
	local CQQSbHppBqsMUb = CQjkF7vQAzMUw.getSkillSubState();
	switch(CQQSbHppBqsMUb)
	{
	case 0:
		break;
	case 1:
		if(CQE6gY84Ts == 402)
		{
			CQjkF7vQAzMUw.sq_PlaySound("RG_SW_CATHARSIS_02");
			sq_SetCurrentPos(CQjkF7vQAzMUw, CQjkF7vQAzMUw.getVar("pos").get_vector(1), CQjkF7vQAzMUw.getVar("pos").get_vector(3), CQjkF7vQAzMUw.getVar("pos").get_vector(5));
		}
		break;
	case 4:
		if(CQE6gY84Ts == 401)	
		{
			CQjkF7vQAzMUw.getVar("licenseInfo").set_vector(2, 0);
			if(CQjkF7vQAzMUw.isMyControlObject())
			{
				CQjkF7vQAzMUw.sq_StartWrite();
				CQjkF7vQAzMUw.sq_WriteDword(SKILL_CATHARSIS);
				CQjkF7vQAzMUw.sq_WriteDword(CQjkF7vQAzMUw.sq_GetBonusRateWithPassive(SKILL_CATHARSIS, STATE_CATHARSIS, 3,1.0));	
				CQjkF7vQAzMUw.sq_WriteDword(CQjkF7vQAzMUw.sq_GetIntData(SKILL_CATHARSIS, 21));									
				CQjkF7vQAzMUw.sq_WriteDword(CQjkF7vQAzMUw.sq_GetIntData(SKILL_CATHARSIS, 22));									
				CQjkF7vQAzMUw.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
			}
		}
		break;
	}
	return true;
}

function onProcCon_Catharsis(CQLiN5bhwEj)
{
	if(!CQLiN5bhwEj) return;
	local CQlqtz91G2FOm = CQLiN5bhwEj.getSkillSubState();
	onProcConLicense(CQLiN5bhwEj);
	
}



function ChangQingATSwordmanFun1Catharsis(CQIQ9tOFdU, CQ7zPFwbsoCm)
{
	local CQr992jf2MwlvR = sq_GetCustomAttackInfo(CQIQ9tOFdU, 198);
	sq_SetCurrentAttackBonusRate(CQr992jf2MwlvR, CQ7zPFwbsoCm.readDword());
	sq_SetCurrentAttackInfo(CQIQ9tOFdU, CQr992jf2MwlvR);
	
	setCurrentAnimationFromCutomIndex(CQIQ9tOFdU, 374);
	changQingATSwordmanMyAnimationS(CQIQ9tOFdU, CQ7zPFwbsoCm.readDword()*0.01);
	
	CQIQ9tOFdU.getVar().push_vector(CQ7zPFwbsoCm.readDword());
}


function ChangQingATSwordmanFun4Catharsis(CQCNPTMBtv3, CQcGzeAtZSi1g, CQAEZAecjB)
{
	CQCNPTMBtv3.resetHitObjectList();
	return false;	
}


function ChangQingATSwordmanFun3Catharsis(CQNwwM58ScPO)
{
	if(CQNwwM58ScPO.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQNwwM58ScPO);
}


function ChangQingATSwordmanFun5Catharsis(CQbx5hHP7Ol, CQFdEQueq7Jmj)
{
	local CQgMjOc7Nz = CQbx5hHP7Ol.getState();
	switch(CQFdEQueq7Jmj)
	{
	case 401:
		local CQoHEV6ZxsNc = CQbx5hHP7Ol.getVar().get_vector(0);
		CQbx5hHP7Ol.setTimeEvent(0, CQbx5hHP7Ol.getCurrentAnimation().getDelaySum(1, 19)/CQoHEV6ZxsNc, CQoHEV6ZxsNc, true);
		local CQ2ajRKaE4WRfm = CQbx5hHP7Ol.getParent();
		local CQmeHmmTfq6 = "character/atswordman/5_blade/appendage/ap_professional.nut";
		
		local CQJYnaR4rEEX2 = CNSquirrelAppendage.sq_AppendAppendage(CQ2ajRKaE4WRfm, CQbx5hHP7Ol, SKILL_CATHARSIS, false,CQmeHmmTfq6 , false);

		local CQkRMXVH32 = CQbx5hHP7Ol.getCurrentAnimation();
		local CQa2u9ImbnDo = sq_GetAttackBoundRect(CQkRMXVH32);
		local CQ5KfbqhPFcQBn = sq_GetBoundingBoxXSize(CQa2u9ImbnDo);
		local CQwISpg1kMZ = CQ5KfbqhPFcQBn;

		if(CQJYnaR4rEEX2)
		{
			CQJYnaR4rEEX2.sq_SetValidTime(CQkRMXVH32.getDelaySum(false)); 
			CNSquirrelAppendage.sq_Append(CQJYnaR4rEEX2, CQbx5hHP7Ol, CQbx5hHP7Ol);
		
			local CQZOdKDiivQRN = CQJYnaR4rEEX2.sq_getAuraMaster("CATHARSIS");
			if(!CQZOdKDiivQRN)
				CQZOdKDiivQRN = CQJYnaR4rEEX2.sq_AddAuraMaster("CATHARSIS",CQ2ajRKaE4WRfm, CQbx5hHP7Ol, 1200, 18, 5, 0);
			CQZOdKDiivQRN.setAttractionInfo(1000, 5000, CQwISpg1kMZ.tointeger(), 50);
		}
		
		if(!CQbx5hHP7Ol.isMyControlObject()) break;
		sq_flashScreen(CQbx5hHP7Ol,50, 50, 0, 25, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQbx5hHP7Ol, 2, 840);
		break;
	case 406:
		if(!CQbx5hHP7Ol.isMyControlObject()) break;
		sq_flashScreen(CQbx5hHP7Ol,50, 50, 0, 25, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 411:
		if(!CQbx5hHP7Ol.isMyControlObject()) break;
		sq_flashScreen(CQbx5hHP7Ol,50, 50, 0, 25, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		break;
	case 416:
		if(!CQbx5hHP7Ol.isMyControlObject()) break;
		sq_flashScreen(CQbx5hHP7Ol,50, 50, 0, 25, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 419:
		local CQ2ajRKaE4WRfm = CQbx5hHP7Ol.getParent();
		if(CQ2ajRKaE4WRfm)
			CNSquirrelAppendage.sq_RemoveAppendage(CQ2ajRKaE4WRfm, "character/atswordman/5_blade/appendage/ap_professional.nut");
		break;
	}
	return true;
}
