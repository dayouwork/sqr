
function checkExecutableSkill_AuraForceJavelin(CQBscHA)
{
	if (!CQBscHA) return false;
	local CQrqEbIIcHi = CQBscHA.sq_IsUseSkill(SKILL_AURAFORCEJAVELIN);
	
	if (CQrqEbIIcHi)
	{
		CQBscHA.sq_IntVectClear();
		CQBscHA.sq_IntVectPush(0);
		CQBscHA.sq_AddSetStatePacket(STATE_AURAFORCEJAVELIN, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_AuraForceJavelin(CQ5Hg59wM)
{
	if (!CQ5Hg59wM) return false;
	return true;
}

function onSetState_AuraForceJavelin(CQwaFxOTxZf, CQZrvtQL, CQzYBFjERw, CQORt3M)
{
	if(!CQwaFxOTxZf) return;
	local CQ829TA34 = CQwaFxOTxZf.sq_GetVectorData(CQzYBFjERw, 0);
	CQwaFxOTxZf.setSkillSubState(CQ829TA34);
	local CQWKPreGnmN = sq_GetSkillLevel(CQwaFxOTxZf, SKILL_AURAFORCEJAVELIN);
	CQwaFxOTxZf.getVar("MirageSub").setBool(0, true);

	CQwaFxOTxZf.getVar("DemonicLancerDamagers").clear_obj_vector();
	CQwaFxOTxZf.sq_StopMove();
	CQwaFxOTxZf.sq_ZStop();
	switch(CQ829TA34)
	{
	case 0:
		CQwaFxOTxZf.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_AURAFORCEJAVELIN][0]);
		CQwaFxOTxZf.sq_SetCurrentAttackInfo(ATK_9_PINPOINTSLASHATTACK);
		CQwaFxOTxZf.sq_SetCurrentAttackBonusRate(CQwaFxOTxZf.sq_GetBonusRateWithPassive(SKILL_AURAFORCEJAVELIN, STATE_AURAFORCEJAVELIN, 17,1.0));
		
		if(CQWKPreGnmN > 5)
			sq_SendMessage(CQwaFxOTxZf, 3, 1, 0);
		
		local exTime = CQwaFxOTxZf.sq_GetLevelData(SKILL_RISINGLANCER, 2, sq_GetSkillLevel(CQwaFxOTxZf, SKILL_RISINGLANCER));
		CQwaFxOTxZf.getVar("MirageInfo").clear_vector();
		CQwaFxOTxZf.getVar("MirageInfo").push_vector(CQwaFxOTxZf.sq_GetBonusRateWithPassive(SKILL_AURAFORCEJAVELIN, STATE_AURAFORCEJAVELIN, 17,1.0));
		CQwaFxOTxZf.getVar("MirageInfo").push_vector(CQwaFxOTxZf.sq_GetBonusRateWithPassive(SKILL_AURAFORCEJAVELIN, STATE_AURAFORCEJAVELIN, 0,1.0));
		CQwaFxOTxZf.getVar("MirageInfo").push_vector(CQwaFxOTxZf.sq_GetBonusRateWithPassive(SKILL_AURAFORCEJAVELIN, STATE_AURAFORCEJAVELIN, 1,1.0));
		CQwaFxOTxZf.getVar("MirageInfo").push_vector(CQwaFxOTxZf.sq_GetBonusRateWithPassive(SKILL_AURAFORCEJAVELIN, STATE_AURAFORCEJAVELIN, 2,1.0));
		CQwaFxOTxZf.getVar("MirageInfo").push_vector(CQwaFxOTxZf.sq_GetBonusRateWithPassive(SKILL_AURAFORCEJAVELIN, STATE_AURAFORCEJAVELIN, 3,1.0));
		CQwaFxOTxZf.getVar("MirageInfo").push_vector(CQwaFxOTxZf.sq_GetBonusRateWithPassive(SKILL_AURAFORCEJAVELIN, STATE_AURAFORCEJAVELIN, 4,1.0));
		CQwaFxOTxZf.getVar("MirageInfo").push_vector(CQwaFxOTxZf.sq_GetBonusRateWithPassive(SKILL_AURAFORCEJAVELIN, STATE_AURAFORCEJAVELIN, 5,1.0));
		CQwaFxOTxZf.getVar("MirageInfo").push_vector(CQwaFxOTxZf.sq_GetBonusRateWithPassive(SKILL_AURAFORCEJAVELIN, STATE_AURAFORCEJAVELIN, 6,1.0));
		CQwaFxOTxZf.getVar("MirageInfo").push_vector((CQwaFxOTxZf.sq_GetBonusRateWithPassive(SKILL_AURAFORCEJAVELIN, STATE_AURAFORCEJAVELIN, 7,1.0)*(1.0 + (CQWKPreGnmN > 2 ? 0.1:0.0))).tointeger());
		CQwaFxOTxZf.getVar("MirageInfo").push_vector(CQwaFxOTxZf.sq_GetLevelData(SKILL_AURAFORCEJAVELIN, 15, CQWKPreGnmN) + (CQWKPreGnmN > 8 ? exTime.tointeger():0));	
		CQwaFxOTxZf.getVar("MirageInfo").push_vector(CQwaFxOTxZf.sq_GetIntData(SKILL_AURAFORCEJAVELIN, 7));			
		
		break;
	case 1:
		CQwaFxOTxZf.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_AURAFORCEJAVELIN][1]);
		
		sq_AddDrawOnlyAniFromParent(CQwaFxOTxZf, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_main_c_eff01.ani", 0 , 0,0);
		local CQVI8A5U = CQwaFxOTxZf.getVar("DemonicLancerSpeedRate").getFloat(0);
		local CQYWOMHgTg = sq_AddDrawOnlyAniFromParent(CQwaFxOTxZf, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_main_b_back_lance.ani", 0 , -1,0);
		CQYWOMHgTg.getCurrentAnimation().setSpeedRate(CQVI8A5U);
		sq_moveWithParent(CQwaFxOTxZf, CQYWOMHgTg);
		local CQSvzju = sq_AddDrawOnlyAniFromParent(CQwaFxOTxZf, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_main_b_eff01.ani", 0 ,0 ,0);
		CQSvzju.getCurrentAnimation().setSpeedRate(CQVI8A5U);
		sq_moveWithParent(CQwaFxOTxZf, CQSvzju);
		
		if(!CQwaFxOTxZf.isMyControlObject()) break;
		sq_flashScreen(CQwaFxOTxZf,0, 680, 800, 178, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQwaFxOTxZf, 6, 60);
		break;
	case 2:
		CQwaFxOTxZf.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_AURAFORCEJAVELIN][2]);
		break;
	case 3:
		CQwaFxOTxZf.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_AURAFORCEJAVELIN][3]);
		break;
	}
	DemonicLancerSetStaticSpeed(CQwaFxOTxZf);
}

function onAttack_AuraForceJavelin(CQfgZQcu9, CQu3QO6vwfD, CQML4BJd, CQnOERmAcC)
{
	if(!CQfgZQcu9) return;
	CQfgZQcu9.getVar("DemonicLancerDamagers").push_obj_vector(CQu3QO6vwfD);
}

function onEndState_AuraForceJavelin(CQGtjmR, CQhbEaVx2)
{
	if(!CQGtjmR) return;
	if(CQhbEaVx2 != STATE_AURAFORCEJAVELIN && sq_GetSkillLevel(CQGtjmR, SKILL_AURAFORCEJAVELIN) > 5)
		sq_SendMessage(CQGtjmR, 3, 0, 0);
}

function onEndCurrentAni_AuraForceJavelin(CQqjhXIX)
{
	if(!CQqjhXIX) return;
	if(!CQqjhXIX.isMyControlObject()) return;
	local CQKkGdqIZT = CQqjhXIX.getSkillSubState();
	switch(CQKkGdqIZT)
	{
	case 3:
		CQqjhXIX.sq_AddSetStatePacket(0, STATE_PRIORITY_USER, false);
		break;
	default:
		CQqjhXIX.sq_IntVectClear();
		CQqjhXIX.sq_IntVectPush(CQKkGdqIZT + 1);
		CQqjhXIX.sq_AddSetStatePacket(STATE_AURAFORCEJAVELIN, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_AuraForceJavelin(CQk6nbgzUwI)
{
	if(!CQk6nbgzUwI) return;
	local CQaCMpD6 = CQk6nbgzUwI.getSkillSubState();
	switch(CQaCMpD6)
	{
	case 1:
		local CQ5SuLWK7j = sq_GetCurrentAnimation(CQk6nbgzUwI);
		local CQwid7l = CQ5SuLWK7j.getDelaySum(false);
		local CQZmAY3kN = CQk6nbgzUwI.sq_GetStateTimer();
		
		local CQzTdiG2xgr = sq_GetUniformVelocity(0, 180, CQZmAY3kN, CQwid7l);
		sq_setCurrentAxisPos(CQk6nbgzUwI, 2, CQzTdiG2xgr);
		break;
	case 3:
		local CQ5SuLWK7j = sq_GetCurrentAnimation(CQk6nbgzUwI);
		local CQwid7l = CQ5SuLWK7j.getDelaySum(0, 0);
		local CQZmAY3kN = CQk6nbgzUwI.sq_GetStateTimer();
		
		local CQzTdiG2xgr = sq_GetUniformVelocity(180, 0, CQZmAY3kN, CQwid7l);
		sq_setCurrentAxisPos(CQk6nbgzUwI, 2, CQzTdiG2xgr);
		break;
	}
}

function onKeyFrameFlag_AuraForceJavelin(CQYq6NnubCx, CQSlsgdY)
{
	if (!CQYq6NnubCx) return false;
	local CQf8kqXBkr = sq_GetSkillLevel(CQYq6NnubCx, SKILL_AURAFORCEJAVELIN);
	local CQuNaIw = CQYq6NnubCx.getSkillSubState();
	
	local CQMGkCjW8 = CQYq6NnubCx.getVar("DemonicLancerSpeedRate").getFloat(0);
	switch(CQuNaIw)
	{
	case 0:
		switch(CQSlsgdY)
		{
		case 400:
			if(CQYq6NnubCx.isMyControlObject())	sq_flashScreen(CQYq6NnubCx,600, 840, 0, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			break;
		case 401:
			sq_AddDrawOnlyAniFromParent(CQYq6NnubCx, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_main_a_add04.ani", 0 ,0 ,0).getCurrentAnimation().setSpeedRate(CQMGkCjW8);
			sq_AddDrawOnlyAniFromParent(CQYq6NnubCx, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_main_a_eff04.ani", 0 ,0 ,0).getCurrentAnimation().setSpeedRate(CQMGkCjW8);
			sq_AddDrawOnlyAniFromParent(CQYq6NnubCx, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_main_a_back_eff02.ani", 0 , -1,0).getCurrentAnimation().setSpeedRate(CQMGkCjW8);
			break;
		case 402:
			
			break;
		case 406:
			CQYq6NnubCx.sq_PlaySound("DL_AURAFORCEJAVELIN_01");
			break;
		case 409:
			if(CQYq6NnubCx.isMyControlObject())	sq_SetMyShake(CQYq6NnubCx, 4, 60);
			break;
		case 424:
			if(CQYq6NnubCx.isMyControlObject())	sq_flashScreen(CQYq6NnubCx,0, 780, 0, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			break;
		case 1:
		case 2:
		case 3:
		case 4:
		case 5:
		case 6:
		case 7:
			if(CQYq6NnubCx.isMyControlObject())
			{
				CQYq6NnubCx.sq_StartWrite();
				CQYq6NnubCx.sq_WriteDword(SKILL_AURAFORCEJAVELIN);
				CQYq6NnubCx.sq_WriteDword(1);	
				CQYq6NnubCx.sq_WriteDword(CQSlsgdY);	
				CQYq6NnubCx.sq_WriteDword(CQYq6NnubCx.sq_GetBonusRateWithPassive(SKILL_AURAFORCEJAVELIN, STATE_AURAFORCEJAVELIN, CQSlsgdY - 1,1.0));
				CQYq6NnubCx.sq_WriteFloat(CQYq6NnubCx.getVar("DemonicLancerSpeedRate").getFloat(0)); 	
				CQYq6NnubCx.sq_SendCreatePassiveObjectPacket(24384, 0, 0, 0, 0);
			}
			break;
		}
		break;
	case 2:
		switch(CQSlsgdY)
		{
		case 400:
			sq_AddDrawOnlyAniFromParent(CQYq6NnubCx, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_main_d_eff02.ani", 0 ,0 ,0).getCurrentAnimation().setSpeedRate(CQMGkCjW8);
			break;
		case 8:
			local CQnEJf18QQ8 = sq_AddDrawOnlyAniFromParent(CQYq6NnubCx, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_shot_eff01.ani", 50,0 ,60);
			CQnEJf18QQ8.setCustomRotate(true, sq_ToRadian(-40.0));
			CQnEJf18QQ8.getCurrentAnimation().setSpeedRate(CQMGkCjW8);
			
			CQnEJf18QQ8 = sq_AddDrawOnlyAniFromParent(CQYq6NnubCx, "passiveobject/changqing_751675335_new/demoniclancer/animation/auraforcejavelin/auraforcejavelin_shot01_eff01.ani", 50,0 ,60);
			CQnEJf18QQ8.setCustomRotate(true, sq_ToRadian(-40.0));
			
			if(CQYq6NnubCx.isMyControlObject())		
			{
				local CQGwmnSX = 0.2*(CQYq6NnubCx.sq_GetLevelData(SKILL_RISINGLANCER, 1, sq_GetSkillLevel(CQYq6NnubCx, SKILL_RISINGLANCER)));
				CQYq6NnubCx.sq_StartWrite();
				CQYq6NnubCx.sq_WriteDword(SKILL_AURAFORCEJAVELIN);
				CQYq6NnubCx.sq_WriteDword(2);	
				CQYq6NnubCx.sq_WriteDword((CQYq6NnubCx.sq_GetBonusRateWithPassive(SKILL_AURAFORCEJAVELIN, STATE_AURAFORCEJAVELIN, 7,1.0)*(1.0 + (CQf8kqXBkr > 2 ? 0.1:0.0))).tointeger());
				CQYq6NnubCx.sq_WriteDword(CQYq6NnubCx.sq_GetLevelData(SKILL_AURAFORCEJAVELIN, 15, CQf8kqXBkr) + (CQf8kqXBkr > 8 ? CQGwmnSX.tointeger():0));	
				CQYq6NnubCx.sq_WriteDword(CQYq6NnubCx.sq_GetIntData(SKILL_AURAFORCEJAVELIN, 7));	
				CQYq6NnubCx.sq_SendCreatePassiveObjectPacket(24384, 0, 320, 2, -CQYq6NnubCx.getZPos());
			}
			break;
		}
		break;
	}
	
	return true;
}

function onProcCon_AuraForceJavelin(CQ3e1Errcj)
{
	if(!CQ3e1Errcj) return;
	
	ForceUse_DemonicLancerMirage(CQ3e1Errcj);	
}


function po_setCustomData_AuraForceJavelin(CQqciZTla, CQKfR8J5RGv)
{
	local CQT1Dvis = CQKfR8J5RGv.readDword();			
	if(CQT1Dvis == 0)
	{
		local CQsJRoYqLu = CQKfR8J5RGv.readDword();		
		local CQ6sSJ7 = CQKfR8J5RGv.readDword();			
		
		CQqciZTla.getVar().push_vector(CQKfR8J5RGv.readDword());	
		CQqciZTla.getVar().push_vector(CQKfR8J5RGv.readDword());	
		CQqciZTla.getVar().push_vector(CQKfR8J5RGv.readDword());	
		CQqciZTla.getVar().push_vector(CQKfR8J5RGv.readDword());	
		CQqciZTla.getVar().push_vector(CQKfR8J5RGv.readDword());	
		CQqciZTla.getVar().push_vector(CQKfR8J5RGv.readDword());	
		CQqciZTla.getVar().push_vector(CQKfR8J5RGv.readDword());	
		CQqciZTla.getVar().push_vector(CQKfR8J5RGv.readDword());	
		CQqciZTla.getVar().push_vector(CQKfR8J5RGv.readDword());	
		CQqciZTla.getVar().push_vector(CQKfR8J5RGv.readDword());	
		CQqciZTla.getVar().push_vector(CQKfR8J5RGv.readDword());	
		
		local CQerY6KJA = CQKfR8J5RGv.readFloat();			
		CQqciZTla.getVar().setFloat(0, CQerY6KJA);				
		if(CQqciZTla.isMyControlObject())
		{
			local CQXYVcop6tf = sq_GetGlobalIntVector();
			sq_IntVectorClear(CQXYVcop6tf);
			sq_IntVectorPush(CQXYVcop6tf, CQ6sSJ7);
			CQqciZTla.addSetStatePacket(10 + CQsJRoYqLu, CQXYVcop6tf, STATE_PRIORITY_AUTO, false, "");
		}
	}
	else if(CQT1Dvis == 1)
	{
		local CQxRWygn = CQKfR8J5RGv.readDword();		
		
		local CQP28GB1Bz = sq_GetCustomAttackInfo(CQqciZTla, 17 + CQxRWygn);
		sq_SetCurrentAttackBonusRate(CQP28GB1Bz, CQKfR8J5RGv.readDword());
		sq_SetCurrentAttackInfo(CQqciZTla, CQP28GB1Bz);
		
		CQqciZTla.getVar().setFloat(0, CQKfR8J5RGv.readFloat());				
		
		if(CQqciZTla.isMyControlObject())
			CQqciZTla.addSetStatePacket(20 + CQxRWygn, null, STATE_PRIORITY_AUTO, false, "");
		
	}
	else if(CQT1Dvis == 2)
    {
		local CQP28GB1Bz = sq_GetCustomAttackInfo(CQqciZTla, 17);
		sq_SetCurrentAttackBonusRate(CQP28GB1Bz, CQKfR8J5RGv.readDword());
		sq_SetCurrentAttackInfo(CQqciZTla, CQP28GB1Bz);
		CQqciZTla.getVar().push_vector(CQKfR8J5RGv.readDword());	
		CQqciZTla.getVar().push_vector(CQKfR8J5RGv.readDword());	
		
		if(CQqciZTla.isMyControlObject())
			CQqciZTla.addSetStatePacket(30, null, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_AURAFORCEJAVELIN, po_setCustomData_AuraForceJavelin);


function po_setState_AuraForceJavelin(CQtO7lQyH, CQBtIWhffTN, CQvblSNB)
{
	local CQDhK1tt2K = CQtO7lQyH.getTopCharacter();
	if(!CQDhK1tt2K) 
	{
		if(CQtO7lQyH.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQtO7lQyH);
		return;
	}
    switch(CQBtIWhffTN)
    {
    case 21:
    case 22:
    case 23:
    case 24:
    case 25:
    case 26:
    case 27:
		local CQR4qkz = "passiveobject/changqing_751675335_new/demoniclancer/animation/auraforcejavelin/";
		local CQiZ3w48Z = {
			[21] = "auraforcejavelin_illusion_a_eff02.ani",
			[22] = "auraforcejavelin_illusion_b_eff02.ani",
			[23] = "auraforcejavelin_illusion_c_eff02.ani",
			[24] = "auraforcejavelin_illusion_d_eff02.ani",
			[25] = "auraforcejavelin_illusion_e_eff02.ani",
			[26] = "auraforcejavelin_illusion_f_eff02.ani",
			[27] = "auraforcejavelin_illusion_g_eff02.ani"
		};
		local CQ1XpPGOjGD = CQR4qkz + CQiZ3w48Z[CQBtIWhffTN];
		
		local CQUAhNue = sq_GetCustomAni(CQDhK1tt2K, ANI_9_AURAFORCEJAVELIN_ILLUSION_A_BODY + CQBtIWhffTN - 21);
		CQUAhNue.setSpeedRate(CQtO7lQyH.getVar().getFloat(0));
		CQtO7lQyH.setCurrentAnimation(CQUAhNue);
		sq_Rewind(CQUAhNue);
		
		local CQHuogcl7u = sq_AddDrawOnlyAniFromParent(CQtO7lQyH, CQ1XpPGOjGD, 0 , -1,0);
		CQHuogcl7u.getCurrentAnimation().setSpeedRate(CQtO7lQyH.getVar().getFloat(0));
		sq_moveWithParent(CQtO7lQyH, CQHuogcl7u);
		CQtO7lQyH.getVar("pos").push_vector(CQtO7lQyH.getXPos());
		CQtO7lQyH.getVar("pos").push_vector(sq_GetDistancePos(CQtO7lQyH.getXPos(), CQtO7lQyH.getDirection(), 150));
        break;
    case 30:	
        local CQUAhNue = CQtO7lQyH.getCustomAnimation(24);
		local CQQkFsaaFd2 = CQtO7lQyH.getVar().get_vector(1) / 100.0;
		CQUAhNue.setImageRateFromOriginal(CQQkFsaaFd2, CQQkFsaaFd2);
		CQUAhNue.setAutoLayerWorkAnimationAddSizeRate(CQQkFsaaFd2);
		sq_SetAttackBoundingBoxSizeRate(CQUAhNue, CQQkFsaaFd2, CQQkFsaaFd2, CQQkFsaaFd2);
		CQtO7lQyH.setCurrentAnimation(CQUAhNue);
		
		sq_CreateDrawOnlyObject(CQtO7lQyH, "passiveobject/changqing_751675335_new/demoniclancer/animation/auraforcejavelin/auraforcejavelin_last_floor_eff05.ani", 2, true);
		sq_CreateDrawOnlyObject(CQtO7lQyH, "passiveobject/changqing_751675335_new/demoniclancer/animation/auraforcejavelin/auraforcejavelin_last_floor_eff06.ani", 2, true);
        break;
    case 10:
		DemonicLancerPassiveObjectSetAlpha(CQtO7lQyH, CQvblSNB, CQDhK1tt2K, ANI_9_AURAFORCEJAVELIN_MAIN_A_BODY + 75);
		local CQL6bCUq = sq_GetCustomAttackInfo(CQtO7lQyH, 30);
		sq_SetCurrentAttackBonusRate(CQL6bCUq, CQtO7lQyH.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQtO7lQyH, CQL6bCUq);
		sq_SetAnimationCurrentTimeByFrame(CQtO7lQyH.getCurrentAnimation(), sq_GetVectorData(CQvblSNB, 0), true);
		
		for(local CQlCNff4aC = 0; CQlCNff4aC < CQDhK1tt2K.getVar("DemonicLancerDamagers").get_obj_vector_size(); CQlCNff4aC++)
		{
			local CQIDtnC = CQDhK1tt2K.getVar("DemonicLancerDamagers").get_obj_vector(CQlCNff4aC);
			CQIDtnC = sq_GetCNRDObjectToCollisionObject(CQIDtnC);
			if(!CQIDtnC) continue;
			sq_AddHitObject(CQtO7lQyH, CQIDtnC);
			CQDhK1tt2K.getVar("DemonicLancerDamagers").remove_obj_vector(CQIDtnC);
		}
        break;
    case 11:
		DemonicLancerPassiveObjectSetAlpha(CQtO7lQyH, CQvblSNB, CQDhK1tt2K, ANI_9_AURAFORCEJAVELIN_MAIN_B_BODY + 75);
		sq_AddDrawOnlyAniFromParent(CQtO7lQyH, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_main_c_eff01.ani", 0 , 0,0);
		local CQ6o9Esor = CQtO7lQyH.getVar().getFloat(0);
		local CQeqPZkhKZ = sq_AddDrawOnlyAniFromParent(CQtO7lQyH, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_main_b_back_lance.ani", 0 , -1,0);
		CQeqPZkhKZ.getCurrentAnimation().setSpeedRate(CQ6o9Esor);
		sq_moveWithParent(CQtO7lQyH, CQeqPZkhKZ);
		local CQXl981 = sq_AddDrawOnlyAniFromParent(CQtO7lQyH, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_main_b_eff01.ani", 0 ,0 ,0);
		CQXl981.getCurrentAnimation().setSpeedRate(CQ6o9Esor);
		sq_moveWithParent(CQtO7lQyH, CQXl981);
        break;
    case 12:
		DemonicLancerPassiveObjectSetAlpha(CQtO7lQyH, CQvblSNB, CQDhK1tt2K, ANI_9_AURAFORCEJAVELIN_MAIN_D_BODY + 75);
		
        break;
    case 13:
		DemonicLancerPassiveObjectSetAlpha(CQtO7lQyH, CQvblSNB, CQDhK1tt2K, ANI_9_AURAFORCEJAVELIN_MAIN_G_BODY + 75);
		
        break;
    case 14:
		sq_AddDrawOnlyAniFromParent(CQtO7lQyH, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 40);
		if(CQtO7lQyH.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQtO7lQyH);		
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_AURAFORCEJAVELIN, po_setState_AuraForceJavelin);


function po_onEndCurrentAni_AuraForceJavelin(CQx8PvDiP)
{
    local CQPBziWb5Jr = CQx8PvDiP.getState();
    switch(CQPBziWb5Jr)
    {
    case 10:
    case 11:
    case 12:
    case 13:
        if(CQx8PvDiP.isMyControlObject())
            CQx8PvDiP.addSetStatePacket(CQPBziWb5Jr + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    default:
        if(CQx8PvDiP.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQx8PvDiP);
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_AURAFORCEJAVELIN, po_onEndCurrentAni_AuraForceJavelin);


function po_procAppend_AuraForceJavelin(CQ9FZJlf)
{
    local CQtpw63SVo = CQ9FZJlf.getState();
    switch(CQtpw63SVo)
    {
    case 21:
    case 22:
    case 23:
    case 24:
    case 25:
    case 26:
    case 27:
		local CQBQ5xo = CQ9FZJlf.getVar("pos").get_vector(0);
		local CQvzEyvcG = CQ9FZJlf.getVar("pos").get_vector(1);
		local CQD9jG8Cdux = CQ9FZJlf.getCurrentAnimation();
		local CQRdE3LO = CQD9jG8Cdux.getCurrentTime();
		local CQiMjlpe1d = CQD9jG8Cdux.getDelaySum(0, 2);
		local CQ1HHWn = sq_GetUniformVelocity(CQBQ5xo, CQvzEyvcG, CQRdE3LO, CQiMjlpe1d);
		sq_setCurrentAxisPos(CQ9FZJlf, 0, CQ1HHWn);
        break;
    case 10:
		local CQD9jG8Cdux = CQ9FZJlf.getCurrentAnimation();
		local CQErM1Pahz8 = CQD9jG8Cdux.GetCurrentFrameIndex();
		
        break;
    case 11:
		local CQD9jG8Cdux = CQ9FZJlf.getCurrentAnimation();
		local CQQRfwj = CQD9jG8Cdux.getDelaySum(false);
		local CQL2SPMHm = CQD9jG8Cdux.getCurrentTime();
		local CQlKdBAmBEv = sq_GetUniformVelocity(0, 180, CQL2SPMHm, CQQRfwj);
		sq_setCurrentAxisPos(CQ9FZJlf, 2, CQlKdBAmBEv);
        break;
    case 13:
		local CQD9jG8Cdux = CQ9FZJlf.getCurrentAnimation();
		local CQQRfwj = CQD9jG8Cdux.getDelaySum(false);
		local CQL2SPMHm = CQD9jG8Cdux.getCurrentTime();
		local CQlKdBAmBEv = sq_GetUniformVelocity(180, 0, CQL2SPMHm, CQQRfwj);
		sq_setCurrentAxisPos(CQ9FZJlf, 2, CQlKdBAmBEv);
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_AURAFORCEJAVELIN, po_procAppend_AuraForceJavelin);


function po_onKeyFrameFlag_AuraForceJavelin(CQc36dYNJRf, CQALsn7S)
{
	local CQdOTEsWOB = CQc36dYNJRf.getVar().getFloat(0);
	local CQytsLm = CQc36dYNJRf.getState();
	switch(CQytsLm)
	{
	case 30:
		switch(CQALsn7S)
		{
		case 400:
			if(CQc36dYNJRf.isMyControlObject()) sq_SetMyShake(CQc36dYNJRf, 20, 100);
			break;
		case 401:
			if(CQc36dYNJRf.isMyControlObject()) sq_SetMyShake(CQc36dYNJRf, 6, 100);
			break;
		case 402:
			if(CQc36dYNJRf.isMyControlObject()) sq_SetMyShake(CQc36dYNJRf, 2, 100);
			break;
		case 403:
			if(CQc36dYNJRf.isMyControlObject()) sq_SetMyShake(CQc36dYNJRf, 1, 100);
			break;
		}
		break;
    case 21:
    case 22:
    case 23:
    case 24:
    case 25:
    case 26:
    case 27:
		if(CQc36dYNJRf.isMyControlObject()) sq_SetMyShake(CQc36dYNJRf, 2, 60);
		break;
	case 10:
		switch(CQALsn7S)
		{
		case 400:
			if(CQc36dYNJRf.isMyControlObject())	sq_flashScreen(CQc36dYNJRf,600, 840, 0, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			break;
		case 401:
			sq_AddDrawOnlyAniFromParent(CQc36dYNJRf, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_main_a_add04.ani", 0 ,0 ,0).getCurrentAnimation().setSpeedRate(CQdOTEsWOB);
			sq_AddDrawOnlyAniFromParent(CQc36dYNJRf, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_main_a_eff04.ani", 0 ,0 ,0).getCurrentAnimation().setSpeedRate(CQdOTEsWOB);
			sq_AddDrawOnlyAniFromParent(CQc36dYNJRf, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_main_a_back_eff02.ani", 0 , -1,0).getCurrentAnimation().setSpeedRate(CQdOTEsWOB);
			break;
		case 406:
			CQc36dYNJRf.sq_PlaySound("DL_AURAFORCEJAVELIN_01");
			break;
		case 409:
			if(CQc36dYNJRf.isMyControlObject())	sq_SetMyShake(CQc36dYNJRf, 4, 60);
			break;
		case 424:
			if(CQc36dYNJRf.isMyControlObject())	sq_flashScreen(CQc36dYNJRf,0, 780, 0, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			break;
		case 1:
		case 2:
		case 3:
		case 4:
		case 5:
		case 6:
		case 7:
			if(CQc36dYNJRf.isMyControlObject())
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(SKILL_AURAFORCEJAVELIN);
				sq_BinaryWriteDword(1);	
				sq_BinaryWriteDword(CQALsn7S);	
				sq_BinaryWriteDword(CQc36dYNJRf.getVar().get_vector(CQALsn7S));
				sq_BinaryWriteFloat(CQc36dYNJRf.getVar().getFloat(0)); 	
				sq_SendCreatePassiveObjectPacket(CQc36dYNJRf, 24384, 0, 0, 0, 0, CQc36dYNJRf.getDirection());
			}
			break;
		}
		break;
	case 12:
		switch(CQALsn7S)
		{
		case 400:
			sq_AddDrawOnlyAniFromParent(CQc36dYNJRf, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_main_d_eff02.ani", 0 ,0 ,0).getCurrentAnimation().setSpeedRate(CQdOTEsWOB);
			break;
		case 8:
			local CQNnk8RCu = sq_AddDrawOnlyAniFromParent(CQc36dYNJRf, "character/demoniclancer/effect/animation/auraforcejavelin/auraforcejavelin_shot_eff01.ani", 50,0 ,60);
			CQNnk8RCu.setCustomRotate(true, sq_ToRadian(-40.0));
			CQNnk8RCu.getCurrentAnimation().setSpeedRate(CQdOTEsWOB);
			
			CQNnk8RCu = sq_AddDrawOnlyAniFromParent(CQc36dYNJRf, "passiveobject/changqing_751675335_new/demoniclancer/animation/auraforcejavelin/auraforcejavelin_shot01_eff01.ani", 50,0 ,60);
			CQNnk8RCu.setCustomRotate(true, sq_ToRadian(-40.0));
			
			if(CQc36dYNJRf.isMyControlObject())		
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(SKILL_AURAFORCEJAVELIN);
				sq_BinaryWriteDword(2);	
				sq_BinaryWriteDword(CQc36dYNJRf.getVar().get_vector(8));
				sq_BinaryWriteDword(CQc36dYNJRf.getVar().get_vector(9));	
				sq_BinaryWriteDword(CQc36dYNJRf.getVar().get_vector(10));	
				sq_SendCreatePassiveObjectPacket(CQc36dYNJRf, 24384, 0, 320, 2, -CQc36dYNJRf.getZPos(), CQc36dYNJRf.getDirection());
			}
			break;
		}
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_AURAFORCEJAVELIN,po_onKeyFrameFlag_AuraForceJavelin);


function po_onAttack_AuraForceJavelin(CQMOoG4d7G, CQhmYnGe9, CQwbOFcZ, CQSQSrPL)
{
	local CQxJxgMa = CQMOoG4d7G.getState();
    switch(CQxJxgMa)
    {
    case 30:
		if(!CQhmYnGe9.isObjectType(17) || CQSQSrPL) return 0;
		if(sq_IsHoldable(CQMOoG4d7G,CQhmYnGe9))
		{
			local CQPsZqSqjq = CNSquirrelAppendage.sq_AppendAppendage(CQhmYnGe9, CQMOoG4d7G, SKILL_AURAFORCEJAVELIN, false, "character/demoniclancer/2_vanguard/auraforcejavelin/ap_auraforcejavelin.nut", true);				 
			if(CQPsZqSqjq) 
			{
				sq_HoldAndDelayDie(CQhmYnGe9, CQMOoG4d7G, true, true, true, 150, 150, ENUM_DIRECTION_NEUTRAL , CQPsZqSqjq);
				CQhmYnGe9.setCurrentDirection(sq_GetOppositeDirection(CQMOoG4d7G.getDirection()));
				CQPsZqSqjq.getAppendageInfo().setValidTime(CQMOoG4d7G.getVar().get_vector(0));
				
				local CQ9rwsr = CQhmYnGe9.getCurrentAnimation() ? sq_GetHeightObject(CQhmYnGe9)/2:20;
				local CQvY5C6J73p = sq_AddDrawOnlyAniFromParent(CQhmYnGe9, "character/demoniclancer/effect/animation/auraforcejavelin/holding_b_loop.ani", 0 ,0 ,CQ9rwsr);
				sq_moveWithParent(CQhmYnGe9, CQvY5C6J73p);
				destroyObjectByVar(CQPsZqSqjq, "Pool");
				CQPsZqSqjq.getVar("Pool").push_obj_vector(CQvY5C6J73p);
			}
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(STATE_AURAFORCEJAVELIN, po_onAttack_AuraForceJavelin);
