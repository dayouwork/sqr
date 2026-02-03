
function checkExecutableSkill_DarkExplosionOfMeat(CQw5P7Oo)
{
	if (!CQw5P7Oo) return false;
	local CQZXxYQbQe = CQw5P7Oo.sq_IsUseSkill(SKILL_DARKEXPLOSIONOFMEAT);
	
	if (CQZXxYQbQe)
	{
		CQw5P7Oo.sq_AddSetStatePacket(STATE_DARKEXPLOSIONOFMEAT, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_DarkExplosionOfMeat(CQzCZij)
{
	if (!CQzCZij) return false;
	return true;
}

function onSetState_DarkExplosionOfMeat(CQOSwHMDc, CQ8i55yysQ6, CQWmazxd, CQVTjt5Vth)
{
	if(!CQOSwHMDc) return;
	CQOSwHMDc.sq_StopMove();
	CQOSwHMDc.sq_PlaySound("DL_DARK_EXPLOSION_MEAT_01");
	CQOSwHMDc.sq_SetCurrentAnimation(ANI_9_DARKEXPLOSIONOFMEAT_BODY);
	CQOSwHMDc.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DarkExplosionOfMeat(CQY7HFH)
{
	if(!CQY7HFH) return;
	if(!CQY7HFH.isMyControlObject()) return;
	CQY7HFH.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_DarkExplosionOfMeat(CQSVj2uxU, CQfDHTc7SRZ)
{
	if (!CQSVj2uxU) return false;
	local CQuoUrXO = sq_GetSkillLevel(CQSVj2uxU, SKILL_DARKEXPLOSIONOFMEAT);
	switch(CQfDHTc7SRZ)
	{
	case 404:
		if(CQSVj2uxU.isMyControlObject())	sq_SetMyShake(CQSVj2uxU, 5, 175);
		break;
	case 412:	
		break;
	case 416:	
		if(CQSVj2uxU.isMyControlObject())
		{
			local CQGQMAs = CQSVj2uxU.sq_GetIntData(SKILL_DARKEXPLOSIONOFMEAT, 1);		
			CQSVj2uxU.sq_StartWrite();
			CQSVj2uxU.sq_WriteDword(SKILL_DARKEXPLOSIONOFMEAT);
			CQSVj2uxU.sq_WriteDword(0);
			CQSVj2uxU.sq_WriteDword(CQSVj2uxU.sq_GetBonusRateWithPassive(SKILL_DARKEXPLOSIONOFMEAT, STATE_DARKEXPLOSIONOFMEAT, 0,1.0));
			CQSVj2uxU.sq_WriteDword(CQSVj2uxU.sq_GetBonusRateWithPassive(SKILL_DARKEXPLOSIONOFMEAT, STATE_DARKEXPLOSIONOFMEAT, 1,1.0));
			CQSVj2uxU.sq_WriteDword(CQSVj2uxU.sq_GetBonusRateWithPassive(SKILL_DARKEXPLOSIONOFMEAT, STATE_DARKEXPLOSIONOFMEAT, 2,1.0));
			CQSVj2uxU.sq_WriteDword(CQGQMAs);
			CQSVj2uxU.sq_WriteFloat(-16.0);		
			CQSVj2uxU.sq_SendCreatePassiveObjectPacket(24384, 0, 71, 0, 84);
		}
		break;
	}
	return true;
}


function po_setCustomData_DarkExplosionOfMeat(CQhzuMmTB, CQo9fhRLzW)
{
	local CQ2NSQV = CQhzuMmTB.getTopCharacter();
	CQ2NSQV = sq_GetCNRDObjectToCharacter(CQ2NSQV);
	if(!CQ2NSQV) 
	{
		if(CQhzuMmTB.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQhzuMmTB);
		return;
	}
	
	local CQmGYOImf = CQo9fhRLzW.readDword();			
	if(CQmGYOImf == 0)
	{
		local CQJEAVT3IeG = CQo9fhRLzW.readDword();			
		local CQkwcR2H = CQo9fhRLzW.readDword();			
		local CQaxCmDibk = CQo9fhRLzW.readDword();			
		local CQ5draW = sq_GetCustomAttackInfo(CQhzuMmTB, 122);
		sq_SetCurrentAttackBonusRate(CQ5draW, CQJEAVT3IeG);
		sq_SetCurrentAttackInfoFromCustomIndex(CQhzuMmTB, 122);
		sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQhzuMmTB, 120), CQkwcR2H);
		sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQhzuMmTB, 121), CQaxCmDibk);
		
		CQhzuMmTB.getVar().push_vector(CQo9fhRLzW.readDword());			
		
		local CQwf6XlMk = sq_GetIntData(CQ2NSQV, SKILL_ENCROACH, 0)*0.001;			
		CQhzuMmTB.getVar("encroach10").setInt(0, (CQJEAVT3IeG*CQwf6XlMk).tointeger());		
		CQhzuMmTB.getVar("encroach11").setInt(0, (CQkwcR2H*CQwf6XlMk).tointeger());		
		CQhzuMmTB.getVar("encroach20").setInt(0, (CQkwcR2H*CQwf6XlMk).tointeger());		
	
		local CQZ1sd4Suhp = CQo9fhRLzW.readFloat();
		CQhzuMmTB.setCustomRotate(true, sq_ToRadian(CQZ1sd4Suhp));
		CQhzuMmTB.getVar().setFloat(0, CQZ1sd4Suhp);
		
		if(CQhzuMmTB.isMyControlObject())
			CQhzuMmTB.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKEXPLOSIONOFMEAT, po_setCustomData_DarkExplosionOfMeat);


function po_setState_DarkExplosionOfMeat(CQzJTbpv, CQOsKpbdqG, CQ8rTK9)
{
    switch(CQOsKpbdqG)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQzJTbpv, 175);
		CQzJTbpv.sq_SetMoveParticle("particle/stright.ptl", 0.0, CQzJTbpv.getVar().getFloat(0));
		sq_SetSpeedToMoveParticle(CQzJTbpv, 0, 2500);
		local CQWvJ7ZWx = sq_CreateDrawOnlyObject(CQzJTbpv, CQzJTbpv.getVar("light").getBool(0) == false ?
		"character/demoniclancer/effect/animation/darkexplosionofmeat/darklightningspearmoveend_00.ani" :
		"character/demoniclancer/effect/animation/darkexplosionofmeat/smokeboombottom_00.ani", 1, true);
		CQWvJ7ZWx.setCustomRotate(true, CQzJTbpv.getVar().getFloat(0));
        break;
    case 11:
		CQzJTbpv.sq_RemoveMoveParticle();
		sq_SetCurrentAttackInfoFromCustomIndex(CQzJTbpv, 120);
		local CQVgmYExaVm = CQzJTbpv.getCustomAnimation(CQzJTbpv.getVar("light").getBool(0) == false ? 172:176);
		print(CQzJTbpv.getVar("light").getBool(0))
		local CQY32unC = CQzJTbpv.getVar().get_vector(0) / 100.0;
		CQVgmYExaVm.setImageRateFromOriginal(CQY32unC, CQY32unC);
		CQVgmYExaVm.setAutoLayerWorkAnimationAddSizeRate(CQY32unC);
		sq_SetAttackBoundingBoxSizeRate(CQVgmYExaVm, CQY32unC, CQY32unC, CQY32unC);
		CQzJTbpv.setCurrentAnimation(CQVgmYExaVm);
		CQzJTbpv.setTimeEvent(0, 300, 1, false);
		
		local CQWvJ7ZWx = sq_CreateDrawOnlyObject(CQzJTbpv, CQzJTbpv.getVar("light").getBool(0) == false ?
		"character/demoniclancer/effect/animation/darkexplosionofmeat/darklightningboombottom_00.ani":
		"character/demoniclancer/effect/animation/darkexplosionofmeat/smokeboombottom_00.ani", 1, true);
		setPoolRateDemonicLancer(CQWvJ7ZWx, CQY32unC);
		CQWvJ7ZWx = sq_CreateDrawOnlyObject(CQzJTbpv, "character/demoniclancer/effect/animation/darkexplosionofmeat/spearattack_00.ani", 1, true);
		setPoolRateDemonicLancer(CQWvJ7ZWx, CQY32unC);
		CQWvJ7ZWx = sq_CreateDrawOnlyObject(CQzJTbpv, "character/demoniclancer/effect/animation/darkexplosionofmeat/darklightningspearattackloop_00.ani", 2, true);
		setPoolRateDemonicLancer(CQWvJ7ZWx, CQY32unC);
		destroyObjectByVar(CQzJTbpv, "pool");
		CQzJTbpv.getVar("pool").push_obj_vector(CQWvJ7ZWx);
		
		if(!CQzJTbpv.isMyControlObject()) break;
		sq_SetMyShake(CQzJTbpv, 7, 160);	
        break;
    case 12:
		destroyObjectByVar(CQzJTbpv, "pool");
		sq_SetCurrentAttackInfoFromCustomIndex(CQzJTbpv, 121);
		local CQVgmYExaVm = CQzJTbpv.getCustomAnimation(CQzJTbpv.getVar("light").getBool(0) == false ? 173:174);
		local CQY32unC = CQzJTbpv.getVar().get_vector(0) / 100.0;
		CQVgmYExaVm.setImageRateFromOriginal(CQY32unC, CQY32unC);
		CQVgmYExaVm.setAutoLayerWorkAnimationAddSizeRate(CQY32unC);
		sq_SetAttackBoundingBoxSizeRate(CQVgmYExaVm, CQY32unC, CQY32unC, CQY32unC);
		CQzJTbpv.setCurrentAnimation(CQVgmYExaVm);
		
		local CQWvJ7ZWx = sq_CreateDrawOnlyObject(CQzJTbpv, "character/demoniclancer/effect/animation/darkexplosionofmeat/darklightningboombottom_00.ani", 2, true);
		setPoolRateDemonicLancer(CQWvJ7ZWx, CQY32unC);
		
		CQzJTbpv.sq_PlaySound("DARK_EXPLOSION_MEAT_EXP");
		if(!CQzJTbpv.isMyControlObject()) break;
		sq_flashScreen(CQzJTbpv,100, 0, 500, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQzJTbpv, 10, 150);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKEXPLOSIONOFMEAT, po_setState_DarkExplosionOfMeat);


function po_onEndCurrentAni_DarkExplosionOfMeat(CQhhDD1E6L)
{
    local CQp4v2S = CQhhDD1E6L.getState();
    switch(CQp4v2S)
    {
    case 12:
        if(CQhhDD1E6L.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQhhDD1E6L);
        break;
    default:
        if(CQhhDD1E6L.isMyControlObject())
            CQhhDD1E6L.addSetStatePacket(CQp4v2S + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKEXPLOSIONOFMEAT, po_onEndCurrentAni_DarkExplosionOfMeat);


function po_procAppend_DarkExplosionOfMeat(CQ3ZBTc2V)
{
    local CQqPWe6GQJw = CQ3ZBTc2V.getState();
    switch(CQqPWe6GQJw)
    {
    case 10:
        if(CQ3ZBTc2V.getZPos() == 0 && CQ3ZBTc2V.isMyControlObject())
			CQ3ZBTc2V.addSetStatePacket(CQqPWe6GQJw + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKEXPLOSIONOFMEAT, po_procAppend_DarkExplosionOfMeat);


function po_onAttack_DarkExplosionOfMeat(CQKy8AJU, CQTnOMiRdi, CQsUzhY, CQ6kIQ7u2)
{
	local CQe7lOsvvyl = CQKy8AJU.getState();
	onAttack_AddEncroach_2(CQKy8AJU, CQTnOMiRdi, CQsUzhY, CQ6kIQ7u2, CQKy8AJU.getVar("encroach" + CQe7lOsvvyl.tostring()).getInt(0));	
    
    switch(CQe7lOsvvyl)
    {
    case 10:
    case 11:
		if(CNSquirrelAppendage.sq_IsAppendAppendage(CQTnOMiRdi, "character/demoniclancer/4_darklancer/encroach/ap_encroath.nut"))
			CQKy8AJU.getVar("light").setBool(0, true);
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKEXPLOSIONOFMEAT, po_onAttack_DarkExplosionOfMeat);


