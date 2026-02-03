
function checkExecutableSkill_ViolentPierce(CQVCepOO)
{
	if (!CQVCepOO) return false;
	local CQeIpbH = CQVCepOO.sq_IsUseSkill(SKILL_VIOLENTPIERCE);
	
	if (CQeIpbH)
	{
		CQVCepOO.sq_IntVectClear();
		CQVCepOO.sq_IntVectPush(0);
		CQVCepOO.sq_AddSetStatePacket(STATE_VIOLENTPIERCE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ViolentPierce(CQL5v475nq)
{
	if (!CQL5v475nq) return false;
	return true;
}

function onSetState_ViolentPierce(CQlXBzKsC, CQIAttoQT3X, CQ7u8Dv4, CQrUW2VJ9F)
{
	if(!CQlXBzKsC) return;
	local CQCk8TI = CQlXBzKsC.sq_GetVectorData(CQ7u8Dv4, 0);
	CQlXBzKsC.setSkillSubState(CQCk8TI);
	local CQc6OeQh1 = sq_GetSkillLevel(CQlXBzKsC, SKILL_VIOLENTPIERCE);
	
	local CQACzAh1cSO = CQlXBzKsC.getVar("ViolentPierceNum").getInt(0);
	CQlXBzKsC.sq_StopMove();
	switch(CQCk8TI)
	{
	case 0:
		CQlXBzKsC.getVar("ViolentPierceSpeed").setFloat(0, 0.0);
		CQlXBzKsC.getVar("ViolentPierceEncroach").setBool(0, false);
		CQlXBzKsC.getVar("ViolentPierceDamager").clear_obj_vector();
		CQlXBzKsC.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_VIOLENTPIERCE][0]);
		CQlXBzKsC.getVar("ViolentPierceNum").setInt(0, CQlXBzKsC.sq_GetIntData(SKILL_VIOLENTPIERCE, 11));
		break;
	case 1:
		CQlXBzKsC.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_VIOLENTPIERCE][1]);
		break;
	case 2:	
		CQlXBzKsC.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_VIOLENTPIERCE][2]);
		CQlXBzKsC.getVar("pos").clear_vector();
		CQlXBzKsC.getVar("pos").push_vector(CQlXBzKsC.getXPos());
		CQlXBzKsC.getVar("pos").push_vector(CQlXBzKsC.getXPos());
		CQlXBzKsC.getVar("pos").push_vector(CQlXBzKsC.getYPos());
		CQlXBzKsC.getVar("pos").push_vector(CQlXBzKsC.getYPos());
		local CQdSLNNF = CQlXBzKsC.getVar("ViolentPierceDamager").get_obj_vector(0);
		CQdSLNNF = sq_GetCNRDObjectToActiveObject(CQdSLNNF);
		if(CQdSLNNF)
		{
			CQlXBzKsC.getVar("pos").set_vector(1, sq_GetDistancePos(CQdSLNNF.getXPos(), CQlXBzKsC.getDirection(), -300));
			CQlXBzKsC.getVar("pos").set_vector(3, CQdSLNNF.getYPos());
			break;
		}
		break;
	case 3:
		CQlXBzKsC.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_VIOLENTPIERCE][3]);
		sq_Rewind(CQlXBzKsC.getCurrentAnimation());
		CQlXBzKsC.getVar("ViolentPierceNum").setInt(0, CQACzAh1cSO - 1);
		break;
	case 4:
		CQlXBzKsC.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_VIOLENTPIERCE][4]);
		sq_Rewind(CQlXBzKsC.getCurrentAnimation());
		CQlXBzKsC.getVar("ViolentPierceNum").setInt(0, CQACzAh1cSO - 1);
		break;
	case 5:
		CQlXBzKsC.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_VIOLENTPIERCE][5]);
		sq_Rewind(CQlXBzKsC.getCurrentAnimation());
		CQlXBzKsC.getVar("ViolentPierceNum").setInt(0, CQACzAh1cSO - 1);
		break;
	case 6:
		CQlXBzKsC.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_VIOLENTPIERCE][6]);
		sq_Rewind(CQlXBzKsC.getCurrentAnimation());
		CQlXBzKsC.getVar("ViolentPierceNum").setInt(0, CQACzAh1cSO - 1);
		break;
	case 7:
		CQlXBzKsC.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_VIOLENTPIERCE][7]);
		break;
	case 8:
		CQlXBzKsC.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_VIOLENTPIERCE][8]);
		if(CQlXBzKsC.isMyControlObject())
		{
			sq_SetMyShake(CQlXBzKsC, 7, 200);
			CQlXBzKsC.sq_StartWrite();
			CQlXBzKsC.sq_WriteDword(SKILL_VIOLENTPIERCE);
			CQlXBzKsC.sq_WriteDword(1);
			CQlXBzKsC.sq_WriteDword(CQlXBzKsC.sq_GetBonusRateWithPassive(SKILL_VIOLENTPIERCE, STATE_VIOLENTPIERCE, 2,1.0));
			CQlXBzKsC.sq_WriteDword(CQlXBzKsC.sq_GetIntData(SKILL_VIOLENTPIERCE, 16));	
			CQlXBzKsC.sq_SendCreatePassiveObjectPacket(24384, 0, 320, 0, 90);
		}
		break;
	}
	if(CQCk8TI < 7)
		DemonicLancerSetStaticSpeedEx(CQlXBzKsC, "ViolentPierceSpeed");
	else
		DemonicLancerSetStaticSpeed(CQlXBzKsC);
}

function onEndCurrentAni_ViolentPierce(CQyiQhPbgY)
{
	if(!CQyiQhPbgY) return;
	if(!CQyiQhPbgY.isMyControlObject()) return;
	
	local CQNm4Qz = CQyiQhPbgY.getSkillSubState();
	local CQbTEI4BZ = CQyiQhPbgY.getVar("ViolentPierceNum").getInt(0);	
	switch(CQNm4Qz)
	{
	case 1:
		if(CQyiQhPbgY.getVar("ViolentPierceDamager").get_obj_vector_size() > 0)
		{
			local CQF73VGtUeW = CQyiQhPbgY.getVar("ViolentPierceDamager").get_obj_vector(0);
			CQF73VGtUeW = sq_GetCNRDObjectToActiveObject(CQF73VGtUeW);
			CQyiQhPbgY.sq_IntVectClear();
			if(CQF73VGtUeW && sq_IsFixture(CQF73VGtUeW) && CQyiQhPbgY.getXDistance(CQF73VGtUeW) < 250)
				CQyiQhPbgY.sq_IntVectPush(2);
			else
				CQyiQhPbgY.sq_IntVectPush(3);
			CQyiQhPbgY.sq_AddSetStatePacket(STATE_VIOLENTPIERCE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
			CQyiQhPbgY.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 8:
		CQyiQhPbgY.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 3:
	case 4:
	case 5:
		CQyiQhPbgY.sq_IntVectClear();
		CQyiQhPbgY.sq_IntVectPush(CQbTEI4BZ <= 0 ? 7:CQNm4Qz + 1);
		CQyiQhPbgY.sq_AddSetStatePacket(STATE_VIOLENTPIERCE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 6:
		CQyiQhPbgY.sq_IntVectClear();
		CQyiQhPbgY.sq_IntVectPush(CQbTEI4BZ <= 0 ? 7:3);
		CQyiQhPbgY.sq_AddSetStatePacket(STATE_VIOLENTPIERCE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQyiQhPbgY.sq_IntVectClear();
		CQyiQhPbgY.sq_IntVectPush(CQNm4Qz + 1);
		CQyiQhPbgY.sq_AddSetStatePacket(STATE_VIOLENTPIERCE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_ViolentPierce(CQgBpRyc)
{
	if(!CQgBpRyc) return;
	local CQiFhUx87 = CQgBpRyc.getSkillSubState();
	switch(CQiFhUx87)
	{
	case 2:
		local CQ1pGa5Ppqg = sq_GetCurrentFrameIndex(CQgBpRyc);
		local CQUEnXae = CQgBpRyc.getVar("pos").get_vector(0);
		local CQHwN9U7e3 = CQgBpRyc.getVar("pos").get_vector(1);
		local CQjxybf = CQgBpRyc.getVar("pos").get_vector(2);
		local CQEddoCaf = CQgBpRyc.getVar("pos").get_vector(3);
		local CQLMyKsTIR1 = sq_GetCurrentAnimation(CQgBpRyc);
		local CQlHd7m43b = CQLMyKsTIR1.getDelaySum(false);
		local CQIaPc1 = CQgBpRyc.sq_GetStateTimer();
		
		local CQ7exuSmX = sq_GetUniformVelocity(CQUEnXae, CQHwN9U7e3, CQIaPc1, CQlHd7m43b);
		local CQrcXHrhkWk = sq_GetUniformVelocity(CQjxybf, CQEddoCaf, CQIaPc1, CQlHd7m43b);
		if(CQgBpRyc.isMovablePos(CQ7exuSmX, CQgBpRyc.getYPos()))
		{
			sq_setCurrentAxisPos(CQgBpRyc, 0, CQ7exuSmX);
			sq_setCurrentAxisPos(CQgBpRyc, 1, CQrcXHrhkWk);
		}
		local CQCfe4T1 = (50*sq_SinTable(sq_GetUniformVelocity(0, 90, CQIaPc1, CQLMyKsTIR1.getDelaySum(0, 2)))).tointeger();
		if(CQ1pGa5Ppqg > 2)
			CQCfe4T1 = (50*sq_SinTable(sq_GetUniformVelocity(90, 180, CQIaPc1 - CQLMyKsTIR1.getDelaySum(0, 2), CQLMyKsTIR1.getDelaySum(3, 5)))).tointeger();
		sq_setCurrentAxisPos(CQgBpRyc, 2, CQCfe4T1);
		break;
	}
}

function onKeyFrameFlag_ViolentPierce(CQ4OgYd, CQixr76vcMe)
{
	if (!CQ4OgYd) return false;
	local CQdI5DvfM = sq_GetSkillLevel(CQ4OgYd, SKILL_VIOLENTPIERCE);
	local CQyWa28Sc54 = CQ4OgYd.getSkillSubState();
	local CQNvkkLt = CQ4OgYd.getVar("DemonicLancerSpeedRate").getFloat(0);
	local CQbgHepcRH = CQ4OgYd.getVar("passiveViolentPierce").get_obj_vector(0);
	CQbgHepcRH = sq_GetCNRDObjectToCollisionObject(CQbgHepcRH);
	switch(CQixr76vcMe)
	{
	case 401:
		if(CQyWa28Sc54 == 4)		
		{
			local CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc02backcrack_00.ani", 0, -1, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc02backhit_02.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc02frontcrack_00.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc02fronthit_06.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			if(!CQbgHepcRH.getVar("hit").getBool(1))
			{
				sq_SetCurrentAttackInfoFromCustomIndex(CQbgHepcRH, 127);
				CQbgHepcRH.getVar("hit").setBool(1, true);
			}
			else
				CQbgHepcRH.resetHitObjectList();
			
			if(!CQ4OgYd.isMyControlObject()) break;
			sq_flashScreen(CQ4OgYd,10, 60, 10, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQ4OgYd, 2, 100);
		}
		else if(CQyWa28Sc54 == 7)	
		{
			local CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitddarklightningboombackcrack_00.ani", 0, -1, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitdsmokeboombackcrack_00.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitddarklightningboomfront_00.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitddarklightningboomfrontcrack_00.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitddarklightningboomfrontcrack_00.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitdsmokeboomfront_00.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitdsmokeboomfrontcrack_00.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			
			if(!CQ4OgYd.isMyControlObject()) break;
			sq_flashScreen(CQ4OgYd,500, 900, 100, 204, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQ4OgYd, 2, 900);
		}
		break;
	case 402:
		switch(CQyWa28Sc54)
		{
		case 1:	
			if(!CQ4OgYd.isMyControlObject()) break;
			sq_SetMyShake(CQ4OgYd, 7, 200);
			CQ4OgYd.sq_StartWrite();
			CQ4OgYd.sq_WriteDword(SKILL_VIOLENTPIERCE);
			CQ4OgYd.sq_WriteDword(0);
			CQ4OgYd.sq_WriteDword(CQ4OgYd.sq_GetBonusRateWithPassive(SKILL_VIOLENTPIERCE, STATE_VIOLENTPIERCE, 0,1.0));
			CQ4OgYd.sq_WriteDword(CQ4OgYd.sq_GetBonusRateWithPassive(SKILL_VIOLENTPIERCE, STATE_VIOLENTPIERCE, 1,1.0));
			CQ4OgYd.sq_WriteDword(CQ4OgYd.sq_GetBonusRateWithPassive(SKILL_VIOLENTPIERCE, STATE_VIOLENTPIERCE, 2,1.0));
			CQ4OgYd.sq_WriteDword(CQ4OgYd.sq_GetIntData(SKILL_VIOLENTPIERCE, 11));	
			CQ4OgYd.sq_WriteDword(CQ4OgYd.sq_GetIntData(SKILL_VIOLENTPIERCE, 16));	
			CQ4OgYd.sq_WriteDword(CQ4OgYd.sq_GetDelaySum());
			CQ4OgYd.sq_WriteFloat(CQ4OgYd.getVar("DemonicLancerSpeedRate").getFloat(0));	
			CQ4OgYd.sq_SendCreatePassiveObjectPacket(24384, 0, 320, 0, 90);
			break;
		case 2:
			if(!CQ4OgYd.isMyControlObject()) break;
			sq_flashScreen(CQ4OgYd,10, 60, 10, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			break;
		case 3:	
			local CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc01backcrack_00.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc01backhit_02.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc01frontcrack_00.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc01fronthit_06.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			if(!CQbgHepcRH.getVar("hit").getBool(1))
			{
				sq_SetCurrentAttackInfoFromCustomIndex(CQbgHepcRH, 127);
				CQbgHepcRH.getVar("hit").setBool(1, true);
			}
			else
				CQbgHepcRH.resetHitObjectList();
			
			if(!CQ4OgYd.isMyControlObject()) break;
			sq_flashScreen(CQ4OgYd,10, 60, 10, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, 1);	
			sq_SetMyShake(CQ4OgYd, 2, 100);
			break;
		case 5:	
			local CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc03backcrack_00.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc03backhit_02.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc03frontcrack_00.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc03fronthit_06.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			if(!CQbgHepcRH.getVar("hit").getBool(1))
			{
				sq_SetCurrentAttackInfoFromCustomIndex(CQbgHepcRH, 127);
				CQbgHepcRH.getVar("hit").setBool(1, true);
			}
			else
				CQbgHepcRH.resetHitObjectList();
			
			if(!CQ4OgYd.isMyControlObject()) break;
			sq_flashScreen(CQ4OgYd,10, 60, 10, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQ4OgYd, 2, 100);
			break;
		case 6:	
			local CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc04backcrack_00.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc04backhit_02.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc04frontcrack_00.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQF3UAb = sq_AddDrawOnlyAniFromParent(CQbgHepcRH, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitc04fronthit_06.ani", 0, 0, 0);
			setPoolSpeedDemonicLancer(CQF3UAb, CQNvkkLt);
			CQbgHepcRH.resetHitObjectList();
			
			if(!CQ4OgYd.isMyControlObject()) break;
			sq_flashScreen(CQ4OgYd,10, 60, 10, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQ4OgYd, 2, 100);
			break;
		}
		break;
	}
	return true;
}

function onProcCon_ViolentPierce(CQJnfVM)
{
	if(!CQJnfVM) return;
	local CQkjSfATB = CQJnfVM.getSkillSubState();
	
	CQJnfVM.setSkillCommandEnable(SKILL_VIOLENTPIERCE, true);		
	local CQa5YUe3wrs = CQJnfVM.sq_IsEnterSkill(SKILL_VIOLENTPIERCE);
	sq_SetKeyxEnable(CQJnfVM, E_ATTACK_COMMAND, true);
	
	if((sq_IsEnterCommand(CQJnfVM, E_ATTACK_COMMAND) || CQa5YUe3wrs != -1) && IsInterval_DemonicLancer(CQJnfVM, 50, "ViolentPierceT"))
	{
		sq_BinaryStartWrite();
		sq_SendChangeSkillEffectPacket(CQJnfVM, SKILL_VIOLENTPIERCE);
	}
	
	if(CQkjSfATB < 8) return;
	ForceSkill_DemonicLancer(CQJnfVM, SKILL_DARKAMBITION, [0], STATE_DARKAMBITION);		
	ForceSkill_DemonicLancer(CQJnfVM, SKILL_HELIXSPEAR, [0], STATE_HELIXSPEAR);			
	ForceSkill_DemonicLancer(CQJnfVM, SKILL_PIERCINGDRIVE, [0], STATE_PIERCINGDRIVE);	
	ForceSkill_DemonicLancer(CQJnfVM, SKILL_DIFFUSION, [0], STATE_DIFFUSION);			
}

function onChangeSkillEffect_ViolentPierce(CQZXVa5EHP, CQzSrZH, CQOi79ugs)
{
	if(!CQZXVa5EHP || CQzSrZH != CQZXVa5EHP.getCurrentSkillIndex()) return;
	local CQ8mrbcG2LC = CQZXVa5EHP.getVar("ViolentPierceSpeed").getFloat(0);
	CQZXVa5EHP.getVar("ViolentPierceSpeed").setFloat(0, CQ8mrbcG2LC + 0.1);
}



function po_setState_ViolentPierce(CQWT7o6i, CQV7IKJvZq, CQYVT7m)
{
	local CQSDKcRSS = CQWT7o6i.getTopCharacter();
	CQSDKcRSS = sq_GetCNRDObjectToCharacter(CQSDKcRSS);
	if(!CQSDKcRSS) 
	{
		if(CQWT7o6i.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQWT7o6i);
		return;
	}
	local CQfoquVv7UP = CQWT7o6i.getVar("speed").getFloat(0);
    switch(CQV7IKJvZq)
    {
    case 10:
        local CQuq3GI9 = sq_GetCustomAni(CQSDKcRSS, ANI_9_DARKLANCERWEAPONSTRIGHT_BODY);
		sq_Rewind(CQuq3GI9);
		sq_ClearAttackBox(CQuq3GI9);		
		sq_AddAttackBox(CQuq3GI9, -165, -24, 72, 120, 48, 55);
		sq_AddAttackBox(CQuq3GI9, -119, -24, 30, 125, 48, 54);
		sq_AddAttackBox(CQuq3GI9, -80, -24, -20, 130, 48, 65);
		sq_AddAttackBox(CQuq3GI9, -810, -54, 117, 1600, 108, 52);
		CQWT7o6i.setCurrentAnimation(CQuq3GI9);
		
		sq_SetCurrentAttackInfoFromCustomIndex(CQWT7o6i, 0);
		local CQMlo4qCNf = sq_CreateDrawOnlyObject(CQWT7o6i, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitbbackcrack_00.ani", 1, false);
		sq_moveWithParent(CQWT7o6i, CQMlo4qCNf);
		CQMlo4qCNf = sq_CreateDrawOnlyObject(CQWT7o6i, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitbfrontcrack_00.ani", 1, false);
		sq_moveWithParent(CQWT7o6i, CQMlo4qCNf);
		CQMlo4qCNf = sq_CreateDrawOnlyObject(CQWT7o6i, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitbfronthit_00.ani", 1, false);
		sq_moveWithParent(CQWT7o6i, CQMlo4qCNf);
        break;
    case 11:
        local CQuq3GI9 = sq_GetCustomAni(CQSDKcRSS, ANI_9_DARKLANCERWEAPONSTRIGHT_BODY);
		sq_Rewind(CQuq3GI9);
		sq_ClearAttackBox(CQuq3GI9);		
		sq_AddAttackBox(CQuq3GI9, -165, -24, 72, 120, 48, 55);
		sq_AddAttackBox(CQuq3GI9, -119, -24, 30, 125, 48, 54);
		sq_AddAttackBox(CQuq3GI9, -80, -24, -20, 130, 48, 65);
		sq_AddAttackBox(CQuq3GI9, -110, -24, 117, 200, 58, 52);
		sq_AddAttackBox(CQuq3GI9, -810, -54, 117, 1600, 108, 52);
		CQWT7o6i.setCurrentAnimation(CQuq3GI9);
        break;
    case 20:
        local CQuq3GI9 = CQWT7o6i.getCustomAnimation(CQSDKcRSS.getVar("ViolentPierceEncroach").getBool(0) ? 192:191);
        local CQhNgDW6R9W = CQWT7o6i.getVar().get_vector(0) / 100.0;
        CQuq3GI9.setImageRateFromOriginal(CQhNgDW6R9W, CQhNgDW6R9W);
        CQuq3GI9.setAutoLayerWorkAnimationAddSizeRate(CQhNgDW6R9W);
        sq_SetAttackBoundingBoxSizeRate(CQuq3GI9, CQhNgDW6R9W, CQhNgDW6R9W, CQhNgDW6R9W);
        CQWT7o6i.setCurrentAnimation(CQuq3GI9);
		
		CQWT7o6i.sq_PlaySound("VIOLENT_PIERCE_EXP");
		sq_flashScreen(CQWT7o6i,0, 0, 180, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQWT7o6i, 15, 300);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_VIOLENTPIERCE, po_setState_ViolentPierce);


function po_onEndCurrentAni_ViolentPierce(CQpGF2lI)
{
    local CQ3avk4Q3P = CQpGF2lI.getState();
    switch(CQ3avk4Q3P)
    {
    case 20:
        if(CQpGF2lI.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQpGF2lI);
        break;
    default:
        if(CQpGF2lI.isMyControlObject())
            CQpGF2lI.addSetStatePacket(CQ3avk4Q3P + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_VIOLENTPIERCE, po_onEndCurrentAni_ViolentPierce);


function po_onAttack_ViolentPierce(CQqeBeG, CQJctPyK, CQkf9N9pkK, CQw1thZ)
{
	local CQZJ8qE2Vqq = CQqeBeG.getVar("speed").getFloat(0);
	local CQzsOInG = CQqeBeG.getTopCharacter();
	CQzsOInG = sq_GetCNRDObjectToCharacter(CQzsOInG);
	if(!CQzsOInG) 
	{
		if(CQqeBeG.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQqeBeG);
		return;
	}
	local CQOrzVduGg = CQqeBeG.getState();
	onAttack_AddEncroach_2(CQqeBeG, CQJctPyK, CQkf9N9pkK, CQw1thZ, CQqeBeG.getVar("encroach" + CQOrzVduGg.tostring()).getInt(0));	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQJctPyK, "character/demoniclancer/4_darklancer/encroach/ap_encroath.nut"))
	{
		CQzsOInG.getVar("ViolentPierceEncroach").setBool(0, true);
		local CQ8YZfX = CNSquirrelAppendage.sq_GetAppendage(CQJctPyK, "character/demoniclancer/4_darklancer/encroach/ap_encroath.nut")
		local CQWRQUwNs = CQ8YZfX.getTimer();					
		CQWRQUwNs.Reset();
		CQWRQUwNs.Start(10000,0);
	}
	
	switch(CQOrzVduGg)
	{
	case 10:
		if(!CQJctPyK.isObjectType(17)) break;
		if(!CQqeBeG.getVar("hit").getBool(0))
		{
			CQzsOInG.getVar("ViolentPierceDamager").push_obj_vector(CQJctPyK);
			CQqeBeG.getVar("hit").setBool(0, true);
			local CQV24aky1fT = sq_CreateDrawOnlyObject(CQqeBeG, "character/demoniclancer/effect/animation/violentpierce/spearhit/spearhitbbackbg_01.ani", 2, true);
			if(CQqeBeG.isMyControlObject())
				sq_flashScreen(CQqeBeG,0, 60, 240, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, 3);
		}
		if(CNSquirrelAppendage.sq_IsAppendAppendage(CQJctPyK, "character/demoniclancer/4_darklancer/violentpierce/ap_violentpierce.nut")) break;
		local CQYKEZ1Y = CNSquirrelAppendage.sq_AppendAppendage(CQJctPyK, CQqeBeG, SKILL_VIOLENTPIERCE, false, "character/demoniclancer/4_darklancer/violentpierce/ap_violentpierce.nut", true);				 
		if(CQYKEZ1Y) 
		{
			sq_HoldAndDelayDie(CQJctPyK, CQqeBeG, true, true, true, 200, 200, ENUM_DIRECTION_NEUTRAL , CQYKEZ1Y);
			sq_MoveToAppendageForce(CQJctPyK, CQqeBeG, CQqeBeG, 0, 0, CQJctPyK.getZPos() - 90, 20, true, CQYKEZ1Y);
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_VIOLENTPIERCE, po_onAttack_ViolentPierce);

