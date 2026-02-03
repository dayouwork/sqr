
function checkExecutableSkill_DeathCharge(CQ1P9Y7)
{
	if (!CQ1P9Y7) return false;
	local CQUyPiKul = CQ1P9Y7.sq_IsUseSkill(SKILL_DEATHCHARGE);
	
	if (CQUyPiKul)
	{
		CQ1P9Y7.sq_IntVectClear();
		CQ1P9Y7.sq_IntVectPush(0);
		CQ1P9Y7.sq_AddSetStatePacket(STATE_DEATHCHARGE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DeathCharge(CQHnxHoRGOJ)
{
	if (!CQHnxHoRGOJ) return false;
	return true;
}

function onEndState_DeathCharge(CQjjZ5vB, CQE5wx8yez)
{
	if(!CQjjZ5vB) return;
	if(CQE5wx8yez != STATE_DEATHCHARGE)
	{
		destroyObjectByVar(CQjjZ5vB, "DeathChargeLance");
		if(!CQjjZ5vB.isMyControlObject()) return;
		onChangePassiveObjectState_DemonicLancer(CQjjZ5vB, 24384, SKILL_SERVERNTLANCE, -1, 20);
		
		local CQ4XZtI = CQjjZ5vB.getVar("flashobj").getObject(0);
		if(CQ4XZtI)
		{
			local CQQAwFQ8Y = sq_GetCNRDObjectToFlashScreen(CQ4XZtI);
			if(CQQAwFQ8Y)
				CQQAwFQ8Y.fadeOut();
		}
		destroyObjectByVar(CQjjZ5vB, "DeathChargeBack");
	}
}

function onSetState_DeathCharge(CQLu53hPLTE, CQlmETNr, CQITjrPly2, CQ77HAw)
{
	if(!CQLu53hPLTE) return;
	local CQcVUM4sm = CQLu53hPLTE.sq_GetVectorData(CQITjrPly2, 0);
	CQLu53hPLTE.setSkillSubState(CQcVUM4sm);
	local CQAB1jGQ = sq_GetSkillLevel(CQLu53hPLTE, SKILL_DEATHCHARGE);

	local CQdFnQy4zv = CQLu53hPLTE.getObjectManager();
	local CQypMOx = CQdFnQy4zv.getFieldXPos(CQLu53hPLTE.getDirection() == 0 ? 450:350, ENUM_DRAWLAYER_NORMAL);
	local CQNQuB5pf = CQdFnQy4zv.getFieldYPos(450, 0, ENUM_DRAWLAYER_NORMAL);
	local CQbzfRJhrcI = CQdFnQy4zv.getFieldZPos(350, CQNQuB5pf, ENUM_DRAWLAYER_NORMAL);
	
	CQLu53hPLTE.sq_StopMove();
	switch(CQcVUM4sm)
	{
	case 0:
		CQLu53hPLTE.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEATHCHARGE][0]);
		CQLu53hPLTE.getVar("DeathChargeDamager").clear_obj_vector();
		sq_CreateDrawOnlyObject(CQLu53hPLTE, "character/demoniclancer/effect/animation/deathcharge/backjumpdust.ani", 1, true);
		
		CQLu53hPLTE.getVar("pos").clear_vector();
		CQLu53hPLTE.getVar("pos").push_vector(CQLu53hPLTE.getXPos());
		CQLu53hPLTE.getVar("pos").push_vector(sq_GetDistancePos(CQLu53hPLTE.getXPos(), CQLu53hPLTE.getDirection(), -300));
		
		CQLu53hPLTE.getVar("posN").clear_vector();
		CQLu53hPLTE.getVar("posN").push_vector(CQLu53hPLTE.getXPos());
		CQLu53hPLTE.getVar("posN").push_vector(CQLu53hPLTE.getYPos());
		
		CQLu53hPLTE.sq_SetStaticSpeedInfo(0, 0, 0, 1000, 0.0, 0.0);
		local CQF9SmU1 = CQLu53hPLTE.sq_GetDelaySum();
		CQLu53hPLTE.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		local CQgNcafovC = CQLu53hPLTE.sq_GetDelaySum();
		local CQoGCXC = CQF9SmU1.tofloat()/CQgNcafovC.tofloat()*100.0;
		CQLu53hPLTE.getVar("DemonicLancerSpeedRate").setFloat(0, CQoGCXC);
		
		CQLu53hPLTE.getVar("DeathChargeDir").setInt(0, CQLu53hPLTE.getDirection());
		
		local CQ2Erdsf4 = findStrongestEnemy(CQLu53hPLTE, CQLu53hPLTE.sq_GetIntData(SKILL_DEATHCHARGE, 7), 150);
		if(CQ2Erdsf4)
		{
			CQLu53hPLTE.getVar("DeathChargeDamager").push_obj_vector(CQ2Erdsf4);
			
			if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQ2Erdsf4, "character/demoniclancer/3_dragonianlancer/deathcharge/ap_deathcharge.nut"))
			{
				local CQmwCbmDu4e = "passiveobject/changqing_751675335_new/demoniclancer/animation/deathcharge/holdingaddstart_01.ani";
				local CQJxepRt = CQ2Erdsf4.getCurrentAnimation() ? sq_GetHeightObject(CQ2Erdsf4)/2:20;
				sq_AddDrawOnlyAniFromParent(CQ2Erdsf4, CQmwCbmDu4e, 0 ,0 , CQJxepRt);
				local CQkf6LScTE = CNSquirrelAppendage.sq_AppendAppendage(CQ2Erdsf4, CQLu53hPLTE, SKILL_DEATHCHARGE, false, "character/demoniclancer/3_dragonianlancer/deathcharge/ap_deathcharge.nut", true);
				if(CQkf6LScTE)
					sq_HoldAndDelayDie(CQ2Erdsf4, CQLu53hPLTE, true, true, true, 220, 220, ENUM_DIRECTION_NEUTRAL, CQkf6LScTE);
			}
			
			CQLu53hPLTE.getVar("posN").clear_vector();
			CQLu53hPLTE.getVar("posN").push_vector(sq_GetDistancePos(CQ2Erdsf4.getXPos(), CQ2Erdsf4.getDirection(), 250));
			CQLu53hPLTE.getVar("posN").push_vector(CQ2Erdsf4.getYPos());
			CQLu53hPLTE.getVar("DeathChargeDir").setInt(0, sq_GetOppositeDirection(CQ2Erdsf4.getDirection()));
		}
		
		if(!CQLu53hPLTE.isMyControlObject()) break;
		local CQE1s7rVF2R = CQLu53hPLTE.getVar("flashobj");
		local CQ4JTYTP = sq_flashScreen(CQLu53hPLTE,180,10000,240,230, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		CQE1s7rVF2R.setObject(0,CQ4JTYTP);
		
		onChangePassiveObjectState_DemonicLancer(CQLu53hPLTE, 24384, SKILL_SERVERNTLANCE, -1, 23);
		break;
	case 1:	
		CQLu53hPLTE.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEATHCHARGE][1]);
		sq_CreateDrawOnlyObject(CQLu53hPLTE, "character/demoniclancer/effect/animation/deathcharge/deathchargedasheffect_01.ani", 1, true);
		
		destroyObjectByVar(CQLu53hPLTE, "DeathChargeLance");
		local CQQsKi3eao = sq_AddDrawOnlyAniFromParent(CQLu53hPLTE, "passiveobject/changqing_751675335_new/demoniclancer/animation/deathcharge/attackfailstart_01.ani", 150,0 ,0);
		sq_moveWithParent(CQLu53hPLTE, CQQsKi3eao);
		CQLu53hPLTE.getVar("DeathChargeLance").push_obj_vector(CQQsKi3eao);
		
		if(!CQLu53hPLTE.isMyControlObject()) break;
		destroyObjectByVar(CQLu53hPLTE, "DeathChargeBack");
		local CQLrmHF = "character/demoniclancer/effect/animation/deathcharge/deathchargedashbg_01.ani";
		local CQlY25tZY = CreatePooledObjectAni_ATPriest(CQLu53hPLTE, CQLrmHF, 0, CQypMOx, CQNQuB5pf, CQbzfRJhrcI, CQLu53hPLTE.getDirection(), false, 1.0, 1.0, false);
		sq_moveWithParent(CQLu53hPLTE, CQlY25tZY);
		CQLu53hPLTE.getVar("DeathChargeBack").push_obj_vector(CQlY25tZY);
		break;
	case 2:		
		CQLu53hPLTE.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEATHCHARGE][2]);
		
		break;
	case 3:	
		CQLu53hPLTE.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEATHCHARGE][3]);
		CQLu53hPLTE.sq_SetfindNearLinearMovablePos(CQLu53hPLTE.getVar("posN").get_vector(0), CQLu53hPLTE.getVar("posN").get_vector(1), CQLu53hPLTE.getXPos(), CQLu53hPLTE.getYPos(), 10);
		
		if(!CQLu53hPLTE.isMyControlObject()) break;
		
		break;
	case 4:
		CQLu53hPLTE.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEATHCHARGE][4]);
		
		if(!CQLu53hPLTE.isMyControlObject()) break;
		destroyObjectByVar(CQLu53hPLTE, "DeathChargeBack");
		sq_flashScreen(CQLu53hPLTE,0, 100, 150, 102, sq_RGB(255, 165, 0), 200, ENUM_DRAWLAYER_BOTTOM);
		
		local CQ4JTYTP = CQLu53hPLTE.getVar("flashobj").getObject(0);
		if(CQ4JTYTP)
		{
			local CQ7g2tLT = sq_GetCNRDObjectToFlashScreen(CQ4JTYTP);
			if(CQ7g2tLT)
				CQ7g2tLT.fadeOut();
		}
		break;
	case 5:
		CQLu53hPLTE.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEATHCHARGE][5]);
		
		CQLu53hPLTE.sq_SetfindNearLinearMovablePos(CQLu53hPLTE.getVar("posN").get_vector(0), CQLu53hPLTE.getVar("posN").get_vector(1), CQLu53hPLTE.getXPos(), CQLu53hPLTE.getYPos(), 10);
		CQLu53hPLTE.setDirection(CQLu53hPLTE.getVar("DeathChargeDir").getInt(0));
		destroyObjectByVar(CQLu53hPLTE, "DeathChargeLance");
		local CQQsKi3eao = sq_AddDrawOnlyAniFromParent(CQLu53hPLTE, "passiveobject/changqing_751675335_new/demoniclancer/animation/deathcharge/attackfailstart_01.ani", 150,0 ,0);
		sq_moveWithParent(CQLu53hPLTE, CQQsKi3eao);
		CQLu53hPLTE.getVar("DeathChargeLance").push_obj_vector(CQQsKi3eao);
		
		if(!CQLu53hPLTE.isMyControlObject()) break;
		CQLu53hPLTE.sq_StartWrite();
		CQLu53hPLTE.sq_WriteDword(SKILL_DEATHCHARGE);
		CQLu53hPLTE.sq_WriteDword(0);
		CQLu53hPLTE.sq_WriteDword(CQLu53hPLTE.sq_GetBonusRateWithPassive(SKILL_DEATHCHARGE, STATE_DEATHCHARGE, 0,1.0));
		CQLu53hPLTE.sq_WriteDword(CQLu53hPLTE.sq_GetBonusRateWithPassive(SKILL_DEATHCHARGE, STATE_DEATHCHARGE, 1,1.0));
		CQLu53hPLTE.sq_WriteDword(CQLu53hPLTE.sq_GetIntData(SKILL_DEATHCHARGE, 4));
		CQLu53hPLTE.sq_SendCreatePassiveObjectPacket(24384, 0, 150, 0, 0);
		
		break;
	case 6:
		CQLu53hPLTE.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEATHCHARGE][6]);
		destroyObjectByVar(CQLu53hPLTE, "DeathChargeLance");
		
		if(!CQLu53hPLTE.isMyControlObject()) break;
		destroyObjectByVar(CQLu53hPLTE, "DeathChargeBack");
		
		local CQ4JTYTP = CQLu53hPLTE.getVar("flashobj").getObject(0);
		if(CQ4JTYTP)
		{
			local CQ7g2tLT = sq_GetCNRDObjectToFlashScreen(CQ4JTYTP);
			if(CQ7g2tLT)
				CQ7g2tLT.fadeOut();
		}
		sq_flashScreen(CQLu53hPLTE,0, 100, 150, 102, sq_RGB(255, 165, 0), 2, ENUM_DRAWLAYER_BOTTOM);
		break;
	}
	if(CQcVUM4sm != 3 && CQcVUM4sm != 4)
		CQLu53hPLTE.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onAttack_DeathCharge(CQytvrZh, CQNbBAQHls, CQbhvMj, CQF5VhMbd)
{
	if(!CQytvrZh || CQF5VhMbd)	return false;
	if(!CQNbBAQHls.isObjectType(17)) 	return false;
	local CQgXWQAMeE3 = CQytvrZh.getSkillSubState();
	
	switch(CQgXWQAMeE3)
	{
	case 0:
	case 1:
	case 2:
		CQytvrZh.getVar("DeathChargeDamager").push_obj_vector(CQNbBAQHls);
		break;
	}

	return true;
}

function onEndCurrentAni_DeathCharge(CQoA8ZeS)
{
	if(!CQoA8ZeS) return;
	if(!CQoA8ZeS.isMyControlObject()) return;
	local CQ2uO8ktvn = CQoA8ZeS.getSkillSubState();
	switch(CQ2uO8ktvn)
	{
	case 2:
		CQoA8ZeS.sq_IntVectClear();
		CQoA8ZeS.sq_IntVectPush(CQoA8ZeS.getVar("DeathChargeDamager").get_obj_vector_size() > 0 ? 5:3);
		CQoA8ZeS.sq_AddSetStatePacket(STATE_DEATHCHARGE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 6:
	case 4:
		CQoA8ZeS.sq_StartWrite();
		CQoA8ZeS.sq_WriteDword(SKILL_DEATHCHARGE);
		CQoA8ZeS.sq_WriteDword(1);
		CQoA8ZeS.sq_WriteDword(CQoA8ZeS.sq_GetBonusRateWithPassive(SKILL_DEATHCHARGE, STATE_DEATHCHARGE, 1,1.0));
		CQoA8ZeS.sq_WriteDword(CQoA8ZeS.sq_GetIntData(SKILL_DEATHCHARGE, 4));
		CQoA8ZeS.sq_SendCreatePassiveObjectPacket(24384, 0, 150, 0, 0);
		
		CQoA8ZeS.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQoA8ZeS.sq_IntVectClear();
		CQoA8ZeS.sq_IntVectPush(CQ2uO8ktvn + 1);
		CQoA8ZeS.sq_AddSetStatePacket(STATE_DEATHCHARGE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_DeathCharge(CQmUlvH)
{
	if(!CQmUlvH) return;
	local CQJkLouC3 = sq_GetSkillLevel(CQmUlvH, SKILL_DEATHCHARGE);
	local CQk6QJcOyvJ = CQmUlvH.getSkillSubState();
	switch(CQk6QJcOyvJ)
	{
	case 0:
		local CQaCL66x = sq_GetCurrentFrameIndex(CQmUlvH);
		local CQ5SQcJ6mV = CQmUlvH.getVar("pos").get_vector(0);
		local CQwi3yo = CQmUlvH.getVar("pos").get_vector(1);
		local CQZopGRw8 = sq_GetCurrentAnimation(CQmUlvH);
		local CQzqh3VTE6E = CQmUlvH.sq_GetStateTimer();
		
		if(CQaCL66x < 3)
		{
			local CQOlGlIK = (100*sq_SinTable(sq_GetUniformVelocity(0, 90, CQzqh3VTE6E, CQZopGRw8.getDelaySum(0, 2)))).tointeger();
			sq_setCurrentAxisPos(CQmUlvH, 2, CQOlGlIK);
		}
		else if(CQaCL66x > 2 && CQaCL66x < 5)
		{
			local CQOlGlIK = (100*sq_SinTable(sq_GetUniformVelocity(90, 180, CQzqh3VTE6E - CQZopGRw8.getDelaySum(0,2), CQZopGRw8.getDelaySum(3,4)))).tointeger();
			sq_setCurrentAxisPos(CQmUlvH, 2, CQOlGlIK);
		}
		
		if(CQaCL66x < 9)
		{
			local CQYNNSgmK = sq_GetUniformVelocity(CQ5SQcJ6mV, CQwi3yo, CQzqh3VTE6E, CQZopGRw8.getDelaySum(0, 8));
			if(CQmUlvH.isMovablePos(CQYNNSgmK, CQmUlvH.getYPos()))
				sq_setCurrentAxisPos(CQmUlvH, 0, CQYNNSgmK);
		}
		break;
	}
}

function onKeyFrameFlag_DeathCharge(CQSGb1B2RkZ, CQfENkWG)
{
	if (!CQSGb1B2RkZ) return false;
	local CQuwywli42 = sq_GetSkillLevel(CQSGb1B2RkZ, SKILL_DEATHCHARGE);
	local CQMxdP3 = CQSGb1B2RkZ.getSkillSubState();
	switch(CQfENkWG)
	{
	case 401:
		if(CQMxdP3 == 1)
			CQSGb1B2RkZ.sq_PlaySound("DEATHCHARGE_RUSH");
		else
			sq_AddDrawOnlyAniFromParent(CQSGb1B2RkZ, "character/demoniclancer/effect/animation/deathcharge/spearout_06.ani", 0 ,0 ,0);
		break;
	case 403:	
		
		break;
	case 404:	
		sq_AddDrawOnlyAniFromParent(CQSGb1B2RkZ, "character/demoniclancer/effect/animation/deathcharge/backjumplandingeffectbottom_01.ani", 0, -1, -CQSGb1B2RkZ.getZPos());
		sq_AddDrawOnlyAniFromParent(CQSGb1B2RkZ, "character/demoniclancer/effect/animation/deathcharge/backjumplandingeffectfront_03.ani", 0, 0, -CQSGb1B2RkZ.getZPos());
		break;
	case 409:	
		local CQndPNGNC = sq_AddDrawOnlyAniFromParent(CQSGb1B2RkZ, "character/demoniclancer/effect/animation/deathcharge/spearinfront_14.ani", 0 ,0 ,0);
		CQndPNGNC.getCurrentAnimation().setSpeedRate(CQSGb1B2RkZ.getVar("DemonicLancerSpeedRate").getFloat(0));
		CQndPNGNC = sq_AddDrawOnlyAniFromParent(CQSGb1B2RkZ, "character/demoniclancer/effect/animation/deathcharge/spearinback_11.ani", 0 ,0 ,0);
		CQndPNGNC.getCurrentAnimation().setSpeedRate(CQSGb1B2RkZ.getVar("DemonicLancerSpeedRate").getFloat(0));
		
		if(CQSGb1B2RkZ.isMyControlObject()) sq_flashScreen(CQSGb1B2RkZ,0, 100, 100, 76, sq_RGB(255, 215, 0), 1, ENUM_DRAWLAYER_BOTTOM);	
		break;
	case 400:	
		
		break;
	}
	return true;
}


function po_setCustomData_DeathCharge(CQGMxgySTMO, CQhHXqxv)
{
	local CQpaesZ99A = CQhHXqxv.readDword();
	if(CQpaesZ99A == 0)
	{
		local CQ3eZCE = sq_GetCustomAttackInfo(CQGMxgySTMO, 97);
		sq_SetCurrentAttackBonusRate(CQ3eZCE, CQhHXqxv.readDword());
		sq_SetCurrentAttackInfo(CQGMxgySTMO, CQ3eZCE);
		local CQ3eZCE = sq_GetCustomAttackInfo(CQGMxgySTMO, 96);
		sq_SetCurrentAttackBonusRate(CQ3eZCE, CQhHXqxv.readDword());
		
		CQGMxgySTMO.getVar().push_vector(CQhHXqxv.readDword());	
		if(CQGMxgySTMO.isMyControlObject())
			CQGMxgySTMO.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQpaesZ99A == 1)
	{
		local CQ3eZCE = sq_GetCustomAttackInfo(CQGMxgySTMO, 96);
		sq_SetCurrentAttackBonusRate(CQ3eZCE, CQhHXqxv.readDword());
		sq_SetCurrentAttackInfo(CQGMxgySTMO, CQ3eZCE);
		
		local CQT1aEX6 = CQGMxgySTMO.getCustomAnimation(136);
        local CQsJkZaIgl = CQhHXqxv.readDword() / 100.0;
        CQT1aEX6.setImageRateFromOriginal(CQsJkZaIgl, CQsJkZaIgl);
        CQT1aEX6.setAutoLayerWorkAnimationAddSizeRate(CQsJkZaIgl);
        sq_SetAttackBoundingBoxSizeRate(CQT1aEX6, CQsJkZaIgl, CQsJkZaIgl, CQsJkZaIgl);
        CQGMxgySTMO.setCurrentAnimation(CQT1aEX6);
		
		if(!CQGMxgySTMO.isMyControlObject()) return;
		sq_flashScreen(CQGMxgySTMO,0, 100, 150, 102, sq_RGB(255, 165, 0), 2, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQGMxgySTMO, 10, 800);
	}
	
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DEATHCHARGE, po_setCustomData_DeathCharge);


function po_setState_DeathCharge(CQFnBfvsD, CQcfTCw5, CQZt1iSKUm)
{
    switch(CQcfTCw5)
    {
    case 10:
		setCurrentAnimationFromCutomIndex(CQFnBfvsD, 138);	
		local CQzbUJr = sq_AddDrawOnlyAniFromParent(CQFnBfvsD, "passiveobject/changqing_751675335_new/demoniclancer/animation/deathcharge/attacksuccessback_01.ani", 0 ,0 ,0);
		sq_moveWithParent(CQFnBfvsD, CQzbUJr);
        break;
    case 11:
		sq_SetCurrentAttackInfoFromCustomIndex(CQFnBfvsD, 96);
		
        local CQOh16Tj7 = CQFnBfvsD.getCustomAnimation(136);
        local CQV4ux22 = CQFnBfvsD.getVar().get_vector(0) / 100.0;
        CQOh16Tj7.setImageRateFromOriginal(CQV4ux22, CQV4ux22);
        CQOh16Tj7.setAutoLayerWorkAnimationAddSizeRate(CQV4ux22);
        sq_SetAttackBoundingBoxSizeRate(CQOh16Tj7, CQV4ux22, CQV4ux22, CQV4ux22);
        CQFnBfvsD.setCurrentAnimation(CQOh16Tj7);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DEATHCHARGE, po_setState_DeathCharge);


function po_onEndCurrentAni_DeathCharge(CQYZfyiGND)
{
    local CQSPSGY = CQYZfyiGND.getState();
    switch(CQSPSGY)
    {
    case 10:
        
        break;
    default:
        if(CQYZfyiGND.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQYZfyiGND);
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DEATHCHARGE, po_onEndCurrentAni_DeathCharge);
