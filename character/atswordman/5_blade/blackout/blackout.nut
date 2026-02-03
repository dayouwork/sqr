
function checkExecutableSkill_BlackOut(CQq1lrrHW8HYh)
{
	if (!CQq1lrrHW8HYh) return false;
	local CQKJISTmLe = CQq1lrrHW8HYh.sq_GetIntData(SKILL_BLACKOUT, 11);
	local CQTITM2gnZV5 = CQq1lrrHW8HYh.sq_GetIntData(SKILL_BLACKOUT, 12);
	local CQaWKjDMA6eCfK = CQq1lrrHW8HYh.sq_GetIntData(SKILL_BLACKOUT, 9);
	local CQ5vqwWi5Q = sq_FindTarget(CQq1lrrHW8HYh, 0, CQKJISTmLe, CQTITM2gnZV5, CQaWKjDMA6eCfK);
	if(!CQ5vqwWi5Q)
	{
		CQq1lrrHW8HYh.startCantUseSkillWarning();
		if (CQq1lrrHW8HYh.isMessage())
			sq_AddMessage(414);
		return false;
	}
			
	local CQzg3OlviJpERX = CQq1lrrHW8HYh.sq_IsUseSkill(SKILL_BLACKOUT);
	if (CQzg3OlviJpERX)
	{
		CQq1lrrHW8HYh.getVar("deepDuskUse").setBool(0, false);
		CQq1lrrHW8HYh.sq_IntVectClear();
		CQq1lrrHW8HYh.sq_IntVectPush(CQq1lrrHW8HYh.getZPos() > 0 ? 0:1);
		CQq1lrrHW8HYh.sq_IntVectPush(sq_GetGroup(CQ5vqwWi5Q));
		CQq1lrrHW8HYh.sq_IntVectPush(sq_GetUniqueId(CQ5vqwWi5Q));
		CQq1lrrHW8HYh.sq_AddSetStatePacket(STATE_BLACKOUT, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BlackOut(CQOhoBKNV4R)
{
	if (!CQOhoBKNV4R) return false;
	return true;
}

function onSetState_BlackOut(CQ84ggoSQmAYg, CQWZFmvWGG, CQVPgs99dg45, CQYyFXZCsnoCBZ)
{
	if(!CQ84ggoSQmAYg) return;
	local CQSnvdEO2Df = CQ84ggoSQmAYg.sq_GetVectorData(CQVPgs99dg45, 0);
	CQ84ggoSQmAYg.setSkillSubState(CQSnvdEO2Df);
	local CQfjBnhzvdPEN = sq_GetSkillLevel(CQ84ggoSQmAYg, SKILL_BLACKOUT);

	CQ84ggoSQmAYg.sq_StopMove();
	CQ84ggoSQmAYg.sq_ZStop();
	switch(CQSnvdEO2Df)
	{
	case 0:	
		CQ84ggoSQmAYg.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLACKOUTJUMP_BODY);
		Body5Blade(CQ84ggoSQmAYg, "BLACKOUTJUMP_BODY");
		CQ84ggoSQmAYg.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_BLACKOUT_TRYGRAB);
		CQ84ggoSQmAYg.sq_SetCurrentAttackBonusRate(0);
		CQ84ggoSQmAYg.getVar("BlackOut").clear_vector();
		CQ84ggoSQmAYg.getVar("BlackOut").push_vector(CQ84ggoSQmAYg.sq_GetVectorData(CQVPgs99dg45, 1));
		CQ84ggoSQmAYg.getVar("BlackOut").push_vector(CQ84ggoSQmAYg.sq_GetVectorData(CQVPgs99dg45, 2));
		CQ84ggoSQmAYg.getVar("pos").clear_vector();
		CQ84ggoSQmAYg.getVar("pos").push_vector(CQ84ggoSQmAYg.getXPos());
		CQ84ggoSQmAYg.getVar("pos").push_vector(CQ84ggoSQmAYg.getYPos());
		CQ84ggoSQmAYg.getVar("pos").push_vector(CQ84ggoSQmAYg.getZPos());
		break;
	case 1:	
		CQ84ggoSQmAYg.sq_PlaySound("R_SW_BLACKOUT_01");
		CQ84ggoSQmAYg.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLACKOUTSTART_BODY);
		Body5Blade(CQ84ggoSQmAYg, "BLACKOUTSTART_BODY");
		CQ84ggoSQmAYg.getVar("BlackOut").clear_vector();
		CQ84ggoSQmAYg.getVar("BlackOut").push_vector(CQ84ggoSQmAYg.sq_GetVectorData(CQVPgs99dg45, 1));
		CQ84ggoSQmAYg.getVar("BlackOut").push_vector(CQ84ggoSQmAYg.sq_GetVectorData(CQVPgs99dg45, 2));
		CQ84ggoSQmAYg.getVar("pos").clear_vector();
		CQ84ggoSQmAYg.getVar("pos").push_vector(CQ84ggoSQmAYg.getXPos());
		CQ84ggoSQmAYg.getVar("pos").push_vector(CQ84ggoSQmAYg.getYPos());
		CQ84ggoSQmAYg.getVar("pos").push_vector(CQ84ggoSQmAYg.getZPos());
		break;
	case 2:	
		CQ84ggoSQmAYg.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLACKOUTATTACKA1_BODY);
		Body5Blade(CQ84ggoSQmAYg, "BLACKOUTATTACKA1_BODY");
		CQ84ggoSQmAYg.setShowEquipmentLayer(10, false);
		break;
	case 3:	
		CQ84ggoSQmAYg.getVar("licenseInfo").clear_vector();
		CQ84ggoSQmAYg.getVar("licenseInfo").push_vector(CQ84ggoSQmAYg.sq_GetBonusRateWithPassive(SKILL_BLACKOUT, STATE_BLACKOUT, 1,1.0));
		destroyObjectByVar(CQ84ggoSQmAYg, "Pool");
		CQ84ggoSQmAYg.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLACKOUTATTACKA2_BODY);
		Body5Blade(CQ84ggoSQmAYg, "BLACKOUTATTACKA2_BODY");
		break;
	case 10: 
		CQ84ggoSQmAYg.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLACKOUTATTACKB1_BODY);
		Body5Blade(CQ84ggoSQmAYg, "BLACKOUTATTACKB1_BODY");
		CQ84ggoSQmAYg.setShowEquipmentLayer(10, false);
		break;
	case 11: 
		CQ84ggoSQmAYg.getVar("licenseInfo").clear_vector();
		CQ84ggoSQmAYg.getVar("licenseInfo").push_vector(CQ84ggoSQmAYg.sq_GetBonusRateWithPassive(SKILL_BLACKOUT, STATE_BLACKOUT, 3,1.0));
		destroyObjectByVar(CQ84ggoSQmAYg, "Pool");
		CQ84ggoSQmAYg.sq_PlaySound("BLACKOUT_BITE_GRAB_EXP");
		CQ84ggoSQmAYg.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLACKOUTATTACKB2_BODY);
		Body5Blade(CQ84ggoSQmAYg, "BLACKOUTATTACKB2_BODY");
		CQ84ggoSQmAYg.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_BLACKOUT_NONEGRABABLEATTACK);
		CQ84ggoSQmAYg.sq_SetCurrentAttackBonusRate(CQ84ggoSQmAYg.sq_GetBonusRateWithPassive(SKILL_BLACKOUT, STATE_BLACKOUT, 3,1.0));
		CQ84ggoSQmAYg.setShowEquipmentLayer(10, true);
		CQ84ggoSQmAYg.getVar("pos").clear_vector();
		CQ84ggoSQmAYg.getVar("pos").push_vector(CQ84ggoSQmAYg.getXPos());
		CQ84ggoSQmAYg.getVar("pos").push_vector(sq_GetDistancePos(CQ84ggoSQmAYg.getXPos(), CQ84ggoSQmAYg.getDirection(), -100));
		
		if(CQ84ggoSQmAYg.isMyControlObject()) sq_SetMyShake(CQ84ggoSQmAYg, 5, 200);
		local CQu5tpN6Zt = sq_GetObject(CQ84ggoSQmAYg, CQ84ggoSQmAYg.getVar("BlackOut").get_vector(0), CQ84ggoSQmAYg.getVar("BlackOut").get_vector(1));
		CQu5tpN6Zt = sq_GetCNRDObjectToCollisionObject(CQu5tpN6Zt);
		if(CQu5tpN6Zt)
		{
			local CQMX9LPLjAKY = CQu5tpN6Zt.getCurrentAnimation() ? sq_GetObjectHeight(CQu5tpN6Zt)/2:20;
			local CQnAP8wQu8UnXs = sq_AddDrawOnlyAniFromParent(CQu5tpN6Zt, "character/swordman/effect/animation/atblackout/monsterb2front_00.ani", 0, 0, CQMX9LPLjAKY);
			if(CQu5tpN6Zt.isInDamagableState(CQ84ggoSQmAYg))
				sq_SendHitObjectPacket(CQ84ggoSQmAYg, CQu5tpN6Zt, 0, 0, CQMX9LPLjAKY);
		}
		break;
	}
	CQ84ggoSQmAYg.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndState_BlackOut(CQGizYjk6eN, CQhmOiM3mZW7C)
{
	if(!CQGizYjk6eN) return;
	local CQpTzJupB6 = CQGizYjk6eN.getSkillSubState();
	if(CQhmOiM3mZW7C != STATE_BLACKOUT)
	{
		CQGizYjk6eN.setShowEquipmentLayer(10, true);
		CQGizYjk6eN.getVar("licenseInfo").clear_vector();
	}
}

function onEndCurrentAni_BlackOut(CQ37Z5cUzQaH)
{
	if(!CQ37Z5cUzQaH) return;
	if(!CQ37Z5cUzQaH.isMyControlObject()) return;
	local CQqVwx6gEJhsKa = CQ37Z5cUzQaH.getSkillSubState();
	switch(CQqVwx6gEJhsKa)
	{
	case 0:
	case 1:
		local CQKD4tJFfjD = sq_GetObject(CQ37Z5cUzQaH, CQ37Z5cUzQaH.getVar("BlackOut").get_vector(0), CQ37Z5cUzQaH.getVar("BlackOut").get_vector(1));
		CQKD4tJFfjD = sq_GetCNRDObjectToCollisionObject(CQKD4tJFfjD);
		if(CQKD4tJFfjD)
		{
			CQ37Z5cUzQaH.sq_IntVectClear();
			CQ37Z5cUzQaH.sq_IntVectPush(sq_IsGrabable(CQ37Z5cUzQaH, CQKD4tJFfjD) ? 2:10);
			CQ37Z5cUzQaH.sq_AddSetStatePacket(STATE_BLACKOUT, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
		{
			if(CQ37Z5cUzQaH.getZPos() > 0)
			{
				CQ37Z5cUzQaH.sq_IntVectClear();
				CQ37Z5cUzQaH.sq_IntVectPush(1);
				CQ37Z5cUzQaH.sq_IntVectPush(0);
				CQ37Z5cUzQaH.sq_IntVectPush(0);
				CQ37Z5cUzQaH.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
			}
			else
				CQ37Z5cUzQaH.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		}
		break;
	case 3:
	case 11:
		if(CQ37Z5cUzQaH.getZPos() > 0)
		{
			CQ37Z5cUzQaH.sq_IntVectClear();
			CQ37Z5cUzQaH.sq_IntVectPush(1);
			CQ37Z5cUzQaH.sq_IntVectPush(0);
			CQ37Z5cUzQaH.sq_IntVectPush(0);
			CQ37Z5cUzQaH.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
			CQ37Z5cUzQaH.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ37Z5cUzQaH.sq_IntVectClear();
		CQ37Z5cUzQaH.sq_IntVectPush(CQqVwx6gEJhsKa + 1);
		CQ37Z5cUzQaH.sq_AddSetStatePacket(STATE_BLACKOUT, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_BlackOut(CQToEFiurmYnI)
{
	if(!CQToEFiurmYnI) return;
	local CQsqj3YRKG = CQToEFiurmYnI.getSkillSubState();
	switch(CQsqj3YRKG)
	{
	case 0:
	case 1:
		local CQXQHTCNbRQ8 = sq_GetObject(CQToEFiurmYnI, CQToEFiurmYnI.getVar("BlackOut").get_vector(0), CQToEFiurmYnI.getVar("BlackOut").get_vector(1));
		CQXQHTCNbRQ8 = sq_GetCNRDObjectToCollisionObject(CQXQHTCNbRQ8);
		if(!CQXQHTCNbRQ8)
		{
			if(CQToEFiurmYnI.isMyControlObject())
			{
				if(CQToEFiurmYnI.getZPos() > 0)
				{
					CQToEFiurmYnI.sq_IntVectClear();
					CQToEFiurmYnI.sq_IntVectPush(1);
					CQToEFiurmYnI.sq_IntVectPush(0);
					CQToEFiurmYnI.sq_IntVectPush(0);
					CQToEFiurmYnI.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
				}
				else
					CQToEFiurmYnI.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
			}
			break;
		}
		local CQxzhrsAPu2 = CQXQHTCNbRQ8.getZPos() + (CQXQHTCNbRQ8.getCurrentAnimation() ? sq_GetObjectHeight(CQXQHTCNbRQ8)/2:20);
		
		local CQP9GSmYkDiHt = sq_GetCurrentAnimation(CQToEFiurmYnI);
		local CQ9NnMR9id = CQP9GSmYkDiHt.getDelaySum(0, 0);
		local CQtGMjBXCWOt = CQToEFiurmYnI.sq_GetStateTimer();
		local CQBEuwOrqATneZ = sq_GetUniformVelocity(CQToEFiurmYnI.getVar("pos").get_vector(0), CQXQHTCNbRQ8.getXPos(), CQtGMjBXCWOt, CQ9NnMR9id);
		local CQvedOlzF8H = sq_GetUniformVelocity(CQToEFiurmYnI.getVar("pos").get_vector(1), CQXQHTCNbRQ8.getYPos() + 1, CQtGMjBXCWOt, CQ9NnMR9id);
		local CQDcAB359enzr = sq_GetUniformVelocity(CQToEFiurmYnI.getVar("pos").get_vector(2), CQxzhrsAPu2, CQtGMjBXCWOt, CQ9NnMR9id);
		if(CQToEFiurmYnI.isMovablePos(CQBEuwOrqATneZ, CQvedOlzF8H))
		{
			sq_setCurrentAxisPos(CQToEFiurmYnI, 0, CQBEuwOrqATneZ);
			sq_setCurrentAxisPos(CQToEFiurmYnI, 1, CQvedOlzF8H);
		}
		sq_setCurrentAxisPos(CQToEFiurmYnI, 2, CQDcAB359enzr);
		break;
	case 3:
	case 11:
		if(CQsqj3YRKG == 11)
		{
			local CQBEuwOrqATneZ = sq_GetUniformVelocity(CQToEFiurmYnI.getVar("pos").get_vector(0), CQToEFiurmYnI.getVar("pos").get_vector(1), CQToEFiurmYnI.sq_GetStateTimer(), sq_GetCurrentAnimation(CQToEFiurmYnI).getDelaySum(0, 0));
			if(CQToEFiurmYnI.isMovablePos(CQBEuwOrqATneZ, CQToEFiurmYnI.getYPos()))
				sq_setCurrentAxisPos(CQToEFiurmYnI, 0, CQBEuwOrqATneZ);
		}
		sq_setCurrentAxisPos(CQToEFiurmYnI, 2, sq_GetUniformVelocity(CQToEFiurmYnI.getZPos(), 0, CQToEFiurmYnI.sq_GetStateTimer(), sq_GetCurrentAnimation(CQToEFiurmYnI).getDelaySum(0, 0)));
		break;
	}
}

function onKeyFrameFlag_BlackOut(CQi1AmtQ16r1, CQ1JcszkYQ5LqI)
{
	if (!CQi1AmtQ16r1) return false;
	local CQUsXX4JLJE = sq_GetSkillLevel(CQi1AmtQ16r1, SKILL_BLACKOUT);
	local CQHredpphhguQ = CQi1AmtQ16r1.getSkillSubState();
	local CQjY6nbjAm = sq_GetObject(CQi1AmtQ16r1, CQi1AmtQ16r1.getVar("BlackOut").get_vector(0), CQi1AmtQ16r1.getVar("BlackOut").get_vector(1));
	CQjY6nbjAm = sq_GetCNRDObjectToCollisionObject(CQjY6nbjAm);
	switch(CQHredpphhguQ)
	{
	case 0:	
	case 1:	
		if(!CQjY6nbjAm || !sq_IsGrabable(CQi1AmtQ16r1, CQjY6nbjAm)) break;
		local CQERspd16Gxz = CNSquirrelAppendage.sq_AppendAppendage(CQjY6nbjAm, CQi1AmtQ16r1, SKILL_BLACKOUT, false, "character/atswordman/5_blade/blackout/ap_blackout.nut", true);
		if(CQERspd16Gxz)
		{
			sq_HoldAndDelayDie(CQjY6nbjAm, CQi1AmtQ16r1, true, true, true, 150, 110, ENUM_DIRECTION_NEUTRAL, CQERspd16Gxz);
			CQERspd16Gxz.getAppendageInfo().setValidTime(4500);
		}
		break;
	case 2:
		if(!CQjY6nbjAm) break;
		switch(CQ1JcszkYQ5LqI)
		{
		case 400:	
			break;
		case 401:	
			break;
		case 402:	
			break;
		}
		break;
	case 3:
		if(!CQjY6nbjAm) break;
		switch(CQ1JcszkYQ5LqI)
		{
		case 400:	
			sq_SetCurrentPos(CQjY6nbjAm, sq_GetDistancePos(CQi1AmtQ16r1.getXPos(), CQi1AmtQ16r1.getDirection(), -10), CQi1AmtQ16r1.getYPos() + 1, 112);
			break;
		case 401:	
			sq_SetCurrentPos(CQjY6nbjAm, sq_GetDistancePos(CQi1AmtQ16r1.getXPos(), CQi1AmtQ16r1.getDirection(), 2), CQi1AmtQ16r1.getYPos() + 1, 103);
			break;
		case 402:	
			sq_SetCurrentPos(CQjY6nbjAm, sq_GetDistancePos(CQi1AmtQ16r1.getXPos(), CQi1AmtQ16r1.getDirection(), 61), CQi1AmtQ16r1.getYPos() + 1, 69);
			break;
		case 403:	
			local CQERspd16Gxz = CNSquirrelAppendage.sq_AppendAppendage(CQjY6nbjAm, CQi1AmtQ16r1, SKILL_BLACKOUT, false, "character/atswordman/5_blade/blackout/ap_blackout.nut", true);
			if(CQERspd16Gxz)
			{
				sq_MoveToAppendageForce(CQjY6nbjAm, CQi1AmtQ16r1, CQi1AmtQ16r1, CQi1AmtQ16r1.sq_GetIntData(SKILL_BLACKOUT, CQi1AmtQ16r1.sq_GetInputDirection(1) == 3 ? 8:6), 0, 0, 150, true, CQERspd16Gxz);
				CQERspd16Gxz.getAppendageInfo().setValidTime(150);
			}
			if(CQi1AmtQ16r1.isMyControlObject())	
			{
				CQi1AmtQ16r1.sq_StartWrite();
				CQi1AmtQ16r1.sq_WriteDword(SKILL_BLACKOUT);
				CQi1AmtQ16r1.sq_WriteDword(CQi1AmtQ16r1.sq_GetBonusRateWithPassive(SKILL_BLACKOUT, STATE_BLACKOUT, 0,1.0));	
				CQi1AmtQ16r1.sq_WriteDword(CQi1AmtQ16r1.sq_GetBonusRateWithPassive(SKILL_BLACKOUT, STATE_BLACKOUT, 1,1.0));	
				CQi1AmtQ16r1.sq_WriteDword(CQi1AmtQ16r1.sq_GetIntData(SKILL_BLACKOUT, 13));									
				CQi1AmtQ16r1.sq_WriteDword(CQi1AmtQ16r1.getVar("BlackOut").get_vector(0));
				CQi1AmtQ16r1.sq_WriteDword(CQi1AmtQ16r1.getVar("BlackOut").get_vector(1));
				sq_SendCreatePassiveObjectPacketPos(CQi1AmtQ16r1, 24381, 0, CQjY6nbjAm.getXPos(), CQjY6nbjAm.getYPos()-1, CQjY6nbjAm.getZPos());
			}
			break;
		case 404:	
			break;
		}
		break;
	case 10:
		if(!CQjY6nbjAm) break;
		switch(CQ1JcszkYQ5LqI)
		{
		case 400:	
			break;
		case 401:	
			break;
		case 402:	
			local CQQKJ7anVuq = CQjY6nbjAm.getCurrentAnimation() ? sq_GetObjectHeight(CQjY6nbjAm)/2:20;
			local CQLIkYUflD1Lj = sq_AddDrawOnlyAniFromParent(CQjY6nbjAm, "character/swordman/effect/animation/atblackout/monstera1front_02.ani", 0, 0, 0);
			changQingATSwordmanMyAnimationS(CQLIkYUflD1Lj, 0.7);
			sq_moveWithParent(CQjY6nbjAm, CQLIkYUflD1Lj);
			destroyObjectByVar(CQi1AmtQ16r1, "Pool");
			CQi1AmtQ16r1.getVar("Pool").push_obj_vector(CQLIkYUflD1Lj);
			break;
		}
		break;
	}
	return true;
}

function onProcCon_BlackOut(CQlOJifBpd)
{
	if(!CQlOJifBpd) return;
	
}



function ChangQingATSwordmanFun1BlackOut(CQItmHAydW8i, CQCb15eceCIqfQ)
{
	sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQItmHAydW8i, 189), CQCb15eceCIqfQ.readDword());
	sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQItmHAydW8i, 191), CQCb15eceCIqfQ.readDword());
	sq_SetCurrentAttackInfoFromCustomIndex(CQItmHAydW8i, 189);

	CQItmHAydW8i.getVar().push_vector(CQCb15eceCIqfQ.readDword());	
	CQItmHAydW8i.getVar().push_vector(CQCb15eceCIqfQ.readDword());	
	CQItmHAydW8i.getVar().push_vector(CQCb15eceCIqfQ.readDword());	
	
	if(CQItmHAydW8i.isMyControlObject())
		CQItmHAydW8i.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	
}


function ChangQingATSwordmanFun2BlackOut(CQcjixk828kz6, CQP5Rt1PveGfRs, CQ9XDFSrOLv)
{
	switch(CQP5Rt1PveGfRs)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQcjixk828kz6, 364);
		createAttackBox_Inhalation(CQcjixk828kz6, [-50, -20, -20, 100, 40, 100]);
		break;
	case 11:
		sq_SetCurrentAttackInfoFromCustomIndex(CQcjixk828kz6, 191);
		sq_setCurrentAxisPos(CQcjixk828kz6, 2, 0);
		setCurrentAnimationFromCutomIndex(CQcjixk828kz6, 365);
		sq_ChangeDrawLayer(CQcjixk828kz6, 2);
		sq_AddDrawOnlyAniFromParent(CQcjixk828kz6, "passiveobject/changqing_751675335_new/atswordman/animation/atblackout/monstera2front_01.ani", 0, 0, 0);
		if(CQcjixk828kz6.isMyControlObject()) sq_SetMyShake(CQcjixk828kz6, 5, 200);
		break;
	}
	changQingATSwordmanMyAnimationS(CQcjixk828kz6, CQcjixk828kz6.getVar().get_vector(0)*0.01);
}


function ChangQingATSwordmanFun3BlackOut(CQtAR3WljTC42)
{
	local CQBuST7ZuQ = CQtAR3WljTC42.getState();
	switch(CQBuST7ZuQ)
	{
	case 11:
		if(CQtAR3WljTC42.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQtAR3WljTC42);
		break;
	default:
		break;
	}
}


function ChangQingATSwordmanFun7BlackOut(CQ6VaANL9S)
{
	if(!CQ6VaANL9S || !CQ6VaANL9S.isMyControlObject()) return;
	local CQpOFx6TxPf7D = CQ6VaANL9S.getState();
	switch(CQpOFx6TxPf7D)
	{
	case 10:
		local CQR6WMv4Dmf = sq_GetObject(CQ6VaANL9S, CQ6VaANL9S.getVar().get_vector(1), CQ6VaANL9S.getVar().get_vector(2));
		CQR6WMv4Dmf = sq_GetCNRDObjectToCollisionObject(CQR6WMv4Dmf);
		if(!CQR6WMv4Dmf)
		{
			sq_SendDestroyPacketPassiveObject(CQ6VaANL9S);
			return;
		}
		sq_SetCurrentPos(CQ6VaANL9S, CQR6WMv4Dmf.getXPos(), CQR6WMv4Dmf.getYPos(), CQR6WMv4Dmf.getZPos());
		if(CQ6VaANL9S.getZPos() <= 0 || !CNSquirrelAppendage.sq_IsAppendAppendage(CQR6WMv4Dmf, "character/atswordman/5_blade/blackout/ap_blackout.nut"))
			CQ6VaANL9S.addSetStatePacket(CQpOFx6TxPf7D + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}

