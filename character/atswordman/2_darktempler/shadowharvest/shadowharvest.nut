
function checkExecutableSkill_ShadowHarvest(CQkfw92fvX)
{
	if (!CQkfw92fvX) return false;
	local CQa15bDVLlFu = CQkfw92fvX.sq_IsUseSkill(SKILL_SHADOWHARVEST);
	
	if (CQa15bDVLlFu)
	{
		CQkfw92fvX.sq_IntVectClear();
		CQkfw92fvX.sq_IntVectPush(CQkfw92fvX.getState() == 6 ? 10:0);
		CQkfw92fvX.sq_AddSetStatePacket(STATE_SHADOWHARVEST, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ShadowHarvest(CQ5JaoWthsYmHf)
{
	if (!CQ5JaoWthsYmHf) return false;
	return true;
}

function onSetState_ShadowHarvest(CQws4K7cyLC, CQZrE7KC6kwcs, CQzYjcpOmp, CQOvHubeD2i3)
{
	if(!CQws4K7cyLC) return;
	local CQ8gUG97zhdZoB = CQws4K7cyLC.sq_GetVectorData(CQzYjcpOmp, 0);
	CQws4K7cyLC.setSkillSubState(CQ8gUG97zhdZoB);
	local CQW3M4ZLEiP = sq_GetSkillLevel(CQws4K7cyLC, SKILL_SHADOWHARVEST);

	CQws4K7cyLC.sq_StopMove();
	CQws4K7cyLC.sq_ZStop();
	switch(CQ8gUG97zhdZoB)
	{
	case 0:
		CQws4K7cyLC.getVar("extraSpeed").setFloat(0, 0.0);
		CQws4K7cyLC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHADOWHARVESTSHOOTGROUND);
		break;
	case 10:
		CQws4K7cyLC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHADOWHARVESTSHOOT);
		break;
	}
	changQingSetAnimationATSwordman(CQws4K7cyLC, "extraSpeed");
}

function onEndCurrentAni_ShadowHarvest(CQVLuzQafNlop)
{
	if(!CQVLuzQafNlop) return;
	if(!CQVLuzQafNlop.isMyControlObject()) return;
	local CQYOfWhTrv = CQVLuzQafNlop.getSkillSubState();
	switch(CQYOfWhTrv)
	{
	case 0:
		CQVLuzQafNlop.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 10:
		CQVLuzQafNlop.sq_IntVectClear();
		CQVLuzQafNlop.sq_IntVectPush(1);
		CQVLuzQafNlop.sq_IntVectPush(0);
		CQVLuzQafNlop.sq_IntVectPush(0);
		CQVLuzQafNlop.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_ShadowHarvest(CQStuDN3Kync, CQfbf2PHvVNRyC)
{
	if (!CQStuDN3Kync) return false;
	local CQnjAkwmOxW3w = sq_GetSkillLevel(CQStuDN3Kync, SKILL_SHADOWHARVEST);
	local CQG5cekg4O = CQStuDN3Kync.getSkillSubState();
	
	if(CQStuDN3Kync.isMyControlObject())
	{
		CQStuDN3Kync.sq_StartWrite();
		CQStuDN3Kync.sq_WriteDword(SKILL_SHADOWHARVEST);
		CQStuDN3Kync.sq_WriteDword(0);
		CQStuDN3Kync.sq_WriteDword(CQStuDN3Kync.sq_GetBonusRateWithPassive(SKILL_SHADOWHARVEST, STATE_SHADOWHARVEST, 0,1.0));	
		CQStuDN3Kync.sq_WriteDword(CQStuDN3Kync.sq_GetBonusRateWithPassive(SKILL_SHADOWHARVEST, STATE_SHADOWHARVEST, 6,1.0));	
		CQStuDN3Kync.sq_WriteDword(CQStuDN3Kync.sq_GetIntData(SKILL_SHADOWHARVEST, 3));										
		CQStuDN3Kync.sq_WriteDword(CQStuDN3Kync.sq_GetIntData(SKILL_SHADOWHARVEST, 4));										
		CQStuDN3Kync.sq_WriteDword(CQStuDN3Kync.sq_GetIntData(SKILL_SHADOWHARVEST, 5));										
		CQStuDN3Kync.sq_WriteDword(CQStuDN3Kync.sq_GetIntData(SKILL_SHADOWHARVEST, 6));										
		CQStuDN3Kync.sq_WriteDword(CQStuDN3Kync.sq_GetIntData(SKILL_SHADOWHARVEST, 1));										
		CQStuDN3Kync.sq_SendCreatePassiveObjectPacket(24381, 0, 100, 0, 0);
	}
		
	return true;
}


function ChangQingATSwordmanFun1ShadowHarvest(CQhXCA1MuXES, CQpArduiClgoUg)
{
	local CQ3u7ncvTaD = CQpArduiClgoUg.readDword();
	if(CQ3u7ncvTaD == 0)
	{
		local CQqUsp6dF4ccm = sq_GetCustomAttackInfo(CQhXCA1MuXES, 91);
		sq_SetCurrentAttackBonusRate(CQqUsp6dF4ccm, CQpArduiClgoUg.readDword());
		sq_SetCurrentAttackInfo(CQhXCA1MuXES, CQqUsp6dF4ccm);
		CQqUsp6dF4ccm = sq_GetCustomAttackInfo(CQhXCA1MuXES, 92);
		sq_SetCurrentAttackBonusRate(CQqUsp6dF4ccm, CQpArduiClgoUg.readDword());
		
		CQhXCA1MuXES.getVar().push_vector(CQpArduiClgoUg.readDword());	
		CQhXCA1MuXES.getVar().push_vector(CQpArduiClgoUg.readDword());	
		CQhXCA1MuXES.getVar().push_vector(CQpArduiClgoUg.readDword());	
		CQhXCA1MuXES.getVar().push_vector(CQpArduiClgoUg.readDword());	
		CQhXCA1MuXES.getVar().push_vector(CQpArduiClgoUg.readDword());	

		if(CQhXCA1MuXES.isMyControlObject())
			CQhXCA1MuXES.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
}


function ChangQingATSwordmanFun2ShadowHarvest(CQKk6LJS9k, CQT6s8itapqj, CQsCTYY91226Rf)
{
	switch(CQT6s8itapqj)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQKk6LJS9k, 187);
		CQKk6LJS9k.sq_SetMoveParticle( "particle/atshadowharvestknife.ptl", 0.0, -45.0);
		sq_SetSpeedToMoveParticle(CQKk6LJS9k, 0, 1500);
		local CQ6SJiCCYnu = CQKk6LJS9k.getVar().get_vector(0)/150.0;
		CQKk6LJS9k.getVar("sizeRate").setFloat(0, CQ6SJiCCYnu);
		break;
	case 11:
		sq_SetCurrentAttackInfoFromCustomIndex(CQKk6LJS9k, 92);
		sq_ChangeDrawLayer(CQKk6LJS9k, 2);
		CQKk6LJS9k.sq_RemoveMoveParticle();
		setCurrentAnimationFromCutomIndex(CQKk6LJS9k, 182);
		changQingATSwordmanMyAnimationS(CQKk6LJS9k, CQKk6LJS9k.getVar("sizeRate").getFloat(0));
		sq_AddDrawOnlyAniFromParent(CQKk6LJS9k, "passiveobject/changqing_751675335_new/atswordman/animation/atshadowharvest/startcircle_shadowharvestrenewal_sword.ani", 0, 0, 0);
		break;
	case 12:
		local CQeimJsOLi9Gg = CQKk6LJS9k.getVar().get_vector(1)/CQKk6LJS9k.getVar().get_vector(2);
		CQKk6LJS9k.getVar().push_vector(CQeimJsOLi9Gg);	
		setCurrentAnimationFromCutomIndex(CQKk6LJS9k, 180);
		changQingATSwordmanMyAnimationS(CQKk6LJS9k, CQKk6LJS9k.getVar("sizeRate").getFloat(0));
		CQKk6LJS9k.setTimeEvent(0, CQKk6LJS9k.getVar().get_vector(2), CQeimJsOLi9Gg, true);
		destroyObjectByVar(CQKk6LJS9k, "sword");
		local CQXo25qzgN = sq_AddDrawOnlyAniFromParent(CQKk6LJS9k, "passiveobject/changqing_751675335_new/atswordman/animation/atshadowharvest/loopcircle_shadowharvestrenewal_sword.ani", 0, 0, 0);
		sq_moveWithParent(CQKk6LJS9k, CQXo25qzgN);
		CQKk6LJS9k.getVar("sword").push_obj_vector(CQXo25qzgN);
		
		
		local CQxqoxg6tvkr = CQKk6LJS9k.getParent();
		local CQPlgtBL5yHb9N = "character/atswordman/2_darktempler/shadowharvest/ap_shadowharvest.nut";
		local CQ99iFOQUVb = CNSquirrelAppendage.sq_AppendAppendage(CQxqoxg6tvkr, CQKk6LJS9k, SKILL_SHADOWHARVEST, false, CQPlgtBL5yHb9N , false);

		local CQtNR3lkVxV6d = CQKk6LJS9k.getCurrentAnimation();
		local CQVGDT33lOeB6O = sq_GetAttackBoundRect(CQtNR3lkVxV6d);
		local CQYEvrFEpX5 = sq_GetBoundingBoxXSize(CQVGDT33lOeB6O);
		local CQSwBStUdlpa7 = CQYEvrFEpX5;

		if(CQ99iFOQUVb)
		{
			CNSquirrelAppendage.sq_Append(CQ99iFOQUVb, CQKk6LJS9k, CQKk6LJS9k);
		
			local CQMxWMzgea = CQ99iFOQUVb.sq_getAuraMaster("shadowharvest");
			if(!CQMxWMzgea)
				CQMxWMzgea = CQ99iFOQUVb.sq_AddAuraMaster("shadowharvest",CQxqoxg6tvkr, CQKk6LJS9k, 1200, 18, 5, 0);
			CQMxWMzgea.setAttractionInfo(CQKk6LJS9k.getVar().get_vector(3), CQKk6LJS9k.getVar().get_vector(4), CQSwBStUdlpa7.tointeger(), 100);
		}
		break;
	case 13:
		local CQxqoxg6tvkr = CQKk6LJS9k.getParent();
		CNSquirrelAppendage.sq_RemoveAppendage(CQxqoxg6tvkr, "character/atswordman/2_darktempler/shadowharvest/ap_shadowharvest.nut");
		
		CQKk6LJS9k.stopTimeEvent(0);
		setCurrentAnimationFromCutomIndex(CQKk6LJS9k, 181);
		changQingATSwordmanMyAnimationS(CQKk6LJS9k, CQKk6LJS9k.getVar("sizeRate").getFloat(0));
		destroyObjectByVar(CQKk6LJS9k, "sword");
		sq_AddDrawOnlyAniFromParent(CQKk6LJS9k, "passiveobject/changqing_751675335_new/atswordman/animation/atshadowharvest/endcircle_shadowharvestrenewal_sword.ani", 0, 0, 0);
		break;
	}
}


function ChangQingATSwordmanFun4ShadowHarvest(CQGMOwEuvkx, CQhH8OnROpLTB, CQpaOBdN31)
{
	switch(CQhH8OnROpLTB)
	{
	case 0:
		if(CQGMOwEuvkx.isMyControlObject() && CQpaOBdN31 >= CQGMOwEuvkx.getVar().get_vector(5))
			CQGMOwEuvkx.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, "");
		local CQ3elRXAynMM = CQGMOwEuvkx.getTopCharacter();
		CQ3elRXAynMM = sq_GetCNRDObjectToSQRCharacter(CQ3elRXAynMM);
		if(CQ3elRXAynMM)
		{
			local CQqcLmaYXitJZB = sq_GetSkill(CQ3elRXAynMM, SKILL_SHADOWHARVEST);
			if(CQqcLmaYXitJZB && CQqcLmaYXitJZB.isSealFunction())	
				CNSquirrelAppendage.sq_RemoveAppendage(CQ3elRXAynMM, "character/atswordman/2_darktempler/shadowharvest/ap_shadowharvest.nut");
		}
		CQGMOwEuvkx.resetHitObjectList();
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3ShadowHarvest(CQKfQsU9mN8)
{
	local CQT14XMXDYsyP = CQKfQsU9mN8.getState();
	switch(CQT14XMXDYsyP)
	{
	case 11:
		if(CQKfQsU9mN8.isMyControlObject())
			CQKfQsU9mN8.addSetStatePacket(CQT14XMXDYsyP + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQKfQsU9mN8.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQKfQsU9mN8);
		break;
	}
}


function ChangQingATSwordmanFun7ShadowHarvest(CQs2pdAr8A)
{
	local CQ6LhnezEVFl = CQs2pdAr8A.getState();
	switch(CQ6LhnezEVFl)
	{
	case 10:
		if(CQs2pdAr8A.getZPos() == 0 && CQs2pdAr8A.isMyControlObject())
			CQs2pdAr8A.addSetStatePacket(CQ6LhnezEVFl + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}
