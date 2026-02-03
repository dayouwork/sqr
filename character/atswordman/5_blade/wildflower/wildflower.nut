
function checkExecutableSkill_WildFlower(CQ26VFB7jU4VVV)
{
	if (!CQ26VFB7jU4VVV) return false;
	local CQmCW2OOSGo = CQ26VFB7jU4VVV.sq_IsUseSkill(SKILL_WILDFLOWER);
	
	if (CQmCW2OOSGo)
	{
		CQ26VFB7jU4VVV.getVar("deepDuskUse").setBool(0, false);
		CQ26VFB7jU4VVV.sq_IntVectClear();
		CQ26VFB7jU4VVV.sq_IntVectPush(0);
		CQ26VFB7jU4VVV.sq_AddSetStatePacket(STATE_WILDFLOWER, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_WildFlower(CQJV8TQw71fED)
{
	if (!CQJV8TQw71fED) return false;
	return true;
}

function onSetState_WildFlower(CQkDWrhTqb, CQao7ANLNDzv, CQ5qIMAExNKhPP, CQwllhxmaYU)
{
	if(!CQkDWrhTqb) return;
	local CQZ8LQ53fPN8A = CQkDWrhTqb.sq_GetVectorData(CQ5qIMAExNKhPP, 0);
	CQkDWrhTqb.setSkillSubState(CQZ8LQ53fPN8A);
	local CQzBQOHGr8 = sq_GetSkillLevel(CQkDWrhTqb, SKILL_WILDFLOWER);

	CQkDWrhTqb.sq_StopMove();
	switch(CQZ8LQ53fPN8A)
	{
	case 0:
		CQkDWrhTqb.sq_PlaySound("SW_WILDFLOWER_02_A");
		CQkDWrhTqb.sq_SetCurrentAnimation(ATSWORDMAN_ANI_WILDFLOWERCAST_BODY);
		Body5Blade(CQkDWrhTqb, "WILDFLOWERCAST_BODY");
		CQkDWrhTqb.getVar("extraRate").setFloat(0, 0.0);
		changQingSetAnimationATSwordman(CQkDWrhTqb, "extraRate");
		CQkDWrhTqb.getVar("licenseInfo").clear_vector();
		CQkDWrhTqb.getVar("licenseInfo").push_vector(CQkDWrhTqb.sq_GetBonusRateWithPassive(SKILL_WILDFLOWER, STATE_WILDFLOWER, 0,1.0)*CQkDWrhTqb.sq_GetIntData(SKILL_WILDFLOWER, 1));
		CQkDWrhTqb.getVar("licenseInfo").push_vector(CQkDWrhTqb.sq_GetBonusRateWithPassive(SKILL_WILDFLOWER, STATE_WILDFLOWER, 1,1.0));
		CQkDWrhTqb.getVar("licenseInfo").push_vector(CQkDWrhTqb.sq_GetBonusRateWithPassive(SKILL_WILDFLOWER, STATE_WILDFLOWER, 2,1.0));
		break;
	case 1:
		CQkDWrhTqb.sq_PlaySound("RG_SW_WILDFLOWER_02");
		local CQOF3Vui3x7H = CQkDWrhTqb.sq_GetIntData(SKILL_WILDFLOWER, 0)/100.0;
		CQkDWrhTqb.sq_SetCurrentAnimation(ATSWORDMAN_ANI_WILDFLOWERSTART_BODY);
		Body5Blade(CQkDWrhTqb, "WILDFLOWERSTART_BODY");
		local CQ8ppRcgbIaIsO = [
			"Effect/Animation/ATWildflower/WildflowerStart_07.ani",
			"Effect/Animation/ATWildflower/WildflowerStart_08.ani",
			"Effect/Animation/ATWildflower/WildflowerStart_09.ani",
			"Effect/Animation/ATWildflower/WildflowerStart_10.ani",
			"Effect/Animation/ATWildflower/WildflowerStart_11.ani"
		];
		foreach(index, path in CQ8ppRcgbIaIsO)
		{
			local CQWQ3m6NP5h = CQkDWrhTqb.sq_CreateCNRDAnimation(path);
			CQWQ3m6NP5h.setImageRateFromOriginal(CQOF3Vui3x7H, CQOF3Vui3x7H);
			CQkDWrhTqb.sq_AddStateLayerAnimation(1000 + index + 1, CQWQ3m6NP5h, 0, 0);
		}
		
		CQkDWrhTqb.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_WILDFLOWERSLASHATTACK);
		CQkDWrhTqb.sq_SetCurrentAttackBonusRate(CQkDWrhTqb.sq_GetBonusRateWithPassive(SKILL_WILDFLOWER, STATE_WILDFLOWER, 1,1.0));
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQkDWrhTqb), CQOF3Vui3x7H, CQOF3Vui3x7H, CQOF3Vui3x7H);
		changQingSetAnimationATSwordman(CQkDWrhTqb, "extraRate");
		if(!CQkDWrhTqb.isMyControlObject()) return;
		sq_flashScreen(CQkDWrhTqb,100, 700, 100, 76, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQkDWrhTqb, 3, 100);
		break;
	case 2:
		local CQOF3Vui3x7H = CQkDWrhTqb.sq_GetIntData(SKILL_WILDFLOWER, 3)/100.0;
		CQkDWrhTqb.sq_PlaySound("R_SW_WILDFLOWER_TP");
		CQkDWrhTqb.sq_SetCurrentAnimation(ATSWORDMAN_ANI_WILDFLOWEREND_BODY);
		Body5Blade(CQkDWrhTqb, "WILDFLOWEREND_BODY");
		CQkDWrhTqb.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_WILDFLOWERFINISHATTACK);
		CQkDWrhTqb.sq_SetCurrentAttackBonusRate(CQkDWrhTqb.sq_GetBonusRateWithPassive(SKILL_WILDFLOWER, STATE_WILDFLOWER, 2,1.0));
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQkDWrhTqb), CQOF3Vui3x7H, CQOF3Vui3x7H, CQOF3Vui3x7H);
		changQingSetAnimationATSwordman(CQkDWrhTqb, "extraRate");
		break;
	}
}

function onAttack_WildFlower(CQY9gXUvia, CQSMFdfdV3X8, CQfHbbVAQUQNqe, CQnaNpIWGG2Jt)
{
	if(!CQY9gXUvia || CQnaNpIWGG2Jt)	return false;
	local CQGeyKqxc1 = CQY9gXUvia.getSkillSubState();
	CQY9gXUvia.getVar("licenseInfo").set_vector(CQGeyKqxc1, 0);
	return true;
}

function onEndCurrentAni_WildFlower(CQhc972Xsbdt)
{
	if(!CQhc972Xsbdt) return;
	if(!CQhc972Xsbdt.isMyControlObject()) return;
	local CQpftYDI1SOUzB = CQhc972Xsbdt.getSkillSubState();
	switch(CQpftYDI1SOUzB)
	{
	case 2:
		CQhc972Xsbdt.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQhc972Xsbdt.sq_IntVectClear();
		CQhc972Xsbdt.sq_IntVectPush(CQpftYDI1SOUzB + 1);
		CQhc972Xsbdt.sq_AddSetStatePacket(STATE_WILDFLOWER, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_WildFlower(CQ3R9uWwWdT, CQq2PHl5LYH8x)
{
	if (!CQ3R9uWwWdT) return false;
	local CQKKx53KhP = sq_GetSkillLevel(CQ3R9uWwWdT, SKILL_WILDFLOWER);
	local CQTIZzFEA7B2 = CQ3R9uWwWdT.getSkillSubState();
	switch(CQTIZzFEA7B2)
	{
	case 0:
		if(CQq2PHl5LYH8x == 401)
		{
			
			sq_AddDrawOnlyAniFromParent(CQ3R9uWwWdT, "character/swordman/effect/animation/atwildflower/start_dustback_00.ani", 0, 0, 0);
		}
		break;
	case 1:
		if(CQq2PHl5LYH8x == 406)	
		{
			CQ3R9uWwWdT.getVar("licenseInfo").set_vector(0, 0);
			if(CQ3R9uWwWdT.isMyControlObject())
			{
				sq_SetMyShake(CQ3R9uWwWdT, 3, 200);
				CQ3R9uWwWdT.sq_StartWrite();
				CQ3R9uWwWdT.sq_WriteDword(SKILL_WILDFLOWER);
				CQ3R9uWwWdT.sq_WriteDword(CQ3R9uWwWdT.sq_GetBonusRateWithPassive(SKILL_WILDFLOWER, STATE_WILDFLOWER, 0,1.0));	
				CQ3R9uWwWdT.sq_WriteDword(CQ3R9uWwWdT.sq_GetIntData(SKILL_WILDFLOWER, 5));										
				CQ3R9uWwWdT.sq_WriteDword(CQ3R9uWwWdT.sq_GetIntData(SKILL_WILDFLOWER, 1));										
				CQ3R9uWwWdT.sq_WriteFloat(CQ3R9uWwWdT.getVar("aniSpeedRate").getFloat(0));										
				CQ3R9uWwWdT.sq_SendCreatePassiveObjectPacket(24381, 0, 200, 0, 89);
			}
		}
		break;
	case 2:
		if(CQq2PHl5LYH8x == 403)	
		{
			sq_AddDrawOnlyAniFromParent(CQ3R9uWwWdT, "character/swordman/effect/animation/atwildflower/endattackbback_00.ani", 0, -1, 0);
			local CQsWwtvk6erLkA = CQ3R9uWwWdT.getVar("aniSpeedRate").getFloat(0);
			local CQ6v5F92mI5 = CQ3R9uWwWdT.sq_GetIntData(SKILL_WILDFLOWER, 3)/100.0;
			
			local CQega2ZpB5EiT = [
				"character/swordman/effect/animation/atwildflower/wildflowerend_00.ani",
				"character/swordman/effect/animation/atwildflower/wildflowerend_01.ani",
				"character/swordman/effect/animation/atwildflower/wildflowerend_06.ani",
				"character/swordman/effect/animation/atwildflower/wildflowerend_07.ani"
			];
			foreach(index, path in CQega2ZpB5EiT)
			{
				local CQX35TEUzq = sq_AddDrawOnlyAniFromParent(CQ3R9uWwWdT, path, 0, 0, 0);
				changQingATSwordmanMyAnimationS(CQX35TEUzq, CQ6v5F92mI5);
				changQingSetFloatSizeATSwordman(CQX35TEUzq, CQsWwtvk6erLkA);
			}
			CQ3R9uWwWdT.sq_PlaySound("WILDFLOWER_FINALCUT");
			if(!CQ3R9uWwWdT.isMyControlObject()) break;
			sq_flashScreen(CQ3R9uWwWdT,0, 100, 50, 127, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQ3R9uWwWdT, 8, 200);	
		}
		break;
	}
	return true;
}

function onProcCon_WildFlower(CQxZEenRHaSx)
{
	if(!CQxZEenRHaSx) return;
	onProcConLicense(CQxZEenRHaSx);
	
}



function ChangQingATSwordmanFun1WildFlower(CQOPjAdFf3xfhO, CQ8yHMPueU)
{
	local CQWnUhwY2FqZ = sq_GetCustomAttackInfo(CQOPjAdFf3xfhO, 195);
	sq_SetCurrentAttackBonusRate(CQWnUhwY2FqZ, CQ8yHMPueU.readDword());
	sq_SetCurrentAttackInfo(CQOPjAdFf3xfhO, CQWnUhwY2FqZ);
	
	setCurrentAnimationFromCutomIndex(CQOPjAdFf3xfhO, 370);
	changQingATSwordmanMyAnimationS(CQOPjAdFf3xfhO, CQ8yHMPueU.readDword()*0.01);
	local CQVjMQjBv11AdQ = CQ8yHMPueU.readDword();
	local CQY5uOMAOby = CQOPjAdFf3xfhO.getCurrentAnimation().getDelaySum(0, 6)/CQVjMQjBv11AdQ;
	CQOPjAdFf3xfhO.setTimeEvent(0, CQY5uOMAOby, CQVjMQjBv11AdQ, true);
	changQingSetFloatSizeATSwordman(CQOPjAdFf3xfhO, CQ8yHMPueU.readFloat());
}


function ChangQingATSwordmanFun4WildFlower(CQSXfVArjS8qM, CQMAuRr8ud, CQnufU6X7Ykf1A)
{
	CQSXfVArjS8qM.resetHitObjectList();
	return false;	
}


function ChangQingATSwordmanFun3WildFlower(CQGUAaJIqPG)
{
	if(CQGUAaJIqPG.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQGUAaJIqPG);
}
