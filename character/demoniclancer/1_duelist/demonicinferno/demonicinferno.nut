
function checkExecutableSkill_DemonicInferno(CQL4YaXcggI)
{
	if (!CQL4YaXcggI) return false;
	local CQlZAXa7 = CQL4YaXcggI.sq_IsUseSkill(SKILL_DEMONICINFERNO);
	
	if (CQlZAXa7)
	{
		CQL4YaXcggI.sq_IntVectClear();
		CQL4YaXcggI.sq_IntVectPush(0);
		CQL4YaXcggI.sq_AddSetStatePacket(STATE_DEMONICINFERNO, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DemonicInferno(CQIPcdjZ4B)
{
	if (!CQIPcdjZ4B) return false;
	return true;
}

function onEndState_DemonicInferno(CQ7yCbM, CQrnrpATA)
{
	if(!CQ7yCbM) return;
	if(CQrnrpATA != STATE_DEMONICINFERNO && CQ7yCbM.isMyControlObject())
	{
		local CQCj7LeLTCe = CQ7yCbM.getVar("flashobj").getObject(0);
		if(CQCj7LeLTCe)
		{
			local CQc5s7ka = sq_GetCNRDObjectToFlashScreen(CQCj7LeLTCe);
			if(CQc5s7ka)
				CQc5s7ka.fadeOut();
		}
		local CQA6TY1q9I = CQ7yCbM.getVar("flashobj").getObject(1);
		if(CQA6TY1q9I) CQA6TY1q9I.setValid(false);
	}
}

function onSetState_DemonicInferno(CQdCKii, CQySTHYHH, CQNiK57oYEz, CQbqmzKg)
{
	if(!CQdCKii) return;
	local CQDl2toM3j = CQdCKii.sq_GetVectorData(CQNiK57oYEz, 0);
	CQdCKii.setSkillSubState(CQDl2toM3j);
	local CQ18oFvD = sq_GetSkillLevel(CQdCKii, SKILL_DEMONICINFERNO);
	
	CQdCKii.sq_StopMove();
	switch(CQDl2toM3j)
	{
	case 0:
		CQdCKii.sq_PlaySound("DL_DEMONIC_INFERNO_CAST");
		
		CQdCKii.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICINFERNO][0]);
		sq_CreateDrawOnlyObject(CQdCKii, "character/demoniclancer/effect/animation/demonicinferno/00_ready/direadyfloor_floor_a.ani", 2, true);
		break;
	case 1:
		CQdCKii.sq_PlaySound("R_DL_DEMONIC_INFERNO");
		CQdCKii.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICINFERNO][1]);
		CQdCKii.sq_SetCurrentAttackInfo(ATK_9_DEMONICINFERNOATK);
		CQdCKii.sq_SetCurrentAttackBonusRate(CQdCKii.sq_GetBonusRateWithPassive(SKILL_DEMONICINFERNO, STATE_DEMONICINFERNO, 0,1.0));
		
		break;
	case 2:
		CQdCKii.sq_PlaySound("R_DL_DEMONIC_INFERNO");
		CQdCKii.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICINFERNO][2]);
		CQdCKii.sq_SetCurrentAttackInfo(ATK_9_DEMONICINFERNOATK);
		CQdCKii.sq_SetCurrentAttackBonusRate(CQdCKii.sq_GetBonusRateWithPassive(SKILL_DEMONICINFERNO, STATE_DEMONICINFERNO, 0,1.0));
		break;
	case 3:
		CQdCKii.sq_PlaySound("R_DL_DEMONIC_INFERNO");
		CQdCKii.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICINFERNO][3]);
		CQdCKii.sq_SetCurrentAttackInfo(ATK_9_DEMONICINFERNOATK);
		CQdCKii.sq_SetCurrentAttackBonusRate(CQdCKii.sq_GetBonusRateWithPassive(SKILL_DEMONICINFERNO, STATE_DEMONICINFERNO, 0,1.0));
		break;
	case 4:
		CQdCKii.sq_PlaySound("R_DL_DEMONIC_INFERNO");
		CQdCKii.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICINFERNO][4]);
		CQdCKii.sq_SetCurrentAttackInfo(ATK_9_DEMONICINFERNOATK);
		CQdCKii.sq_SetCurrentAttackBonusRate(CQdCKii.sq_GetBonusRateWithPassive(SKILL_DEMONICINFERNO, STATE_DEMONICINFERNO, 0,1.0));
		break;
	case 5:
		CQdCKii.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICINFERNO][5]);
		CQdCKii.sq_SetCurrentAttackInfo(ATK_9_DEMONICINFERNOFINISH);
		CQdCKii.sq_SetCurrentAttackBonusRate(CQdCKii.sq_GetBonusRateWithPassive(SKILL_DEMONICINFERNO, STATE_DEMONICINFERNO, 0,1.0));
		break;
	}
	CQdCKii.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DemonicInferno(CQUBg2VvZM)
{
	if(!CQUBg2VvZM) return;
	if(!CQUBg2VvZM.isMyControlObject()) return;
	local CQHFDTI = CQUBg2VvZM.getSkillSubState();
	switch(CQHFDTI)
	{
	case 5:
		CQUBg2VvZM.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQUBg2VvZM.sq_IntVectClear();
		CQUBg2VvZM.sq_IntVectPush(CQHFDTI + 1);
		CQUBg2VvZM.sq_AddSetStatePacket(STATE_DEMONICINFERNO, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_DemonicInferno(CQjpRrqVS, CQEQDAgW7Bn)
{
	if (!CQjpRrqVS) return false;
	local CQ4zvMNx = sq_GetSkillLevel(CQjpRrqVS, SKILL_DEMONICINFERNO);
	local CQQ9BhP7Nt = CQjpRrqVS.getSkillSubState();
	switch(CQEQDAgW7Bn)
	{
	case 400:
		if(CQQ9BhP7Nt != 5) break;
		
		if(!CQjpRrqVS.isMyControlObject()) break;
		sq_flashScreen(CQjpRrqVS,0, 60, 60, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, 6);
		sq_SetMyShake(CQjpRrqVS, 7, 80);
		return true;
	case 403:
		if(CQQ9BhP7Nt == 1)
			sq_CreateDrawOnlyObject(CQjpRrqVS, "character/demoniclancer/effect/animation/demonicinferno/01/diatkafloor_eff_19.ani", 2, true);
		if(CQjpRrqVS.isMyControlObject())	sq_SetMyShake(CQjpRrqVS, 8, 120);
		return true;
	case 401:
		sq_CreateDrawOnlyObject(CQjpRrqVS, "character/demoniclancer/effect/animation/demonicinferno/02/diatkbfloor_a.ani", 2, true);
		if(CQjpRrqVS.isMyControlObject())	sq_SetMyShake(CQjpRrqVS, 8, 140);
		return true;
	case 410:
		if(!CQjpRrqVS.isMyControlObject()) break;
		sq_SetMyShake(CQjpRrqVS, 1, 480);
		local CQLNWQz = CQjpRrqVS.getVar("flashobj");
		local CQlG8O4wJ = sq_flashScreen(CQjpRrqVS,80,10000,240,250, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		CQLNWQz.setObject(0,CQlG8O4wJ);
		
		local CQIEOVG6RIh = sq_CreateDrawOnlyObject(CQjpRrqVS, "character/demoniclancer/effect/animation/demonicinferno/dibackground_00.ani", 2, true);
		CQLNWQz.setObject(1,CQIEOVG6RIh);
		return true;
	case 406:
		if(!CQjpRrqVS.isMyControlObject()) break;
		sq_flashScreen(CQjpRrqVS,0, 40, 160, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, 6);	
		sq_SetMyShake(CQjpRrqVS, 7, 192);
		return true;
	case 402:
		if(CQQ9BhP7Nt == 3)
			sq_CreateDrawOnlyObject(CQjpRrqVS, "character/demoniclancer/effect/animation/demonicinferno/03/diatkcfloor_a.ani", 2, true);
		if(!CQjpRrqVS.isMyControlObject()) break;
		if(CQQ9BhP7Nt == 0)	
		{
			sq_flashScreen(CQjpRrqVS,300, 0, 0, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		}
		else if(CQQ9BhP7Nt == 3)
		{
			sq_flashScreen(CQjpRrqVS,0, 40, 80, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQjpRrqVS, 9, 120);
		}
		else if(CQQ9BhP7Nt == 5)
		{
			sq_SetMyShake(CQjpRrqVS, 1, 560);
		}
		return true;
	case 300:
		CQjpRrqVS.sq_PlaySound("DL_DEMONIC_INFERNO_FIN");
		if(!CQjpRrqVS.isMyControlObject()) break;
		sq_flashScreen(CQjpRrqVS,0, 0, 240, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, 6);
		sq_SetMyShake(CQjpRrqVS, 15, 600);
		
		if(!CQjpRrqVS.isMyControlObject()) break;
		local CQLNWQz = CQjpRrqVS.getVar("flashobj");
		local CQrxOmxE4T = CQjpRrqVS.getVar("flashobj").getObject(1);
		if(CQrxOmxE4T) CQrxOmxE4T.setValid(false);
		local CQIEOVG6RIh = sq_CreateDrawOnlyObject(CQjpRrqVS, "character/demoniclancer/effect/animation/demonicinferno/dibackgroundfinish_05.ani", 2, true);
		CQLNWQz.setObject(1,CQIEOVG6RIh);
		
		CQjpRrqVS.sq_StartWrite();
		CQjpRrqVS.sq_WriteDword(SKILL_DEMONICINFERNO);
		CQjpRrqVS.sq_WriteDword(CQjpRrqVS.sq_GetBonusRateWithPassive(SKILL_DEMONICINFERNO, STATE_DEMONICINFERNO, 1,1.0));
		CQjpRrqVS.sq_WriteDword(CQjpRrqVS.sq_GetIntData(SKILL_DEMONICINFERNO, 34));	
		CQjpRrqVS.sq_SendCreatePassiveObjectPacket(24384, 0, 0, 0, 0);
		break;
	case 350:
		CQjpRrqVS.sq_PlaySound("DEMONIC_INFERNO_05");
		break;
	}
	return true;
}

function getScrollBasisPos_DemonicInferno(CQcRLXE3X)
{
	if (!CQcRLXE3X) return false;
	if (!CQcRLXE3X.isMyControlObject()) return false;
	local CQA2QdUGkj2 = CQcRLXE3X.getSkillSubState();
	local CQdK4bfU = CQcRLXE3X.sq_GetCurrentAni();
	local CQyIEpCg8M = sq_GetCurrentTime(CQdK4bfU);
	local CQNWhKs = CQdK4bfU.getDelaySum(false);
	local CQbvG7muG = CQcRLXE3X.getXPos();
	local CQoghY1vcBH = sq_GetDistancePos(CQbvG7muG, CQcRLXE3X.getDirection(), 350);
	local CQ23GuSdsc = CQcRLXE3X.getYPos();
	if(CQA2QdUGkj2 == 1)
	{
		local CQmLbHr = sq_GetUniformVelocity(CQbvG7muG, CQoghY1vcBH, CQyIEpCg8M, 300);
		CQcRLXE3X.sq_SetCameraScrollPosition(CQmLbHr, CQ23GuSdsc, 0);
		return true;
	}
	else if(CQA2QdUGkj2 > 1 && CQA2QdUGkj2 < 5)
	{
		CQcRLXE3X.sq_SetCameraScrollPosition(CQoghY1vcBH, CQ23GuSdsc, 0);
		return true;
	}
	else if(CQA2QdUGkj2 == 5)
	{
		CQNWhKs = CQdK4bfU.getDelaySum(22, 28);
		local CQmLbHr = sq_GetUniformVelocity(CQoghY1vcBH, CQbvG7muG, CQyIEpCg8M - CQdK4bfU.getDelaySum(0, 22), CQNWhKs);
		CQcRLXE3X.sq_SetCameraScrollPosition(CQmLbHr, CQ23GuSdsc, 0);
		return true;
	}
	return false;
}

function onProcCon_DemonicInferno(CQktyz29Zz5)
{
	if(!CQktyz29Zz5) return;
	
}



function po_setCustomData_DemonicInferno(CQabdtFX, CQ5hAFvIAZ)
{
    local CQw5x28 = sq_GetCustomAttackInfo(CQabdtFX, 9);
    sq_SetCurrentAttackBonusRate(CQw5x28, CQ5hAFvIAZ.readDword());
    sq_SetCurrentAttackInfo(CQabdtFX, CQw5x28);
	
	local CQZXPTL5o = CQabdtFX.getCustomAnimation(12);
	local CQzAxepKB2L = CQ5hAFvIAZ.readDword() / 100.0;
	CQZXPTL5o.setImageRateFromOriginal(CQzAxepKB2L, CQzAxepKB2L);
	CQZXPTL5o.setAutoLayerWorkAnimationAddSizeRate(CQzAxepKB2L);
	sq_SetAttackBoundingBoxSizeRate(CQZXPTL5o, CQzAxepKB2L, CQzAxepKB2L, CQzAxepKB2L);
	CQabdtFX.setCurrentAnimation(CQZXPTL5o);
		
	sq_CreateDrawOnlyObject(CQabdtFX, "character/demoniclancer/effect/animation/demonicinferno/05_finish/difinishfloora_00.ani", 2, true);
	sq_CreateDrawOnlyObject(CQabdtFX, "character/demoniclancer/effect/animation/demonicinferno/05_finish/difinishfloorb_00.ani", 2, true);
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DEMONICINFERNO, po_setCustomData_DemonicInferno);


function po_onEndCurrentAni_DemonicInferno(CQOSXAbQ)
{
    if(CQOSXAbQ.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQOSXAbQ);
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DEMONICINFERNO, po_onEndCurrentAni_DemonicInferno);
