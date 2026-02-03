
function checkExecutableSkill_GigaBlade(CQupPQw5J7Bk)
{
	if (!CQupPQw5J7Bk) return false;
	local CQMQxIjsvzr8Sk = CQupPQw5J7Bk.sq_IsUseSkill(SKILL_GIGABLADE);
	
	if (CQMQxIjsvzr8Sk)
	{
		CQupPQw5J7Bk.sq_IntVectClear();
		CQupPQw5J7Bk.sq_IntVectPush(0);
		CQupPQw5J7Bk.sq_AddSetStatePacket(STATE_GIGABLADE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_GigaBlade(CQnzXV1qIs5)
{
	if (!CQnzXV1qIs5) return false;
	return true;
}

function onSetState_GigaBlade(CQG9eRSj35pHF, CQhM5UrJyq, CQpHwa6oXESP, CQ3a5ZJnk2xuPh)
{
	if(!CQG9eRSj35pHF) return;
	local CQTea9i1DULmE = CQG9eRSj35pHF.sq_GetVectorData(CQpHwa6oXESP, 0);
	CQG9eRSj35pHF.setSkillSubState(CQTea9i1DULmE);
	local CQsckbYF8o = sq_GetSkillLevel(CQG9eRSj35pHF, SKILL_GIGABLADE);
	local CQ6YHo7yQM1d = CQsckbYF8o > 2 ? 0.1:0.0;
	
	CQG9eRSj35pHF.sq_StopMove();
	switch(CQTea9i1DULmE)
	{
	case 0:
		CQG9eRSj35pHF.sq_SetCurrentAnimation(ATSWORDMAN_ANI_GIGABLADECAST);
		BodyCalldaimus(CQG9eRSj35pHF, "GIGABLADECAST");
		if(CQG9eRSj35pHF.isMyControlObject())
		{
			local CQeRUKKfMvy1ue = CQG9eRSj35pHF.getVar();
			local CQX217mBcS8 = sq_flashScreen(CQG9eRSj35pHF,150, 10500, 300, 100, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			CQeRUKKfMvy1ue.setObject(0,CQX217mBcS8);
		}
		break;
	case 1:
		CQG9eRSj35pHF.sq_PlaySound("GIGA_SWORD");
		CQG9eRSj35pHF.sq_SetCurrentAnimation(ATSWORDMAN_ANI_GIGABLADESLASH);
		BodyCalldaimus(CQG9eRSj35pHF, "GIGABLADESLASH");
		CQG9eRSj35pHF.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_GIGABLADESLASH);
		CQG9eRSj35pHF.sq_SetCurrentAttackBonusRate(CQG9eRSj35pHF.sq_GetBonusRateWithPassive(SKILL_GIGABLADE, STATE_GIGABLADE, 4,1.0 + CQ6YHo7yQM1d));
		break;
	case 2:
		CQG9eRSj35pHF.sq_SetCurrentAnimation(ATSWORDMAN_ANI_GIGABLADEGATE);
		CQG9eRSj35pHF.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_GIGABLADEGATE);
		CQG9eRSj35pHF.sq_SetCurrentAttackBonusRate(CQG9eRSj35pHF.sq_GetBonusRateWithPassive(SKILL_GIGABLADE, STATE_GIGABLADE, 4,1.0 + CQ6YHo7yQM1d));
		if(CQsckbYF8o > 5)
		{
			CQG9eRSj35pHF.sq_StartWrite();
			CQG9eRSj35pHF.sq_WriteDword(SKILL_GIGABLADE);
			CQG9eRSj35pHF.sq_WriteDword(0);
			CQG9eRSj35pHF.sq_WriteDword(CQG9eRSj35pHF.sq_GetBonusRateWithPassive(SKILL_GIGABLADE, STATE_GIGABLADE, 7,1.0 + CQ6YHo7yQM1d));	
			CQG9eRSj35pHF.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		}
		break;
	case 3:	
		CQG9eRSj35pHF.sq_SetCurrentAnimation(ATSWORDMAN_ANI_GIGABLADEDASH);
		BodyCalldaimus(CQG9eRSj35pHF, "GIGABLADEDASH");
		CQG9eRSj35pHF.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_GIGABLADEGATE);
		CQG9eRSj35pHF.sq_SetCurrentAttackBonusRate(CQG9eRSj35pHF.sq_GetBonusRateWithPassive(SKILL_GIGABLADE, STATE_GIGABLADE, 0,1.0 + CQ6YHo7yQM1d));
		CQG9eRSj35pHF.getVar("pos").clear_vector();
		CQG9eRSj35pHF.getVar("pos").push_vector(CQG9eRSj35pHF.getXPos());
		CQG9eRSj35pHF.getVar("pos").push_vector(sq_GetDistancePos(CQG9eRSj35pHF.getXPos(), CQG9eRSj35pHF.getDirection(), 200));
		break;
	case 4:	
		CQG9eRSj35pHF.sq_SetCurrentAnimation(ATSWORDMAN_ANI_GIGABLADEFINISH);
		BodyCalldaimus(CQG9eRSj35pHF, "GIGABLADEFINISH");
		CQG9eRSj35pHF.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_GIGABLADEFINISH);
		CQG9eRSj35pHF.sq_SetCurrentAttackBonusRate(CQG9eRSj35pHF.sq_GetBonusRateWithPassive(SKILL_GIGABLADE, STATE_GIGABLADE, 0,1.0 + CQ6YHo7yQM1d));
		CQG9eRSj35pHF.getVar("pos").clear_vector();
		CQG9eRSj35pHF.getVar("pos").push_vector(CQG9eRSj35pHF.getXPos());
		CQG9eRSj35pHF.getVar("pos").push_vector(sq_GetDistancePos(CQG9eRSj35pHF.getXPos(), CQG9eRSj35pHF.getDirection(), -200));
		break;
	case 5:
		CQG9eRSj35pHF.sq_SetCurrentAnimation(ATSWORDMAN_ANI_GIGABLADERETURNSWORD);
		break;
	case 6:
		CQG9eRSj35pHF.sq_SetCurrentAnimation(ATSWORDMAN_ANI_GIGABLADEPOWERSLASH);
		BodyCalldaimus(CQG9eRSj35pHF, "GIGABLADEPOWERSLASH");
		CQG9eRSj35pHF.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_GIGABLADEFINISH);
		CQG9eRSj35pHF.sq_SetCurrentAttackBonusRate(CQG9eRSj35pHF.sq_GetBonusRateWithPassive(SKILL_GIGABLADE, STATE_GIGABLADE, 1,1.0 + CQ6YHo7yQM1d));
		break;
	}
	CQG9eRSj35pHF.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndState_GigaBlade(CQxKicgPKBsPi, CQPI1uBcRc)
{
	if(!CQxKicgPKBsPi) return;
	if(CQPI1uBcRc != STATE_GIGABLADE && CQxKicgPKBsPi.isMyControlObject())
	{
		local CQ9WuGO8WPGq = CQxKicgPKBsPi.getVar().getObject(0);
		if(CQ9WuGO8WPGq)
		{
			local CQtvf4QO47vzWQ = sq_GetCNRDObjectToFlashScreen(CQ9WuGO8WPGq);
			if(CQtvf4QO47vzWQ)
				CQtvf4QO47vzWQ.fadeOut();
		}
	}
	
}

function getScrollBasisPos_GigaBlade(CQBgSzhenzC)
{
	if (!CQBgSzhenzC) return;
	local CQv3YWFlAsw2v = CQBgSzhenzC.getSkillSubState();

	if (CQBgSzhenzC.isMyControlObject())
	{
		local CQDLCDtLT5 = sq_GetDistancePos(CQBgSzhenzC.getXPos(), CQBgSzhenzC.getDirection(), 300);
		local CQRPr2zaoqoX = CQBgSzhenzC.getXPos();
		
		switch(CQv3YWFlAsw2v)
		{
		case 0:
			local CQuy7k4q9EfDz = CQBgSzhenzC.sq_GetStateTimer();
			CQRPr2zaoqoX = sq_GetUniformVelocity(CQRPr2zaoqoX, CQDLCDtLT5, CQuy7k4q9EfDz, sq_GetCurrentAnimation(CQBgSzhenzC).getDelaySum(0, 1));
			CQBgSzhenzC.sq_SetCameraScrollPosition(CQRPr2zaoqoX, CQBgSzhenzC.getYPos(), 0); 
			return true;
			break;
		case 1:
		case 2:
		case 3:
		case 4:
			CQRPr2zaoqoX = CQDLCDtLT5;
			CQBgSzhenzC.sq_SetCameraScrollPosition(CQRPr2zaoqoX, CQBgSzhenzC.getYPos(), 0); 
			return true;
			break;
		case 5:
			local CQuy7k4q9EfDz = CQBgSzhenzC.sq_GetStateTimer();
			CQRPr2zaoqoX = sq_GetUniformVelocity(CQDLCDtLT5, CQRPr2zaoqoX, CQuy7k4q9EfDz, sq_GetCurrentAnimation(CQBgSzhenzC).getDelaySum(false));
			CQBgSzhenzC.sq_SetCameraScrollPosition(CQRPr2zaoqoX, CQBgSzhenzC.getYPos(), 0); 
			return true;
			break;
		}
	}

	return false;
}

function onEndCurrentAni_GigaBlade(CQnj7AuHHUlw)
{
	if(!CQnj7AuHHUlw) return;
	if(!CQnj7AuHHUlw.isMyControlObject()) return;
	
	local CQG5sNdoYFKYj1 = CQnj7AuHHUlw.getSkillSubState();
	switch(CQG5sNdoYFKYj1)
	{
	case 6:
		CQnj7AuHHUlw.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQnj7AuHHUlw.sq_IntVectClear();
		CQnj7AuHHUlw.sq_IntVectPush(CQG5sNdoYFKYj1 + 1);
		CQnj7AuHHUlw.sq_AddSetStatePacket(STATE_GIGABLADE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_GigaBlade(CQhXThXhIMU)
{
	if(!CQhXThXhIMU) return;
	local CQpAKqaM2vN4k = CQhXThXhIMU.getSkillSubState();
	switch(CQpAKqaM2vN4k)
	{
	case 3:
	case 4:
		local CQ3uqIUDtS = CQhXThXhIMU.getVar("pos").get_vector(0);
		local CQTi3VfbZ97D6Q = CQhXThXhIMU.getVar("pos").get_vector(1);
		local CQsmofCdjca = sq_GetCurrentAnimation(CQhXThXhIMU);
		local CQ6T2UeVSOhe8 = CQpAKqaM2vN4k == 4 ? CQsmofCdjca.getDelaySum(0, 5):CQsmofCdjca.getDelaySum(false);
		local CQe7oakt77 = CQhXThXhIMU.sq_GetStateTimer();
		local CQXVgZ1cpzYg = sq_GetUniformVelocity(CQ3uqIUDtS, CQTi3VfbZ97D6Q, CQe7oakt77, CQ6T2UeVSOhe8);
		if(CQhXThXhIMU.isMovablePos(CQXVgZ1cpzYg, CQhXThXhIMU.getYPos()))
			sq_setCurrentAxisPos(CQhXThXhIMU, 0, CQXVgZ1cpzYg);
		if(CQpAKqaM2vN4k == 4 && sq_GetCurrentFrameIndex(CQhXThXhIMU) > 5 && CQhXThXhIMU.isMyControlObject())
		{
			CQhXThXhIMU.sq_IntVectClear();
			CQhXThXhIMU.sq_IntVectPush(CQpAKqaM2vN4k + 1);
			CQhXThXhIMU.sq_AddSetStatePacket(STATE_GIGABLADE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	}
}

function onAttack_GigaBlade(CQxDF9DCNsX44k, CQPpvvWOx4Q, CQ9QBoleJq2D5, CQtztKK6RE)
{
	if(!CQxDF9DCNsX44k || CQtztKK6RE)	return false;
	if(!CQPpvvWOx4Q.isObjectType(17)) 	return false;
	local CQB9B6oLW2ds = CQxDF9DCNsX44k.getSkillSubState();
	switch(CQB9B6oLW2ds)
	{
	case 2:
		local CQvNWcva3nOW1h = sq_GetCenterXPos(CQ9QBoleJq2D5);
		local CQDG8u8kbFT = sq_GetCenterZPos(CQ9QBoleJq2D5) - CQPpvvWOx4Q.getZPos();
		sq_AddDrawOnlyAniFromParent(CQPpvvWOx4Q, "passiveobject/changqing_751675335_new/atswordman/animation/atgigabladekelkusexp/gigablade_specialatk_06.ani", 0, 0, CQDG8u8kbFT);
		local CQREOGL3XMHkJ = getObjectATSwordmanChangQing(CQxDF9DCNsX44k, 24381, "skill", SKILL_GIGABLADE, 20);
		if(CQREOGL3XMHkJ)
		{
			if(CQPpvvWOx4Q.isInDamagableState(CQREOGL3XMHkJ))
				sq_SendHitObjectPacket(CQREOGL3XMHkJ, CQPpvvWOx4Q, 0, 0, CQDG8u8kbFT);
		}
		break;
	}
	
	return true;
}

function onKeyFrameFlag_GigaBlade(CQiwz4pHkv, CQ1xZzgUiABB)
{
	if (!CQiwz4pHkv) return false;
	local CQUdQWNg89rHD2 = sq_GetSkillLevel(CQiwz4pHkv, SKILL_GIGABLADE);
	local CQHM4DPMQc5 = CQiwz4pHkv.getSkillSubState();
	switch(CQHM4DPMQc5)
	{
	case 2:
		if(CQ1xZzgUiABB > 400)
			CQiwz4pHkv.resetHitObjectList();
		break;
	case 1:
		if(CQ1xZzgUiABB > 400)
			CQiwz4pHkv.resetHitObjectList();
		break;
	case 6:
		if(CQiwz4pHkv.isMyControlObject())
		{
			CQiwz4pHkv.sq_StartWrite();
			CQiwz4pHkv.sq_WriteDword(SKILL_GIGABLADE);
			CQiwz4pHkv.sq_WriteDword(1);
			CQiwz4pHkv.sq_WriteDword(CQiwz4pHkv.sq_GetBonusRateWithPassive(SKILL_GIGABLADE, STATE_GIGABLADE, 3, CQUdQWNg89rHD2 > 2 ? 1.1:1.0));	
			CQiwz4pHkv.sq_WriteDword(CQUdQWNg89rHD2 > 8 ? 200:CQiwz4pHkv.sq_GetIntData(SKILL_GIGABLADE, 8));							
			CQiwz4pHkv.sq_SendCreatePassiveObjectPacket(24381, 0, 180, 0, 0);
		}
		break;
	}
	return true;
}


function ChangQingATSwordmanFun1GigaBlade(CQjHQ1wiGOpWF, CQEJ4kjvc6)
{
	local CQLsEeMNswSk = CQEJ4kjvc6.readDword();
	if(CQLsEeMNswSk == 0)
	{
		local CQlWhPyS2sx = sq_GetCustomAttackInfo(CQjHQ1wiGOpWF, 141);
		sq_SetCurrentAttackBonusRate(CQlWhPyS2sx, CQEJ4kjvc6.readDword());
		sq_SetCurrentAttackInfo(CQjHQ1wiGOpWF, CQlWhPyS2sx);
		
		if(CQjHQ1wiGOpWF.isMyControlObject())
			CQjHQ1wiGOpWF.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQLsEeMNswSk == 1)
	{
		local CQlWhPyS2sx = sq_GetCustomAttackInfo(CQjHQ1wiGOpWF, 140);
		sq_SetCurrentAttackBonusRate(CQlWhPyS2sx, CQEJ4kjvc6.readDword());
		sq_SetCurrentAttackInfo(CQjHQ1wiGOpWF, CQlWhPyS2sx);
		
		setCurrentAnimationFromCutomIndex(CQjHQ1wiGOpWF, 274);
		changQingATSwordmanMyAnimationS(CQjHQ1wiGOpWF, CQEJ4kjvc6.readDword()*0.01);
		
		if(!CQjHQ1wiGOpWF.isMyControlObject()) return;
		sq_SetMyShake(CQjHQ1wiGOpWF, 8, 400);
		sq_flashScreen(CQjHQ1wiGOpWF,0, 10, 400, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
	}
	
}


function ChangQingATSwordmanFun2GigaBlade(CQGPrqgr7vvI, CQveJ1xX7cP, CQCLuIuIA2yPuT)
{
	switch(CQveJ1xX7cP)
	{
	case 20:
		CQGPrqgr7vvI.setCurrentAnimation(null);
		break;
	}
}


function ChangQingATSwordmanFun3GigaBlade(CQcONVYz6n8)
{
	if(CQcONVYz6n8.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQcONVYz6n8);
}


function ChangQingATSwordmanFun7GigaBlade(CQAtyfC6oFImi)
{
	local CQdbdUsLBM = CQAtyfC6oFImi.getState();
	switch(CQdbdUsLBM)
	{
	case 20:
		if(!CQAtyfC6oFImi.isMyControlObject()) break;
		local CQyhAEmQzvGd = CQAtyfC6oFImi.getParent();
		if(!CQyhAEmQzvGd || CQyhAEmQzvGd.getState() != STATE_GIGABLADE)
			sq_SendDestroyPacketPassiveObject(CQAtyfC6oFImi);
		break;
	}
}
