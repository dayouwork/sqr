
function checkExecutableSkill_ATMoonLightSlash(CQgvsmtYvvi)
{
	if (!CQgvsmtYvvi) return false;
	local CQm6n1zInknwOg = CQgvsmtYvvi.sq_IsUseSkill(SKILL_MOONLIGHTSLASH);
	
	if (CQm6n1zInknwOg)
	{
		CQgvsmtYvvi.sq_IntVectClear();
		CQgvsmtYvvi.sq_IntVectPush(0);
		CQgvsmtYvvi.sq_AddSetStatePacket(STATE_MOONLIGHTSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ATMoonLightSlash(CQO3DnH5az3ZR)
{
	if (!CQO3DnH5az3ZR) return false;
	return true;
}

function onSetState_ATMoonLightSlash(CQN8G9h5rCNdL, CQWevGwKNFGtd, CQVcV4jQe1, CQffWzMkJbCk)
{
	if(!CQN8G9h5rCNdL) return;
	local CQu18WA2vSw = CQN8G9h5rCNdL.sq_GetVectorData(CQVcV4jQe1, 0);
	CQN8G9h5rCNdL.setSkillSubState(CQu18WA2vSw);
	local CQMJODrpOd4d1 = sq_GetSkillLevel(CQN8G9h5rCNdL, SKILL_MOONLIGHTSLASH);

	CQN8G9h5rCNdL.sq_StopMove();
	CQN8G9h5rCNdL.sq_ZStop();
	switch(CQu18WA2vSw)
	{
	case 0:
		CQN8G9h5rCNdL.sq_SetCurrentAnimation(ATSWORDMAN_ANI_MOONLIGHTSLASH_READY);
		CQN8G9h5rCNdL.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_MOONSLASHREADY);
		CQN8G9h5rCNdL.sq_SetCurrentAttackBonusRate(CQN8G9h5rCNdL.sq_GetBonusRateWithPassive(SKILL_MOONLIGHTSLASH, STATE_MOONLIGHTSLASH, 0,1.0));
		break;
	case 1:
		CQN8G9h5rCNdL.sq_SetCurrentAnimation(ATSWORDMAN_ANI_MOONLIGHTSLASH_CUT);
		CQN8G9h5rCNdL.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_MOONSLASHCUT);
		CQN8G9h5rCNdL.sq_SetCurrentAttackBonusRate(CQN8G9h5rCNdL.sq_GetBonusRateWithPassive(SKILL_MOONLIGHTSLASH, STATE_MOONLIGHTSLASH, 0,1.0));
		break;
	case 2:
		CQN8G9h5rCNdL.sq_SetCurrentAnimation(ATSWORDMAN_ANI_MOONLIGHTSLASH_DASH);
		CQN8G9h5rCNdL.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_MOONSLASHDASH);
		CQN8G9h5rCNdL.sq_SetCurrentAttackBonusRate(CQN8G9h5rCNdL.sq_GetBonusRateWithPassive(SKILL_MOONLIGHTSLASH, STATE_MOONLIGHTSLASH, 2,1.0));
		CQN8G9h5rCNdL.getVar("pos").clear_vector();
		CQN8G9h5rCNdL.getVar("pos").push_vector(CQN8G9h5rCNdL.getXPos());
		CQN8G9h5rCNdL.getVar("pos").push_vector(sq_GetDistancePos(CQN8G9h5rCNdL.getXPos(), CQN8G9h5rCNdL.getDirection(), 360));
		break;
	case 3:
		CQN8G9h5rCNdL.sq_SetCurrentAnimation(ATSWORDMAN_ANI_MOONLIGHTSLASH_UPPER);
		CQN8G9h5rCNdL.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_MOONSLASHUPPER);
		CQN8G9h5rCNdL.sq_SetCurrentAttackBonusRate(CQN8G9h5rCNdL.sq_GetBonusRateWithPassive(SKILL_MOONLIGHTSLASH, STATE_MOONLIGHTSLASH, 3,1.0));
		CQN8G9h5rCNdL.getVar("pos").clear_vector();
		CQN8G9h5rCNdL.getVar("pos").push_vector(CQN8G9h5rCNdL.getXPos());
		CQN8G9h5rCNdL.getVar("pos").push_vector(sq_GetDistancePos(CQN8G9h5rCNdL.getXPos(), CQN8G9h5rCNdL.getDirection(), -360));
		break;
	case 4:
		CQN8G9h5rCNdL.sq_SetCurrentAnimation(ATSWORDMAN_ANI_MOONLIGHTSLASH_SLASH);
		CQN8G9h5rCNdL.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_MOONSLASHSLASH);
		CQN8G9h5rCNdL.sq_SetCurrentAttackBonusRate(CQN8G9h5rCNdL.sq_GetBonusRateWithPassive(SKILL_MOONLIGHTSLASH, STATE_MOONLIGHTSLASH, 5,1.0));
		CQN8G9h5rCNdL.getVar("pos").clear_vector();
		CQN8G9h5rCNdL.getVar("pos").push_vector(CQN8G9h5rCNdL.getXPos());
		CQN8G9h5rCNdL.getVar("pos").push_vector(sq_GetDistancePos(CQN8G9h5rCNdL.getXPos(), CQN8G9h5rCNdL.getDirection(), 180));
		break;
	case 5:
		CQN8G9h5rCNdL.sq_SetCurrentAnimation(ATSWORDMAN_ANI_MOONLIGHTSLASH_SLASH_UPPER);
		CQN8G9h5rCNdL.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_MOONSLASHSLASHUPPER);
		CQN8G9h5rCNdL.sq_SetCurrentAttackBonusRate(CQN8G9h5rCNdL.sq_GetBonusRateWithPassive(SKILL_MOONLIGHTSLASH, STATE_MOONLIGHTSLASH, 6,1.0));
		CQN8G9h5rCNdL.getVar("pos").clear_vector();
		CQN8G9h5rCNdL.getVar("pos").push_vector(CQN8G9h5rCNdL.getXPos());
		CQN8G9h5rCNdL.getVar("pos").push_vector(sq_GetDistancePos(CQN8G9h5rCNdL.getXPos(), CQN8G9h5rCNdL.getDirection(), -180));
		break;
	case 6:
		CQN8G9h5rCNdL.sq_SetCurrentAnimation(ATSWORDMAN_ANI_MOONLIGHTSLASH_FINISH);
		CQN8G9h5rCNdL.getVar("ATMoonLightSlash").setInt(0, CQN8G9h5rCNdL.getDirection());
		break;
	case 7:
		CQN8G9h5rCNdL.setDirection(CQN8G9h5rCNdL.sq_GetVectorData(CQVcV4jQe1, 1));
		CQN8G9h5rCNdL.sq_SetCurrentAnimation(ATSWORDMAN_ANI_MOONLIGHTSLASH_FINISH_EXP);
		CQN8G9h5rCNdL.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_MOONSLASHSLASHFINISHEXP);
		CQN8G9h5rCNdL.sq_SetCurrentAttackBonusRate(CQN8G9h5rCNdL.sq_GetBonusRateWithPassive(SKILL_MOONLIGHTSLASH, STATE_MOONLIGHTSLASH, 7,1.0));
		break;
	}
	CQN8G9h5rCNdL.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onTimeEvent_ATMoonLightSlash(CQnsz16U4Y, CQGrLkJguPfK, CQhYleiFC7PPVE)
{
	if(!CQnsz16U4Y) return false;
	CQnsz16U4Y.resetHitObjectList();
	return false;
}

function onEndState_ATMoonLightSlash(CQpRLPYuTxz, CQ32QN7RFIKmD)
{
	if(!CQpRLPYuTxz) return;
	if(CQ32QN7RFIKmD != STATE_MOONLIGHTSLASH)
	{
		CQpRLPYuTxz.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, true);
		if(!CQpRLPYuTxz.isMyControlObject()) return;
		local CQqK4hKB95 = CQpRLPYuTxz.getVar("flashobj").getObject(0);
		if(CQqK4hKB95)
		{
			local CQKOpqmAQqNd = sq_GetCNRDObjectToFlashScreen(CQqK4hKB95);
			if(CQKOpqmAQqNd)
				CQKOpqmAQqNd.fadeOut();
		}
	}
}

function onEndCurrentAni_ATMoonLightSlash(CQTthIRYMaW1Oq)
{
	if(!CQTthIRYMaW1Oq) return;
	if(!CQTthIRYMaW1Oq.isMyControlObject()) return;
	local CQsbGVB8c37 = CQTthIRYMaW1Oq.getSkillSubState();
	switch(CQsbGVB8c37)
	{
	case 7:
		CQTthIRYMaW1Oq.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 6:
		CQTthIRYMaW1Oq.sq_IntVectClear();
		CQTthIRYMaW1Oq.sq_IntVectPush(CQsbGVB8c37 + 1);	
		CQTthIRYMaW1Oq.sq_IntVectPush(CQTthIRYMaW1Oq.getVar("ATMoonLightSlash").getInt(0));
		CQTthIRYMaW1Oq.sq_AddSetStatePacket(STATE_MOONLIGHTSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQTthIRYMaW1Oq.sq_IntVectClear();
		CQTthIRYMaW1Oq.sq_IntVectPush(CQsbGVB8c37 + 1);
		CQTthIRYMaW1Oq.sq_AddSetStatePacket(STATE_MOONLIGHTSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_ATMoonLightSlash(CQ6nnfOXKUaPP)
{
	if(!CQ6nnfOXKUaPP) return;
	local CQejGUQrgF = CQ6nnfOXKUaPP.getSkillSubState();
	switch(CQejGUQrgF)
	{
	case 2:
	case 5:
		local CQX5bEhlt1Dq = sq_GetCurrentAnimation(CQ6nnfOXKUaPP);
		local CQxXNZF55bYzaU = CQ6nnfOXKUaPP.sq_GetStateTimer();
		local CQPAy9tsUSX = sq_GetUniformVelocity(CQ6nnfOXKUaPP.getVar("pos").get_vector(0), CQ6nnfOXKUaPP.getVar("pos").get_vector(1), CQxXNZF55bYzaU, CQX5bEhlt1Dq.getDelaySum(0, 1));
		if(CQ6nnfOXKUaPP.isMovablePos(CQPAy9tsUSX, CQ6nnfOXKUaPP.getYPos()))
			sq_setCurrentAxisPos(CQ6nnfOXKUaPP, 0, CQPAy9tsUSX);
		break;
	case 3:
		local CQX5bEhlt1Dq = sq_GetCurrentAnimation(CQ6nnfOXKUaPP);
		local CQxXNZF55bYzaU = CQ6nnfOXKUaPP.sq_GetStateTimer();
		local CQPAy9tsUSX = sq_GetUniformVelocity(CQ6nnfOXKUaPP.getVar("pos").get_vector(0), CQ6nnfOXKUaPP.getVar("pos").get_vector(1), CQxXNZF55bYzaU, CQX5bEhlt1Dq.getDelaySum(0, 0));
		if(CQ6nnfOXKUaPP.isMovablePos(CQPAy9tsUSX, CQ6nnfOXKUaPP.getYPos()))
			sq_setCurrentAxisPos(CQ6nnfOXKUaPP, 0, CQPAy9tsUSX);
		local CQR6X6ypd7d = sq_GetUniformVelocity(0, 180, CQxXNZF55bYzaU, CQX5bEhlt1Dq.getDelaySum(0, 0));
		sq_setCurrentAxisPos(CQ6nnfOXKUaPP, 2, CQR6X6ypd7d);
		break;
	case 4:
		local CQX5bEhlt1Dq = sq_GetCurrentAnimation(CQ6nnfOXKUaPP);
		local CQxXNZF55bYzaU = CQ6nnfOXKUaPP.sq_GetStateTimer();
		local CQPAy9tsUSX = sq_GetUniformVelocity(CQ6nnfOXKUaPP.getVar("pos").get_vector(0), CQ6nnfOXKUaPP.getVar("pos").get_vector(1), CQxXNZF55bYzaU, CQX5bEhlt1Dq.getDelaySum(0, 0));
		if(CQ6nnfOXKUaPP.isMovablePos(CQPAy9tsUSX, CQ6nnfOXKUaPP.getYPos()))
			sq_setCurrentAxisPos(CQ6nnfOXKUaPP, 0, CQPAy9tsUSX);
		local CQR6X6ypd7d = sq_GetUniformVelocity(180, 0, CQxXNZF55bYzaU, CQX5bEhlt1Dq.getDelaySum(0, 0));
		sq_setCurrentAxisPos(CQ6nnfOXKUaPP, 2, CQR6X6ypd7d);
		break;
	case 6:
		if(CQ6nnfOXKUaPP.sq_GetInputDirection(0) < 4)
			CQ6nnfOXKUaPP.getVar("ATMoonLightSlash").setInt(0, CQ6nnfOXKUaPP.sq_GetInputDirection(0));
		local CQR6X6ypd7d = sq_GetUniformVelocity(0, 180, CQ6nnfOXKUaPP.sq_GetStateTimer(), sq_GetCurrentAnimation(CQ6nnfOXKUaPP).getDelaySum(0, 0));
		sq_setCurrentAxisPos(CQ6nnfOXKUaPP, 2, CQR6X6ypd7d);
		break;
	case 7:
		local CQR6X6ypd7d = sq_GetUniformVelocity(180, 0, CQ6nnfOXKUaPP.sq_GetStateTimer(), sq_GetCurrentAnimation(CQ6nnfOXKUaPP).getDelaySum(0, 0));
		sq_setCurrentAxisPos(CQ6nnfOXKUaPP, 2, CQR6X6ypd7d);
		break;
	}
}

function onKeyFrameFlag_ATMoonLightSlash(CQ4BJBeyXU, CQQFURkckFEp)
{
	if (!CQ4BJBeyXU) return false;
	local CQLpHm18DMgwkQ = sq_GetSkillLevel(CQ4BJBeyXU, SKILL_MOONLIGHTSLASH);
	local CQlEUsSP8bS = CQ4BJBeyXU.getSkillSubState();
	switch(CQlEUsSP8bS)
	{
	case 0:
		if(CQQFURkckFEp == 405)
		{
			CQ4BJBeyXU.sq_PlaySound("MOON_LIGHT_SLASH_CAST");
			CQ4BJBeyXU.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON,false);
		}
		else if(CQQFURkckFEp == 0)
			sq_CreateDrawOnlyObject(CQ4BJBeyXU, "character/swordman/effect/animation/atmakelotusslash/atmakelotusslash_step01c_dust04.ani", 2, true);
		
		if(!CQ4BJBeyXU.isMyControlObject()) break;
		if(CQQFURkckFEp == 405)
		{
			local CQIw1XWeESxgT = sq_flashScreen(CQ4BJBeyXU, 100, 14600, 0, 204, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			CQ4BJBeyXU.getVar("flashobj").setObject(0,CQIw1XWeESxgT);
			sq_SetMyShake(CQ4BJBeyXU, 5, 50);
		}
		else if(CQQFURkckFEp == 411)
			sq_SetMyShake(CQ4BJBeyXU, 4, 100);
		else if(CQQFURkckFEp == 0)
		{
			sq_flashScreen(CQ4BJBeyXU,0, 50, 0, 76, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQ4BJBeyXU, 9, 200);
		}
		break;
	case 1:
		if(CQQFURkckFEp == 400)
			CQ4BJBeyXU.setTimeEvent(0, CQ4BJBeyXU.sq_GetDelaySum()/18, 17, true);
		if(!CQ4BJBeyXU.isMyControlObject()) break;
		sq_flashScreen(CQ4BJBeyXU,0, 20, 0, 76, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		break;
	case 2:
		if(!CQ4BJBeyXU.isMyControlObject()) break;
		sq_flashScreen(CQ4BJBeyXU,0, 100, 0, 76, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		sq_SetMyShake(CQ4BJBeyXU, 5, 240);	
		break;
	case 3:
		if(!CQ4BJBeyXU.isMyControlObject()) break;
		sq_SetMyShake(CQ4BJBeyXU, 3, 10);
		break;
	case 4:
		if(CQQFURkckFEp == 401)
			CQ4BJBeyXU.sq_PlaySound("SW_MOON_LIGHT_SLASH_05");
		if(!CQ4BJBeyXU.isMyControlObject()) break;
		if(CQQFURkckFEp == 0)
			sq_flashScreen(CQ4BJBeyXU,0, 40, 0, 102, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		else if(CQQFURkckFEp == 401)
			sq_SetMyShake(CQ4BJBeyXU, 7, 150);	
		break;
	case 5:
		
		break;
	case 6:
		if(!CQ4BJBeyXU.isMyControlObject()) break;
		if(CQQFURkckFEp == 400)
			sq_flashScreen(CQ4BJBeyXU,0, 20, 0, 76, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		else if(CQQFURkckFEp == 401)
		{
			CQ4BJBeyXU.getVar("SlashCutscene").clear_ani_vector();
			CQ4BJBeyXU.getVar("SlashCutscene").push_ani_vector(sq_CreateAnimation("", "etc/ultimateskillani/atsword_swordempress2nd.ani"));
		
		}
		else if(CQQFURkckFEp == 0)
			sq_flashScreen(CQ4BJBeyXU,0, 20, 0, 51, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		else if(CQQFURkckFEp == 404)
			sq_flashScreen(CQ4BJBeyXU,0, 100, 0, 127, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		break;
	case 7:
		if(CQQFURkckFEp == 400)
			CQ4BJBeyXU.sq_PlaySound("R_SW_MOON_LIGHT_SLASH_07");
		if(!CQ4BJBeyXU.isMyControlObject() || CQQFURkckFEp != 400) break;
		sq_flashScreen(CQ4BJBeyXU,0, 60, 0, 127, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQ4BJBeyXU, 10, 700);
		break;
	}
	return true;
}

function onAttack_ATMoonLightSlash(CQ7xidllN9, CQrdfbKZxYq7, CQCMSpoaJP1Bgm, CQcHYLvqR7y)
{
	if(!CQ7xidllN9 || CQcHYLvqR7y)	return false;
	if(!CQrdfbKZxYq7.isObjectType(17)) 	return false;
	local CQAaS784Ww8s3 = CQ7xidllN9.getSkillSubState();
	if(CQAaS784Ww8s3 == 7) return true;
	if(sq_IsHoldable(CQ7xidllN9, CQrdfbKZxYq7) && !CNSquirrelAppendage.sq_IsAppendAppendage(CQrdfbKZxYq7, "character/atswordman/4_vegabond/moonlightslash/ap_moonlightslash.nut"))
	{
		local CQdecYLH4I = CNSquirrelAppendage.sq_AppendAppendage(CQrdfbKZxYq7, CQ7xidllN9, SKILL_MOONLIGHTSLASH, false, "character/atswordman/4_vegabond/moonlightslash/ap_moonlightslash.nut", true);
		if(CQdecYLH4I)
			sq_HoldAndDelayDie(CQrdfbKZxYq7, CQ7xidllN9, true, true, true, 150, 150, ENUM_DIRECTION_NEUTRAL, CQdecYLH4I);
	}
	return true;
}
