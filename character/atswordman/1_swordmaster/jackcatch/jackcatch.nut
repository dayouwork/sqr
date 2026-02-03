
function checkExecutableSkill_JackCatch(CQx5pjGnN4u)
{
	if (!CQx5pjGnN4u) return false;
	local CQLaVFSFN2 = CQx5pjGnN4u.sq_IsUseSkill(SKILL_JACKCATCH);
	if (CQLaVFSFN2)
	{
		CQx5pjGnN4u.sq_IntVectClear();
		CQx5pjGnN4u.sq_IntVectPush(CQx5pjGnN4u.sq_GetIntData(SKILL_JACKCATCH, 8) != 0 ?10:0);
		CQx5pjGnN4u.sq_AddSetStatePacket(STATE_JACKCATCH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_JackCatch(CQm3ew2upZSSS)
{
	if (!CQm3ew2upZSSS) return false;
	return true;
}

function onSetState_JackCatch(CQJL6PDvB6, CQkPaBWdwQZQ, CQaykgzAHKqcIP, CQ5nJq4Wfj1)
{
	if(!CQJL6PDvB6) return;
	local CQwjmspxImy3O = CQJL6PDvB6.sq_GetVectorData(CQaykgzAHKqcIP, 0);
	CQJL6PDvB6.setSkillSubState(CQwjmspxImy3O);
	local CQZk2CbX3G = sq_GetSkillLevel(CQJL6PDvB6, SKILL_JACKCATCH);
	local CQz6Ud9IbgIV = CQJL6PDvB6.sq_GetIntData(SKILL_JACKCATCH, 3);		

	CQJL6PDvB6.sq_StopMove();
	CQJL6PDvB6.sq_ZStop();
	switch(CQwjmspxImy3O)
	{
	case 0:
		CQJL6PDvB6.getVar("JackCatchSpeed").setFloat(0, 0.0);
		CQJL6PDvB6.sq_SetCurrentAnimation(ATSWORDMAN_ANI_JACKCATCH);
		ChangQingMagicSword(CQJL6PDvB6, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_JACKCATCH]);
		changQingSetAnimationATSwordman(CQJL6PDvB6, "JackCatchSpeed");
		CQJL6PDvB6.getVar("JackCatchDamager").clear_obj_vector();
		
		if(CQJL6PDvB6.isMyControlObject())
		{
			CQJL6PDvB6.sq_StartWrite();
			CQJL6PDvB6.sq_WriteDword(SKILL_JACKCATCH);
			CQJL6PDvB6.sq_WriteDword(0);
			CQJL6PDvB6.sq_WriteDword(CQJL6PDvB6.sq_GetBonusRateWithPassive(SKILL_JACKCATCH, STATE_JACKCATCH, 1,1.0));	
			CQJL6PDvB6.sq_WriteDword(CQz6Ud9IbgIV);			
			CQJL6PDvB6.sq_WriteDword(CQJL6PDvB6.getCurrentAnimation().getDelaySum(0, 10));
			CQJL6PDvB6.sq_WriteDword(CQJL6PDvB6.sq_GetIntData(SKILL_JACKCATCH, 2));									
			CQJL6PDvB6.sq_WriteFloat(CQJL6PDvB6.getVar("aniSpeedRate").getFloat(0));
			CQJL6PDvB6.sq_SendCreatePassiveObjectPacket(24381, 0, (300*CQz6Ud9IbgIV*0.01).tointeger(), 0, 0);
		}
		break;
	case 1:
		CQJL6PDvB6.sq_SetCurrentAnimation(ATSWORDMAN_ANI_JACKCATCH_LIGHT);
		ChangQingMagicSword(CQJL6PDvB6, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_JACKCATCH_LIGHT]);
		changQingSetAnimationATSwordman(CQJL6PDvB6, "JackCatchSpeed");
		
		local CQOC1nZwXukFEW = sq_GetDistancePos(CQJL6PDvB6.getXPos(), CQJL6PDvB6.getDirection(), (600*CQz6Ud9IbgIV*0.01).tointeger());
		CQJL6PDvB6.getVar("pos").clear_vector();
		CQJL6PDvB6.getVar("pos").push_vector(CQOC1nZwXukFEW);
		CQJL6PDvB6.getVar("pos").push_vector(CQJL6PDvB6.getYPos());
		CQJL6PDvB6.getVar("pos").push_vector(150);
		
		destroyObjectByVar(CQJL6PDvB6, "JackCatchPool");
		local CQ8SiEE6kDG = sq_AddDrawOnlyAniFromParent(CQJL6PDvB6, "character/swordman/effect/animation/atjackcatch/moveattack_light_move_light1.ani", (600*CQz6Ud9IbgIV*0.01).tointeger(),0 ,100);
		changQingSetFloatSizeATSwordman(CQ8SiEE6kDG, CQJL6PDvB6.getVar("aniSpeedRate").getFloat(0));
		CQJL6PDvB6.getVar("JackCatchPool").push_obj_vector(CQ8SiEE6kDG);
		break;
	case 2:
		CQJL6PDvB6.sq_SetCurrentAnimation(ATSWORDMAN_ANI_JACKCATCH_FIRE);
		ChangQingMagicSword(CQJL6PDvB6, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_JACKCATCH_FIRE]);
		changQingSetAnimationATSwordman(CQJL6PDvB6, "JackCatchSpeed");
		CQJL6PDvB6.setDirection(sq_GetOppositeDirection(CQJL6PDvB6.getDirection()));
		
		local CQOC1nZwXukFEW = sq_GetDistancePos(CQJL6PDvB6.getXPos(), CQJL6PDvB6.getDirection(), (600*CQz6Ud9IbgIV*0.01).tointeger());
		CQJL6PDvB6.getVar("pos").clear_vector();
		CQJL6PDvB6.getVar("pos").push_vector(CQOC1nZwXukFEW);
		CQJL6PDvB6.getVar("pos").push_vector(CQJL6PDvB6.getYPos());
		CQJL6PDvB6.getVar("pos").push_vector(150);
		
		destroyObjectByVar(CQJL6PDvB6, "JackCatchPool");
		local CQ8SiEE6kDG = sq_AddDrawOnlyAniFromParent(CQJL6PDvB6, "character/swordman/effect/animation/atjackcatch/moveattack_fire_move_fire1.ani", (600*CQz6Ud9IbgIV*0.01).tointeger(),0 , 0);
		CQ8SiEE6kDG.setCurrentDirection(sq_GetOppositeDirection(CQJL6PDvB6.getDirection()));
		changQingSetFloatSizeATSwordman(CQ8SiEE6kDG, CQJL6PDvB6.getVar("aniSpeedRate").getFloat(0));
		CQJL6PDvB6.getVar("JackCatchPool").push_obj_vector(CQ8SiEE6kDG);
		break;
	case 3:
		CQJL6PDvB6.sq_SetCurrentAnimation(ATSWORDMAN_ANI_JACKCATCH_ICE);
		ChangQingMagicSword(CQJL6PDvB6, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_JACKCATCH_ICE]);
		changQingSetAnimationATSwordman(CQJL6PDvB6, "JackCatchSpeed");
		CQJL6PDvB6.setDirection(sq_GetOppositeDirection(CQJL6PDvB6.getDirection()));
		
		local CQOC1nZwXukFEW = sq_GetDistancePos(CQJL6PDvB6.getXPos(), CQJL6PDvB6.getDirection(), (350*CQz6Ud9IbgIV*0.01).tointeger());
		CQJL6PDvB6.getVar("pos").clear_vector();
		CQJL6PDvB6.getVar("pos").push_vector(CQOC1nZwXukFEW);
		CQJL6PDvB6.getVar("pos").push_vector(CQJL6PDvB6.getYPos() + (75*CQz6Ud9IbgIV*0.01).tointeger());
		CQJL6PDvB6.getVar("pos").push_vector(150);
		
		destroyObjectByVar(CQJL6PDvB6, "JackCatchPool");
		local CQ8SiEE6kDG = sq_AddDrawOnlyAniFromParent(CQJL6PDvB6, "character/swordman/effect/animation/atjackcatch/moveattack_ice_move_ice1.ani", (350*CQz6Ud9IbgIV*0.01).tointeger(),0 , -50);
		changQingSetFloatSizeATSwordman(CQ8SiEE6kDG, CQJL6PDvB6.getVar("aniSpeedRate").getFloat(0));
		CQJL6PDvB6.getVar("JackCatchPool").push_obj_vector(CQ8SiEE6kDG);
		break;
	case 4:
		CQJL6PDvB6.sq_SetCurrentAnimation(ATSWORDMAN_ANI_JACKCATCH_DARK);
		ChangQingMagicSword(CQJL6PDvB6, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_JACKCATCH_DARK]);
		changQingSetAnimationATSwordman(CQJL6PDvB6, "JackCatchSpeed");
		CQJL6PDvB6.setDirection(sq_GetOppositeDirection(CQJL6PDvB6.getDirection()));

		local CQOC1nZwXukFEW = sq_GetDistancePos(CQJL6PDvB6.getXPos(), CQJL6PDvB6.getDirection(), (100*CQz6Ud9IbgIV*0.01).tointeger());
		CQJL6PDvB6.getVar("pos").clear_vector();
		CQJL6PDvB6.getVar("pos").push_vector(CQOC1nZwXukFEW);
		CQJL6PDvB6.getVar("pos").push_vector(CQJL6PDvB6.getYPos() - (150*CQz6Ud9IbgIV*0.01).tointeger());
		CQJL6PDvB6.getVar("pos").push_vector(150);
		
		destroyObjectByVar(CQJL6PDvB6, "JackCatchPool");
		local CQ8SiEE6kDG = sq_AddDrawOnlyAniFromParent(CQJL6PDvB6, "character/swordman/effect/animation/atjackcatch/moveattack_dark_move_dark1.ani", (100*CQz6Ud9IbgIV*0.01).tointeger(),0 , 70);
		CQ8SiEE6kDG.setCurrentDirection(sq_GetOppositeDirection(CQJL6PDvB6.getDirection()));
		changQingSetFloatSizeATSwordman(CQ8SiEE6kDG, CQJL6PDvB6.getVar("aniSpeedRate").getFloat(0));
		CQJL6PDvB6.getVar("JackCatchPool").push_obj_vector(CQ8SiEE6kDG);
		break;
	case 5:
		CQJL6PDvB6.getVar("JackCatchSpeed").setFloat(0, 0.0);
		CQJL6PDvB6.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BOOM_JACKCATCH_FINISH);
		ChangQingMagicSword(CQJL6PDvB6, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_BOOM_JACKCATCH_FINISH]);
		changQingSetAnimationATSwordman(CQJL6PDvB6, "JackCatchSpeed");
		CQJL6PDvB6.setDirection(sq_GetOppositeDirection(CQJL6PDvB6.getDirection()));
		
		local CQOC1nZwXukFEW = sq_GetDistancePos(CQJL6PDvB6.getXPos(), CQJL6PDvB6.getDirection(), (10*CQz6Ud9IbgIV*0.01).tointeger());
		CQJL6PDvB6.getVar("pos").clear_vector();
		CQJL6PDvB6.getVar("pos").push_vector(CQOC1nZwXukFEW);
		CQJL6PDvB6.getVar("pos").push_vector(CQJL6PDvB6.getYPos() + (75*CQz6Ud9IbgIV*0.01).tointeger());
		CQJL6PDvB6.getVar("pos").push_vector(0);
		destroyObjectByVar(CQJL6PDvB6, "JackCatchPool");
		
		if(CQJL6PDvB6.isMyControlObject())
		{
			CQJL6PDvB6.sq_StartWrite();
			CQJL6PDvB6.sq_WriteDword(SKILL_JACKCATCH);
			CQJL6PDvB6.sq_WriteDword(1);
			CQJL6PDvB6.sq_WriteDword(CQJL6PDvB6.sq_GetBonusRateWithPassive(SKILL_JACKCATCH, STATE_JACKCATCH, 1,1.0));	
			CQJL6PDvB6.sq_WriteDword(CQz6Ud9IbgIV);			
			CQJL6PDvB6.sq_SendCreatePassiveObjectPacket(24381, 0, (100*CQz6Ud9IbgIV*0.01).tointeger(), (75*CQz6Ud9IbgIV*0.01).tointeger(), -CQJL6PDvB6.getZPos());
		}
		break;
	case 10:
		CQJL6PDvB6.getVar("JackCatchSpeed").setFloat(0, CQJL6PDvB6.sq_GetIntData(SKILL_JACKCATCH, 11)*0.01);
		CQJL6PDvB6.sq_SetCurrentAnimation(ATSWORDMAN_ANI_JACKCATCHCAST);
		ChangQingMagicSword(CQJL6PDvB6, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_JACKCATCHCAST]);
		changQingSetAnimationATSwordman(CQJL6PDvB6, "JackCatchSpeed");
		
		if(CQJL6PDvB6.isMyControlObject())
		{
			CQJL6PDvB6.sq_StartWrite();
			CQJL6PDvB6.sq_WriteDword(SKILL_JACKCATCH);
			CQJL6PDvB6.sq_WriteDword(2);
			CQJL6PDvB6.sq_WriteDword(CQJL6PDvB6.sq_GetBonusRateWithPassive(SKILL_JACKCATCH, STATE_JACKCATCH, 1,1.0));	
			CQJL6PDvB6.sq_WriteDword(CQz6Ud9IbgIV);			
			CQJL6PDvB6.sq_WriteDword(CQJL6PDvB6.getCurrentAnimation().getDelaySum(0, 10));			
			CQJL6PDvB6.sq_WriteFloat(CQJL6PDvB6.getVar("aniSpeedRate").getFloat(0));
			CQJL6PDvB6.sq_SendCreatePassiveObjectPacket(24381, 0, (300*CQz6Ud9IbgIV*0.01).tointeger(), 0, 0);
		}
		break;
	case 11:
		CQJL6PDvB6.sq_SetCurrentAnimation(ATSWORDMAN_ANI_JACKCATCHSLASH);
		ChangQingMagicSword(CQJL6PDvB6, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_JACKCATCHSLASH]);
		changQingSetAnimationATSwordman(CQJL6PDvB6, "JackCatchSpeed");
		
		break;
	}
	
	if(CQwjmspxImy3O > 0 && CQwjmspxImy3O < 5)
	{
		CQJL6PDvB6.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_JACKCATCH_MOVEATTACK);
		CQJL6PDvB6.sq_SetCurrentAttackBonusRate(CQJL6PDvB6.sq_GetBonusRateWithPassive(SKILL_JACKCATCH, STATE_JACKCATCH, 0,1.0));
		for(local CQhQ7ycFWQzrTD = 0; CQhQ7ycFWQzrTD < CQJL6PDvB6.getVar("JackCatchDamager").get_obj_vector_size(); CQhQ7ycFWQzrTD++)
		{
			local CQozIF6u4K = CQJL6PDvB6.getVar("JackCatchDamager").get_obj_vector(CQhQ7ycFWQzrTD);
			CQozIF6u4K = sq_GetCNRDObjectToCollisionObject(CQozIF6u4K);
			if(!CQozIF6u4K) continue;
			if(CQozIF6u4K.isInDamagableState(CQJL6PDvB6))
				sq_SendHitObjectPacket(CQJL6PDvB6, CQozIF6u4K, 0, 0, CQozIF6u4K.getCurrentAnimation() ? sq_GetObjectHeight(CQozIF6u4K)/2:20);
		}
	}
}

function getScrollBasisPos_JackCatch(CQ29l3Jvnjmj)
{
	if (!CQ29l3Jvnjmj) return;
	local CQmNLliBAmM6hr = CQ29l3Jvnjmj.getSkillSubState();
	local CQJGqrYATGt = CQ29l3Jvnjmj.sq_GetIntData(SKILL_JACKCATCH, 3);		

	if (CQ29l3Jvnjmj.isMyControlObject())
	{
		local CQkEKS7Wog7Mj = (300*CQJGqrYATGt*0.01).tointeger();
		local CQawq1I8Bu = sq_GetDistancePos(CQ29l3Jvnjmj.getXPos(), CQ29l3Jvnjmj.getDirection(), CQkEKS7Wog7Mj);
		local CQ5e3jqXwDjI = CQ29l3Jvnjmj.getXPos();

		if(CQmNLliBAmM6hr == 0 || CQmNLliBAmM6hr == 10)
		{
			local CQwcpagIGdFyfe = CQ29l3Jvnjmj.sq_GetStateTimer();
			CQ5e3jqXwDjI = sq_GetUniformVelocity(CQ5e3jqXwDjI, CQawq1I8Bu, CQwcpagIGdFyfe, CQ29l3Jvnjmj.getCurrentAnimation().getDelaySum(0, 3));
			CQ29l3Jvnjmj.sq_SetCameraScrollPosition(CQ5e3jqXwDjI, CQ29l3Jvnjmj.getYPos(), 0); 
			return true;
		}
		else if(CQmNLliBAmM6hr == 11)
		{
			CQ29l3Jvnjmj.sq_SetCameraScrollPosition(CQawq1I8Bu, CQ29l3Jvnjmj.getYPos(), 0); 
			return true;
		}
	}

	return false;
}

function onEndCurrentAni_JackCatch(CQZfgZBldtY)
{
	if(!CQZfgZBldtY) return;
	if(!CQZfgZBldtY.isMyControlObject()) return;
	local CQz1F9O5sCXT1 = CQZfgZBldtY.getSkillSubState();
	switch(CQz1F9O5sCXT1)
	{
	case 5:
	case 11:
		CQZfgZBldtY.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQZfgZBldtY.sq_IntVectClear();
		CQZfgZBldtY.sq_IntVectPush(CQz1F9O5sCXT1 + 1);
		CQZfgZBldtY.sq_AddSetStatePacket(STATE_JACKCATCH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onEndState_JackCatch(CQOJbbQs28, CQ8sNo3qtehM)
{
	if(!CQOJbbQs28) return;
	if(CQ8sNo3qtehM != STATE_JACKCATCH)
	{
		destroyObjectByVar(CQOJbbQs28, "JackCatchPool");
		sq_MoveToNearMovablePos(CQOJbbQs28, CQOJbbQs28.getXPos(), CQOJbbQs28.getYPos(), 0, CQOJbbQs28.getXPos(), CQOJbbQs28.getYPos(), CQOJbbQs28.getZPos(), 800, -1, 3);
	}
}

function onProc_JackCatch(CQYrvKFjZZD)
{
	if(!CQYrvKFjZZD) return;
	local CQSvB7tJjTcO3 = CQYrvKFjZZD.getSkillSubState();
	switch(CQSvB7tJjTcO3)
	{
	case 1:
	case 2:
	case 3:
	case 4:
	case 5:
		local CQfgtczpSQ = CQYrvKFjZZD.getVar("pos").get_vector(0);
		local CQu39u5n7JQU = CQYrvKFjZZD.getVar("pos").get_vector(1);
		local CQMLPGH1qj2lNy = CQYrvKFjZZD.getVar("pos").get_vector(2);
		local CQnOz4nFNou = sq_GetCurrentAnimation(CQYrvKFjZZD);
		local CQGtZzdyzG9MG = CQnOz4nFNou.getDelaySum(0, 0);
		local CQhbwWXfHR = CQYrvKFjZZD.sq_GetStateTimer();
		local CQphZDaBfuTZ = sq_GetAccel(CQYrvKFjZZD.getXPos(), CQfgtczpSQ, CQhbwWXfHR, CQGtZzdyzG9MG, false);
		local CQ34w2UPrBHAAW = sq_GetAccel(CQYrvKFjZZD.getYPos(), CQu39u5n7JQU, CQhbwWXfHR, CQGtZzdyzG9MG, false);
		local CQqZ4kfc3db = sq_GetAccel(CQYrvKFjZZD.getZPos(), CQMLPGH1qj2lNy, CQhbwWXfHR, CQGtZzdyzG9MG, false);
		sq_setCurrentAxisPos(CQYrvKFjZZD, 0, CQphZDaBfuTZ);
		sq_setCurrentAxisPos(CQYrvKFjZZD, 1, CQ34w2UPrBHAAW);
		sq_setCurrentAxisPos(CQYrvKFjZZD, 2, CQqZ4kfc3db);
		break;
	}
}

function onChangeSkillEffect_JackCatch(CQKPEeA8btBQS, CQTAjAeXPC, CQsuHNTek85R)
{
	if(!CQKPEeA8btBQS) return;
	if(CQTAjAeXPC != CQKPEeA8btBQS.getCurrentSkillIndex()) return;
	CQKPEeA8btBQS.getVar("JackCatchSpeed").setFloat(0, CQKPEeA8btBQS.getVar("JackCatchSpeed").getFloat(0) + 0.2);
}

function onKeyFrameFlag_JackCatch(CQIP1a9ASngwB, CQCqPkZ5Gz1w)
{
	if (!CQIP1a9ASngwB) return false;
	local CQRnlQnQjYH = sq_GetSkillLevel(CQIP1a9ASngwB, SKILL_JACKCATCH);
	local CQQw9bFQCBu = CQIP1a9ASngwB.getSkillSubState();
	switch(CQCqPkZ5Gz1w)
	{
	case 403:
		local CQ2KL45kyai = CQIP1a9ASngwB.sq_GetIntData(SKILL_JACKCATCH, 3);		
		sq_AddDrawOnlyAniFromParent(CQIP1a9ASngwB, "character/swordman/effect/animation/atjackcatch/autoslash/moveattack_light_move_light1.ani", (500*CQ2KL45kyai*0.01).tointeger(),0 ,100);
		break;
	}
	return true;
}

function onProcCon_JackCatch(CQmIQzH3X3dn2)
{
	if(!CQmIQzH3X3dn2) return;
	useDrawSwordSkillCount(CQmIQzH3X3dn2, CQmIQzH3X3dn2.getCurrentSkillIndex());	
	local CQaWKWupmUPk = CQmIQzH3X3dn2.getSkillSubState();
	
	if(CQaWKWupmUPk < 5 && IsIntervalATSwordman(CQmIQzH3X3dn2, 10, "JackCatchKey"))
	{
		sq_SetKeyxEnable(CQmIQzH3X3dn2, E_ATTACK_COMMAND, true);
		if(sq_IsEnterCommand(CQmIQzH3X3dn2, E_ATTACK_COMMAND))
		{
			sq_BinaryStartWrite();
			sq_SendChangeSkillEffectPacket(CQmIQzH3X3dn2, SKILL_JACKCATCH);
		}
	}
}



function ChangQingATSwordmanFun2JackCatch(CQ5vqDdUDFl73s, CQwg32Xg81J, CQZ3pksFEbnHL)
{
	if (!CQ5vqDdUDFl73s) return;
	switch(CQwg32Xg81J)
	{
	case 10:
	case 11:
	case 12:
		local CQzLhemuNS = CQ5vqDdUDFl73s.getVar().getFloat(0);
		local CQOOFPRvxNWP = CQ5vqDdUDFl73s.getCustomAnimation([95,97,96][CQwg32Xg81J - 10]);
		local CQ8tbNVBJY6uGE = CQ5vqDdUDFl73s.getVar().get_vector(1) / 100.0;
		CQOOFPRvxNWP.setImageRateFromOriginal(CQ8tbNVBJY6uGE, CQ8tbNVBJY6uGE);
		CQOOFPRvxNWP.setAutoLayerWorkAnimationAddSizeRate(CQ8tbNVBJY6uGE);
		sq_SetAttackBoundingBoxSizeRate(CQOOFPRvxNWP, CQ8tbNVBJY6uGE, CQ8tbNVBJY6uGE, CQ8tbNVBJY6uGE);
		CQ5vqDdUDFl73s.setCurrentAnimation(CQOOFPRvxNWP);
		
		if(CQwg32Xg81J == 11)
			CQ5vqDdUDFl73s.getCurrentAnimation().setLoop(true);
		else if(CQwg32Xg81J == 10)
		{
			sq_ChangeDrawLayer(CQ5vqDdUDFl73s, 2);
			destroyObjectByVar(CQ5vqDdUDFl73s, "SwordPool");
			local CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/lightsword_start_light_appear_8.ani", 0,0 , 0);
			CQWbNhrARPE.getCurrentAnimation().setSpeedRate(CQzLhemuNS);
			CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/firesword_start_fire_appear_8.ani", 0,0 , 0);
			CQWbNhrARPE.getCurrentAnimation().setSpeedRate(CQzLhemuNS);
			CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/icesword_start_ice_appear_8.ani", (50*CQ8tbNVBJY6uGE).tointeger(), (75*CQ8tbNVBJY6uGE).tointeger(), 0);
			CQWbNhrARPE.getCurrentAnimation().setSpeedRate(CQzLhemuNS);
			CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/darksword_start_dark_appear_8.ani", (-50*CQ8tbNVBJY6uGE).tointeger(), (-75*CQ8tbNVBJY6uGE).tointeger(), 0);
			CQWbNhrARPE.getCurrentAnimation().setSpeedRate(CQzLhemuNS);
			
			CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/lightsword_light_sword3.ani", 0,0 , 0);
			CQWbNhrARPE.getCurrentAnimation().setFrameDelay(1, 9999,true);
			CQ5vqDdUDFl73s.getVar("SwordPool").push_obj_vector(CQWbNhrARPE);
			CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/firesword_fire_sword_3.ani", 0,0 , 0);
			CQWbNhrARPE.getCurrentAnimation().setFrameDelay(1, 9999,true);
			CQ5vqDdUDFl73s.getVar("SwordPool").push_obj_vector(CQWbNhrARPE);
			CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/icesword_ice_sword3.ani", (50*CQ8tbNVBJY6uGE).tointeger(), (75*CQ8tbNVBJY6uGE).tointeger(), 0);
			CQWbNhrARPE.getCurrentAnimation().setFrameDelay(1, 9999,true);
			CQ5vqDdUDFl73s.getVar("SwordPool").push_obj_vector(CQWbNhrARPE);
			CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/darksword_dark_sword3.ani", (-50*CQ8tbNVBJY6uGE).tointeger(), (-75*CQ8tbNVBJY6uGE).tointeger(), 0);
			CQWbNhrARPE.getCurrentAnimation().setFrameDelay(1, 9999,true);
			CQ5vqDdUDFl73s.getVar("SwordPool").push_obj_vector(CQWbNhrARPE);
			
			local CQVhbqTWO7gzH = CQ5vqDdUDFl73s.getTopCharacter();
			local CQY4BI284x = (CQ8tbNVBJY6uGE*300).tointeger();
			local CQS6tVDXnIc1 = CQ5vqDdUDFl73s.getObjectManager();
			if(!CQS6tVDXnIc1) break;
			for(local CQdC9fWrC5ZLS = 0; CQdC9fWrC5ZLS < CQS6tVDXnIc1.getCollisionObjectNumber(); CQdC9fWrC5ZLS++)
			{
				local CQySPUlzTq = CQS6tVDXnIc1.getCollisionObject(CQdC9fWrC5ZLS);
				if(CQySPUlzTq && CQySPUlzTq.isObjectType(17))
				{
					local CQySPUlzTq = sq_GetCNRDObjectToActiveObject(CQySPUlzTq);
					if(!CQySPUlzTq) continue;
					if(CQVhbqTWO7gzH.getTeam() == CQySPUlzTq.getTeam()) continue;
					if(!sq_IsHoldable(CQ5vqDdUDFl73s,CQySPUlzTq) || sq_GetDistanceObject(CQ5vqDdUDFl73s, CQySPUlzTq, true) > CQY4BI284x) continue;
					if(CNSquirrelAppendage.sq_IsAppendAppendage(CQySPUlzTq, "character/atswordman/1_swordmaster/jackcatch/ap_jackcatch.nut")) continue;
					local CQbmZZps93uqIR = CNSquirrelAppendage.sq_AppendAppendage(CQySPUlzTq, CQ5vqDdUDFl73s, SKILL_JACKCATCH, false, "character/atswordman/1_swordmaster/jackcatch/ap_jackcatch.nut", true);
					if(CQbmZZps93uqIR)
					{
						sq_HoldAndDelayDie(CQySPUlzTq, CQ5vqDdUDFl73s, true, true, true, 0, 0, ENUM_DIRECTION_NEUTRAL, CQbmZZps93uqIR);
						sq_MoveToAppendageForce(CQySPUlzTq, CQ5vqDdUDFl73s, CQySPUlzTq, 0, 0, -CQySPUlzTq.getZPos() + CQ5vqDdUDFl73s.getVar().get_vector(3), CQ5vqDdUDFl73s.getVar().get_vector(2), true, CQbmZZps93uqIR);
					}
					CQVhbqTWO7gzH.getVar("JackCatchDamager").push_obj_vector(CQySPUlzTq);
				}
			}
		}
		else if(CQwg32Xg81J == 12)
			destroyObjectByVar(CQ5vqDdUDFl73s, "SwordPool");
		break;
	case 20:
	case 21:
	case 22:
		local CQzLhemuNS = CQ5vqDdUDFl73s.getVar().getFloat(0);
		local CQOOFPRvxNWP = CQ5vqDdUDFl73s.getCustomAnimation([95,97,96][CQwg32Xg81J - 20]);
		local CQ8tbNVBJY6uGE = CQ5vqDdUDFl73s.getVar().get_vector(1) / 100.0;
		CQOOFPRvxNWP.setImageRateFromOriginal(CQ8tbNVBJY6uGE, CQ8tbNVBJY6uGE);
		CQOOFPRvxNWP.setAutoLayerWorkAnimationAddSizeRate(CQ8tbNVBJY6uGE);
		sq_SetAttackBoundingBoxSizeRate(CQOOFPRvxNWP, CQ8tbNVBJY6uGE, CQ8tbNVBJY6uGE, CQ8tbNVBJY6uGE);
		CQ5vqDdUDFl73s.setCurrentAnimation(CQOOFPRvxNWP);
		
		if(CQwg32Xg81J == 21)
			CQ5vqDdUDFl73s.getCurrentAnimation().setLoop(true);
		else if(CQwg32Xg81J == 20)
		{
			sq_ChangeDrawLayer(CQ5vqDdUDFl73s, 2);
			destroyObjectByVar(CQ5vqDdUDFl73s, "SwordPool");
			local CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/lightsword_start_light_appear_8.ani", 0,0 , 0);
			CQWbNhrARPE.getCurrentAnimation().setSpeedRate(CQzLhemuNS);
			CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/firesword_start_fire_appear_8.ani", 0,0 , 0);
			CQWbNhrARPE.getCurrentAnimation().setSpeedRate(CQzLhemuNS);
			CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/icesword_start_ice_appear_8.ani", (50*CQ8tbNVBJY6uGE).tointeger(), (75*CQ8tbNVBJY6uGE).tointeger(), 0);
			CQWbNhrARPE.getCurrentAnimation().setSpeedRate(CQzLhemuNS);
			CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/darksword_start_dark_appear_8.ani", (-50*CQ8tbNVBJY6uGE).tointeger(), (-75*CQ8tbNVBJY6uGE).tointeger(), 0);
			CQWbNhrARPE.getCurrentAnimation().setSpeedRate(CQzLhemuNS);
			
			CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/lightsword_light_sword3.ani", 0,0 , 0);
			CQWbNhrARPE.getCurrentAnimation().setFrameDelay(1, 9999,true);
			CQ5vqDdUDFl73s.getVar("SwordPool").push_obj_vector(CQWbNhrARPE);
			CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/firesword_fire_sword_3.ani", 0,0 , 0);
			CQWbNhrARPE.getCurrentAnimation().setFrameDelay(1, 9999,true);
			CQ5vqDdUDFl73s.getVar("SwordPool").push_obj_vector(CQWbNhrARPE);
			CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/icesword_ice_sword3.ani", (50*CQ8tbNVBJY6uGE).tointeger(), (75*CQ8tbNVBJY6uGE).tointeger(), 0);
			CQWbNhrARPE.getCurrentAnimation().setFrameDelay(1, 9999,true);
			CQ5vqDdUDFl73s.getVar("SwordPool").push_obj_vector(CQWbNhrARPE);
			CQWbNhrARPE = sq_AddDrawOnlyAniFromParent(CQ5vqDdUDFl73s, "passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/darksword_dark_sword3.ani", (-50*CQ8tbNVBJY6uGE).tointeger(), (-75*CQ8tbNVBJY6uGE).tointeger(), 0);
			CQWbNhrARPE.getCurrentAnimation().setFrameDelay(1, 9999,true);
			CQ5vqDdUDFl73s.getVar("SwordPool").push_obj_vector(CQWbNhrARPE);
		}
		else if(CQwg32Xg81J == 22)
			destroyObjectByVar(CQ5vqDdUDFl73s, "SwordPool");
		break;
	case 30:
		local CQkoE6hngSbXQf = CQ5vqDdUDFl73s.getVar().get_vector(0);
		local CQOOFPRvxNWP = CQ5vqDdUDFl73s.getCustomAnimation({ [73] = 125, [72] = 119, [75] = 126, [74] = 124 }[CQkoE6hngSbXQf]);
		local CQ8tbNVBJY6uGE = CQ5vqDdUDFl73s.getVar().get_vector(1) / 100.0;
		CQOOFPRvxNWP.setImageRateFromOriginal(CQ8tbNVBJY6uGE, CQ8tbNVBJY6uGE);
		CQOOFPRvxNWP.setAutoLayerWorkAnimationAddSizeRate(CQ8tbNVBJY6uGE);
		sq_SetAttackBoundingBoxSizeRate(CQOOFPRvxNWP, CQ8tbNVBJY6uGE, CQ8tbNVBJY6uGE, CQ8tbNVBJY6uGE);
		CQ5vqDdUDFl73s.setCurrentAnimation(CQOOFPRvxNWP);
		CQ5vqDdUDFl73s.sq_SetMoveParticle( "particle/jackcatchshoot.ptl", 0.0, 0.0);
		break;
	case 31:
		CQ5vqDdUDFl73s.sq_RemoveMoveParticle();
		local CQkoE6hngSbXQf = CQ5vqDdUDFl73s.getVar().get_vector(0);
		local CQOOFPRvxNWP = CQ5vqDdUDFl73s.getCustomAnimation({ [73] = 121, [72] = 120, [75] = 122, [74] = 123 }[CQkoE6hngSbXQf]);
		local CQ8tbNVBJY6uGE = CQ5vqDdUDFl73s.getVar().get_vector(1) / 100.0;
		CQOOFPRvxNWP.setImageRateFromOriginal(CQ8tbNVBJY6uGE, CQ8tbNVBJY6uGE);
		CQOOFPRvxNWP.setAutoLayerWorkAnimationAddSizeRate(CQ8tbNVBJY6uGE);
		sq_SetAttackBoundingBoxSizeRate(CQOOFPRvxNWP, CQ8tbNVBJY6uGE, CQ8tbNVBJY6uGE, CQ8tbNVBJY6uGE);
		CQ5vqDdUDFl73s.setCurrentAnimation(CQOOFPRvxNWP);
		sq_setCurrentAxisPos(CQ5vqDdUDFl73s, 2, 50);
		
		if(CQ5vqDdUDFl73s.isMyControlObject())
			sq_SetMyShake(CQ5vqDdUDFl73s, 5, 150);
		break;
	}
}


function ChangQingATSwordmanFun4JackCatch(CQOEMWuypIA4Y, CQ8wuDccN5, CQWxf168eqLD)
{
	if (!CQOEMWuypIA4Y) return false;
	switch(CQ8wuDccN5)
	{
	case 1:
		if(CQOEMWuypIA4Y.isMyControlObject())
			CQOEMWuypIA4Y.addSetStatePacket(22, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 0:
		if(CQOEMWuypIA4Y.isMyControlObject())
		{
			local CQVcAkJPHEmplh = CQOEMWuypIA4Y.getObjectManager();
			local CQYfceief3M = CQVcAkJPHEmplh.getFieldZPos(0, CQOEMWuypIA4Y.getYPos(), ENUM_DRAWLAYER_NORMAL);
			
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_JACKCATCH);
			sq_BinaryWriteDword(3);
			sq_BinaryWriteDword([73,72,75,74][CQWxf168eqLD - 1]);			
			sq_BinaryWriteDword(CQOEMWuypIA4Y.getVar().get_vector(0));	
			sq_BinaryWriteDword(CQOEMWuypIA4Y.getVar().get_vector(1));	
			sq_BinaryWriteDword(CQWxf168eqLD);
			sq_SendCreatePassiveObjectPacket(CQOEMWuypIA4Y, 24381, 0, 0, 0, CQYfceief3M, CQOEMWuypIA4Y.getDirection());
		}
		break;
	}
	return false;
}


function ChangQingATSwordmanFun3JackCatch(CQS1CPYlIUtYz)
{
	if (!CQS1CPYlIUtYz) return;
	local CQfJrNCZ3F = CQS1CPYlIUtYz.getState();
	switch(CQfJrNCZ3F)
	{
	case 10:
	case 20:
		if(CQS1CPYlIUtYz.isMyControlObject())
			CQS1CPYlIUtYz.addSetStatePacket(CQfJrNCZ3F + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQS1CPYlIUtYz.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQS1CPYlIUtYz);
		break;
	}
}


function ChangQingATSwordmanFun7JackCatch(CQusChsabMs4)
{
	if (!CQusChsabMs4) return;
	local CQMreqqqXbjCjg = CQusChsabMs4.getTopCharacter();
	local CQnY6Ig4kSF = CQusChsabMs4.getState();
	switch(CQnY6Ig4kSF)
	{
	case 11:
		local CQGRsCBJi9YG5 = CQusChsabMs4.sq_GetParentSkillSubState();
		if(CQGRsCBJi9YG5 > 0 && CQGRsCBJi9YG5 < 5)
		{
			local CQh2TfOo8c = CQusChsabMs4.getVar("SwordPool").get_obj_vector(CQGRsCBJi9YG5 - 1);
			if(CQh2TfOo8c)
			{
				CQusChsabMs4.getVar("SwordPool").set_obj_vector(CQGRsCBJi9YG5 - 1, null);
				CQh2TfOo8c.setValid(false);
				
				local CQpKKUlhQPwW = CQusChsabMs4.getVar().get_vector(2) / 100.0;
				local CQ3OmE31M73b1f = [
					["passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/lightsword_end_light_sword3.ani", 0, 0],
					["passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/firesword_end_fire_sword_3.ani", 0, 0],
					["passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/icesword_end_ice_sword3.ani", (50*CQpKKUlhQPwW).tointeger(), (75*CQpKKUlhQPwW).tointeger()],
					["passiveobject/changqing_751675335_new/atswordman/animation/atjackcatch/darksword_dark_sword3.ani", (-50*CQpKKUlhQPwW).tointeger(), (-75*CQpKKUlhQPwW).tointeger()]
				];
				sq_AddDrawOnlyAniFromParent(CQusChsabMs4, CQ3OmE31M73b1f[CQGRsCBJi9YG5 - 1][0], CQ3OmE31M73b1f[CQGRsCBJi9YG5 - 1][1], CQ3OmE31M73b1f[CQGRsCBJi9YG5 - 1][2], 0);
			}
		}
		
		if(!CQusChsabMs4.isMyControlObject()) break;
		if(CQusChsabMs4.sq_GetParentSkillSubState() == 5 || CQMreqqqXbjCjg.getState() != STATE_JACKCATCH)
			CQusChsabMs4.addSetStatePacket(CQnY6Ig4kSF + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 21:
		local CQGRsCBJi9YG5 = CQusChsabMs4.sq_GetParentSkillSubState();
		if(CQGRsCBJi9YG5 == 11 && !CQusChsabMs4.getVar("next").getBool(0))
		{
			CQusChsabMs4.getVar("next").setBool(0, true);
			CQusChsabMs4.setTimeEvent(0, 500, 4, false);		
			CQusChsabMs4.setTimeEvent(1, 500*4, 1, false);	
		}
		break;
	case 30:
		if(CQusChsabMs4.getZPos() == 0 && CQusChsabMs4.isMyControlObject())
			CQusChsabMs4.addSetStatePacket(CQnY6Ig4kSF + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}
