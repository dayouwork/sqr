
function checkExecutableSkill_HangOver(CQfaisM6io9b)
{
	if (!CQfaisM6io9b) return false;
	local CQueRCuL8MOkoj = CQfaisM6io9b.sq_IsUseSkill(SKILL_HANGOVER);
	
	if (CQueRCuL8MOkoj)
	{
		CQfaisM6io9b.getVar("deepDuskUse").setBool(0, false);
		CQfaisM6io9b.sq_IntVectClear();
		CQfaisM6io9b.sq_IntVectPush(0);
		CQfaisM6io9b.sq_AddSetStatePacket(STATE_HANGOVER, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_HangOver(CQMcDdcaQvT)
{
	if (!CQMcDdcaQvT) return false;
	return true;
}

function onSetState_HangOver(CQnfRn6TGAHBp, CQG1DEJ3cB, CQhKYLiHscBs, CQpLV8Ym2OrWyh)
{
	if(!CQnfRn6TGAHBp) return;
	local CQ3OWvCgW65 = CQnfRn6TGAHBp.sq_GetVectorData(CQhKYLiHscBs, 0);
	CQnfRn6TGAHBp.setSkillSubState(CQ3OWvCgW65);
	local CQqt8isMLzpmn = sq_GetSkillLevel(CQnfRn6TGAHBp, SKILL_HANGOVER);

	CQnfRn6TGAHBp.sq_StopMove();
	switch(CQ3OWvCgW65)
	{
	case 0:
		CQnfRn6TGAHBp.sq_PlaySound("SW_HANGOVER_01");
		CQnfRn6TGAHBp.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HANGOVERSTART_BODY);
		Body5Blade(CQnfRn6TGAHBp, "HANGOVERSTART_BODY");
		CQnfRn6TGAHBp.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, false);
		CQnfRn6TGAHBp.getVar("licenseInfo").clear_vector();
		CQnfRn6TGAHBp.getVar("licenseInfo").push_vector(CQnfRn6TGAHBp.sq_GetBonusRateWithPassive(SKILL_HANGOVER, STATE_HANGOVER, 0,1.0));
		break;
	case 1:
		CQnfRn6TGAHBp.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HANGOVERHANG_BODY);
		Body5Blade(CQnfRn6TGAHBp, "HANGOVERHANG_BODY");
		local CQKbIJmins = CQnfRn6TGAHBp.getObjectManager().getFieldZPos(0, CQnfRn6TGAHBp.getYPos(), ENUM_DRAWLAYER_NORMAL);
		sq_AddDrawOnlyAniFromParent(CQnfRn6TGAHBp, "character/swordman/effect/animation/athangover/hang/hang_tophit_00.ani", 0, 0, CQKbIJmins);
		destroyObjectByVar(CQnfRn6TGAHBp, "wirePool");
		local CQTh76RvA4Sd = sq_AddDrawOnlyAniFromParent(CQnfRn6TGAHBp, "passiveobject/changqing_751675335_new/atswordman/animation/athangover/hang_wire_00.ani", 0, -1, CQKbIJmins);
		sq_AddDrawOnlyAniFromParent(CQnfRn6TGAHBp, "character/swordman/effect/animation/athangover/hang/hang_fixturekatana_00.ani", 0, 0, CQKbIJmins);
		
		CQnfRn6TGAHBp.getVar("wirePool").push_obj_vector(CQTh76RvA4Sd);
		CQnfRn6TGAHBp.getVar("pos").clear_vector();
		CQnfRn6TGAHBp.getVar("pos").push_vector(CQKbIJmins - 150);
		if(CQnfRn6TGAHBp.isMyControlObject()) sq_SetMyShake(CQnfRn6TGAHBp, 2, 100);
		break;
	case 2:
		destroyObjectByVar(CQnfRn6TGAHBp, "wirePool");
		CQnfRn6TGAHBp.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HANGOVERFALL_BODY);
		Body5Blade(CQnfRn6TGAHBp, "HANGOVERFALL_BODY");
		break;
	case 3:	
		CQnfRn6TGAHBp.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HANGOVERATTACK_BODY);
		Body5Blade(CQnfRn6TGAHBp, "HANGOVERATTACK_BODY");
		local CQs4IxBd6mx1Y1 = CQnfRn6TGAHBp.sq_GetIntData(SKILL_HANGOVER, CQnfRn6TGAHBp.sq_GetInputDirection(0) == CQnfRn6TGAHBp.getDirection() ? 12:13);
		if(CQnfRn6TGAHBp.sq_GetInputDirection(1) == 3)
			CQs4IxBd6mx1Y1 = 0;
		CQnfRn6TGAHBp.getVar("pos").clear_vector();
		CQnfRn6TGAHBp.getVar("pos").push_vector(CQnfRn6TGAHBp.getXPos());
		CQnfRn6TGAHBp.getVar("pos").push_vector(sq_GetDistancePos(CQnfRn6TGAHBp.getXPos(), CQnfRn6TGAHBp.getDirection(), CQs4IxBd6mx1Y1));
		CQnfRn6TGAHBp.getVar("pos").push_vector(CQnfRn6TGAHBp.getZPos());
		if(!CQnfRn6TGAHBp.isMyControlObject()) break;
		sq_flashScreen(CQnfRn6TGAHBp,30, 100, 50, 102, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQnfRn6TGAHBp, 5, 150);
		break;
	case 4:
		CQnfRn6TGAHBp.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HANGOVER_END_BODY);
		Body5Blade(CQnfRn6TGAHBp, "HANGOVER_END_BODY");
		break;
	}
	CQnfRn6TGAHBp.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndState_ShatteredGlass(CQ6ZlyOSoEL, CQePLFltB2mOv)
{
	if(!CQ6ZlyOSoEL) return;
	if(CQePLFltB2mOv != STATE_HANGOVER)
		CQ6ZlyOSoEL.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, true);
	if(!FORCEUSESKILLINFO_LICENSESTATE.rawin(CQePLFltB2mOv))
		CQ6ZlyOSoEL.getVar("licenseInfo").clear_vector();
}

function onEndCurrentAni_HangOver(CQPyq339zn)
{
	if(!CQPyq339zn) return;
	if(!CQPyq339zn.isMyControlObject()) return;
	local CQ9n3lFCHDymgQ = CQPyq339zn.getSkillSubState();
	switch(CQ9n3lFCHDymgQ)
	{
	case 4:
		CQPyq339zn.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQPyq339zn.sq_IntVectClear();
		CQPyq339zn.sq_IntVectPush(CQ9n3lFCHDymgQ + 1);
		CQPyq339zn.sq_AddSetStatePacket(STATE_HANGOVER, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_HangOver(CQtjprtOfM8)
{
	if(!CQtjprtOfM8) return;
	local CQB5hSzzIvsdh = CQtjprtOfM8.getSkillSubState();
	switch(CQB5hSzzIvsdh)
	{
	case 1:
		local CQvXp1462A = sq_GetUniformVelocity(0, CQtjprtOfM8.getVar("pos").get_vector(0), CQtjprtOfM8.sq_GetStateTimer(), sq_GetCurrentAnimation(CQtjprtOfM8).getDelaySum(0, 0));
		sq_setCurrentAxisPos(CQtjprtOfM8, 2, CQvXp1462A);
		local CQDSgjpLv8GK = CQtjprtOfM8.getVar("wirePool").get_obj_vector(0);
		local CQRiFwnQZcvPdk = CQtjprtOfM8.getVar("pos").get_vector(0) + 150 - CQtjprtOfM8.getZPos();
		if(CQDSgjpLv8GK && CQRiFwnQZcvPdk < 270)
			CQDSgjpLv8GK.getCurrentAnimation().setImageRateFromOriginal(1.0, sq_GetUniformVelocity(0, 100, CQRiFwnQZcvPdk, 270)*0.01);
		break;
	case 3:
		local CQimbPdkjOC = CQtjprtOfM8.getVar("pos").get_vector(0);
		local CQ1TNBX3u6wmf = CQtjprtOfM8.getVar("pos").get_vector(1);
		local CQU7ygap7l = sq_GetCurrentAnimation(CQtjprtOfM8).getDelaySum(0, 1);
		local CQH89mUUqsoc = CQtjprtOfM8.sq_GetStateTimer();
		local CQjBPsMgF4fR7j = sq_GetUniformVelocity(CQimbPdkjOC, CQ1TNBX3u6wmf, CQH89mUUqsoc, CQU7ygap7l);
		if(CQtjprtOfM8.isMovablePos(CQjBPsMgF4fR7j, CQtjprtOfM8.getYPos()))
			sq_setCurrentAxisPos(CQtjprtOfM8, 0, CQjBPsMgF4fR7j);
		local CQvXp1462A = sq_GetUniformVelocity(CQtjprtOfM8.getVar("pos").get_vector(2), 0, CQH89mUUqsoc, CQU7ygap7l);
		sq_setCurrentAxisPos(CQtjprtOfM8, 2, CQvXp1462A);
		break;
	}
}

function onKeyFrameFlag_HangOver(CQ4pPdeuaEzXV, CQQQznkvR2)
{
	if (!CQ4pPdeuaEzXV) return false;
	local CQLzZE1NWnUp = sq_GetSkillLevel(CQ4pPdeuaEzXV, SKILL_HANGOVER);
	local CQl9wLDAKDNwL2 = CQ4pPdeuaEzXV.getSkillSubState();
	switch(CQQQznkvR2)
	{
	case 402:
		CQ4pPdeuaEzXV.getVar("licenseInfo").clear_vector();
		if(CQ4pPdeuaEzXV.isMyControlObject())
		{
			CQ4pPdeuaEzXV.sq_StartWrite();
			CQ4pPdeuaEzXV.sq_WriteDword(SKILL_HANGOVER);
			CQ4pPdeuaEzXV.sq_WriteDword(CQ4pPdeuaEzXV.sq_GetBonusRateWithPassive(SKILL_HANGOVER, STATE_HANGOVER, 0,1.0));	
			CQ4pPdeuaEzXV.sq_WriteDword(CQ4pPdeuaEzXV.sq_GetIntData(SKILL_HANGOVER, 14));							
			CQ4pPdeuaEzXV.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		}
		break;
	}
	return true;
}

function onProcCon_HangOver(CQIN58YYbMW)
{
	if(!CQIN58YYbMW) return;
	onProcConLicense(CQIN58YYbMW);
	
}



function ChangQingATSwordmanFun1HangOver(CQ7GaY79Pv7gZ, CQrajiKX5A)
{
	local CQAeEJori8hXPw = sq_GetCustomAttackInfo(CQ7GaY79Pv7gZ, 193);
	sq_SetCurrentAttackBonusRate(CQAeEJori8hXPw, CQrajiKX5A.readDword());
	sq_SetCurrentAttackInfo(CQ7GaY79Pv7gZ, CQAeEJori8hXPw);
	
	local CQ9cj5vzVc = CQrajiKX5A.readDword()*0.01;
	setCurrentAnimationFromCutomIndex(CQ7GaY79Pv7gZ, 367);
	changQingATSwordmanMyAnimationS(CQ7GaY79Pv7gZ, CQ9cj5vzVc);
	changQingATSwordmanMyAnimationS(sq_CreateDrawOnlyObject(CQ7GaY79Pv7gZ, "passiveobject/changqing_751675335_new/atswordman/animation/athangover/attack_bottom_00.ani", 2, true), CQ9cj5vzVc);
	changQingATSwordmanMyAnimationS(sq_CreateDrawOnlyObject(CQ7GaY79Pv7gZ, "passiveobject/changqing_751675335_new/atswordman/animation/athangover/attack_back_00.ani", 1, true), CQ9cj5vzVc);
	changQingATSwordmanMyAnimationS(sq_CreateDrawOnlyObject(CQ7GaY79Pv7gZ, "passiveobject/changqing_751675335_new/atswordman/animation/athangover/attack_front_00.ani", 1, true), CQ9cj5vzVc);
	
}


function ChangQingATSwordmanFun3HangOver(CQtfHx86QOYp)
{
	if(CQtfHx86QOYp.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQtfHx86QOYp);
}
