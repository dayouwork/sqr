
function checkExecutableSkill_EnviousKiss(CQ41VIWoch)
{
	if (!CQ41VIWoch) return false;
	local CQoD6Ta1Y = CQ41VIWoch.getVar("EnviousKissTarget").get_obj_vector(0);
	CQoD6Ta1Y = sq_GetCNRDObjectToActiveObject(CQoD6Ta1Y);
	if(CQoD6Ta1Y && CNSquirrelAppendage.sq_IsAppendAppendage(CQoD6Ta1Y, "character/atpriest/_4temptress/enviouskiss/ap_enviouskiss.nut"))
	{
		CQ41VIWoch.sq_IntVectClear();
		CQ41VIWoch.sq_IntVectPush(1);
		CQ41VIWoch.sq_IntVectPush(sq_GetDistancePos(CQoD6Ta1Y.getXPos(), CQoD6Ta1Y.getDirection(), -50));
		CQ41VIWoch.sq_IntVectPush(CQoD6Ta1Y.getYPos() + 1);
		CQ41VIWoch.sq_AddSetStatePacket(STATE_ENVIOUSKISS, STATE_PRIORITY_IGNORE_FORCE, true);
		return false;
	}
	
	local CQfdGVCFM4N8 = CQ41VIWoch.sq_IsUseSkill(SKILL_ENVIOUSKISS);
	if (CQfdGVCFM4N8)
	{
		CQ41VIWoch.sq_IntVectClear();
		CQ41VIWoch.sq_IntVectPush(0);
		CQ41VIWoch.sq_AddSetStatePacket(STATE_ENVIOUSKISS, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_EnviousKiss(CQuMnRsuc)
{
	if (!CQuMnRsuc) return false;
	return true;
}

function onEndCurrentAni_EnviousKiss(CQMHMmkvKH6)
{
	if(!CQMHMmkvKH6) return;
	if(!CQMHMmkvKH6.isMyControlObject()) return;
	local CQnana2B = CQMHMmkvKH6.getSkillSubState();
	switch(CQnana2B)
	{
	case 0:
		if(IsOnDepravitySevenSins(CQMHMmkvKH6))
			CQMHMmkvKH6.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		else
		{
			CQMHMmkvKH6.sq_IntVectClear();
			CQMHMmkvKH6.sq_IntVectPush(4);
			CQMHMmkvKH6.sq_AddSetStatePacket(STATE_ENVIOUSKISS, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 3:
	case 4:
		CQMHMmkvKH6.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQMHMmkvKH6.sq_IntVectClear();
		CQMHMmkvKH6.sq_IntVectPush(CQnana2B + 1);
		CQMHMmkvKH6.sq_AddSetStatePacket(STATE_ENVIOUSKISS, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_EnviousKiss(CQGeMXDAWn)
{
	if(!CQGeMXDAWn) return;
	local CQhcy9WW4FDU = CQGeMXDAWn.getSkillSubState();
	switch(CQhcy9WW4FDU)
	{
	case 1:
		local CQpfdbl8n = CQGeMXDAWn.getVar("EnviousKissPos").get_vector(0);
		local CQK1Ap3X = CQGeMXDAWn.getVar("EnviousKissPos").get_vector(1);
		local CQTJcKoITA = CQGeMXDAWn.getVar("EnviousKissPos").get_vector(2);
		local CQssX7vlo92J = CQGeMXDAWn.getVar("EnviousKissPos").get_vector(3);
		
		local CQ6WeY859 = sq_GetCurrentAnimation(CQGeMXDAWn);
		local CQwvXuLKwO = CQ6WeY859.getDelaySum(false);
		local CQZbeHpQH6IU = CQGeMXDAWn.sq_GetStateTimer();
		local CQzh65njY = sq_GetUniformVelocity(CQpfdbl8n, CQK1Ap3X, CQZbeHpQH6IU, CQwvXuLKwO);
		local CQO4azNJIsH = sq_GetUniformVelocity(CQTJcKoITA, CQssX7vlo92J, CQZbeHpQH6IU, CQwvXuLKwO);
		sq_setCurrentAxisPos(CQGeMXDAWn, 0, CQzh65njY);
		sq_setCurrentAxisPos(CQGeMXDAWn, 1, CQO4azNJIsH);
		break;
	}
}

function onChangeSkillEffect_EnviousKiss(CQ8ZkPPp, CQWPJBwntm, CQVymgj1ZHeZ)
{
	if(!CQ8ZkPPp) return;
	if(CQWPJBwntm != SKILL_ENVIOUSKISS) return;
	local CQYn2qMFU = CQVymgj1ZHeZ.readDword();
	
}

function onKeyFrameFlag_EnviousKiss(CQSjUsAySnp, CQf51Cxf)
{
	if (!CQSjUsAySnp) return false;
	local CQuXif5Bpf = sq_GetSkillLevel(CQSjUsAySnp, SKILL_ENVIOUSKISS);
	local CQMARnHANvxf = CQSjUsAySnp.getSkillSubState();
	switch(CQf51Cxf)
	{
	case 401:
		if(CQSjUsAySnp.isMyControlObject() && CQMARnHANvxf == 3)
		{
			sq_flashScreen(CQSjUsAySnp,0, 80, 350, 255, sq_RGB(255, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQSjUsAySnp, 3, 500);	
		}
		return true;
	case 402:
		if(CQSjUsAySnp.isMyControlObject() && CQMARnHANvxf == 2)
			sq_SetMyShake(CQSjUsAySnp, 3, 300);
		
		if(CQMARnHANvxf == 0)
			CQSjUsAySnp.sq_PlaySound("ENVIOUSKISS_CAST")
		return true;
	case 0:	
		sq_AddDrawOnlyAniFromParent(CQSjUsAySnp, "passiveobject/changqing_751675335_new/atpriest/animation/atenviouskiss/heartstart_02.ani", 50, 1, 0);
		if(CQSjUsAySnp.isMyControlObject())
		{
			local CQnuDEicx = CQSjUsAySnp.sq_GetBonusRateWithPassive(SKILL_ENVIOUSKISS, STATE_ENVIOUSKISS, 0,1.0);
			local CQGmYLY8J8m = CQSjUsAySnp.sq_GetIntData(SKILL_ENVIOUSKISS, 0);					
			local CQhTV87X = CQSjUsAySnp.sq_GetIntData(SKILL_ENVIOUSKISS, 3);					
			local CQq7WvseOO = CQSjUsAySnp.sq_GetIntData(SKILL_ENVIOUSKISS, 4);					
			
			CQSjUsAySnp.sq_StartWrite();
			CQSjUsAySnp.sq_WriteDword(SKILL_ENVIOUSKISS);
			CQSjUsAySnp.sq_WriteDword(CQnuDEicx);
			CQSjUsAySnp.sq_WriteDword(CQGmYLY8J8m);
			CQSjUsAySnp.sq_WriteDword(CQhTV87X);
			CQSjUsAySnp.sq_WriteDword(CQq7WvseOO);
			CQSjUsAySnp.sq_WriteDword(CQSjUsAySnp.sq_GetIntData(SKILL_ENVIOUSKISS, 9));		
			CQSjUsAySnp.sq_WriteDword(CQSjUsAySnp.sq_GetIntData(SKILL_ENVIOUSKISS, 12));	
			CQSjUsAySnp.sq_WriteDword(CQSjUsAySnp.sq_GetIntData(SKILL_ENVIOUSKISS, 8));		
			CQSjUsAySnp.sq_SendCreatePassiveObjectPacket(24382, 0, 50, 0, 80);
		}
		return true;
	}
	return true;
}

function onProcCon_EnviousKiss(CQKVViml4)
{
	if(!CQKVViml4) return;
	local CQTDrJR5bQs = CQKVViml4.getSkillSubState();
	
}


function po_setState_EnviousKiss(CQsF76Va, CQ6pIxIqk4, CQeQlyq4imv5)
{
    switch(CQ6pIxIqk4)
    {
    case 11:
		setCurrentAnimationFromCutomIndex(CQsF76Va, 152);
		changeObjectAnimationSize(CQsF76Va, CQsF76Va.getVar().get_vector(5)*0.01);
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ENVIOUSKISS, po_setState_EnviousKiss);


function po_onEndCurrentAni_EnviousKiss(CQXzLG2H8)
{
    local CQx9q3FoQ2w = CQXzLG2H8.getState();
    switch(CQx9q3FoQ2w)
    {
    case 12:
        if(CQXzLG2H8.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQXzLG2H8);
        break;
    default:
        if(CQXzLG2H8.isMyControlObject())
            CQXzLG2H8.addSetStatePacket(CQx9q3FoQ2w + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ENVIOUSKISS, po_onEndCurrentAni_EnviousKiss);


function po_procAppend_EnviousKiss(CQPNKlth)
{
    local CQ9Gqrz1cD = CQPNKlth.getState();
    switch(CQ9Gqrz1cD)
    {
    case 11:
		local CQtE3S4Dsdfv = CQPNKlth.getVar("target").get_obj_vector(0);
		local CQBwp1Gbg = CQPNKlth.getVar("pos").get_vector(0);
		local CQvcgjbftAl = CQPNKlth.getVar("pos").get_vector(1);
		local CQDfFw9V = CQPNKlth.getYPos();
		local CQR1bPZtnr = CQtE3S4Dsdfv ? CQtE3S4Dsdfv.getYPos():CQPNKlth.getYPos();
		
		local CQiJNBEcAONE = CQPNKlth.getCurrentAnimation();
		local CQ1sbgn76 = sq_GetCurrentTime(CQiJNBEcAONE);
		local CQUrBqfOoQ6 = (900.0/(CQPNKlth.getVar().get_vector(6)*0.01 + 1.0)).tointeger();
		local CQHYtsAe = sq_GetUniformVelocity(CQBwp1Gbg, CQvcgjbftAl, CQ1sbgn76, CQUrBqfOoQ6);
		local CQjR9Ce7w4 = sq_GetUniformVelocity(CQDfFw9V, CQR1bPZtnr, CQ1sbgn76, CQUrBqfOoQ6);
		sq_setCurrentAxisPos(CQPNKlth, 0, CQHYtsAe);
		sq_setCurrentAxisPos(CQPNKlth, 1, CQjR9Ce7w4);
		if(CQ1sbgn76 > CQUrBqfOoQ6 && CQPNKlth.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQPNKlth);
        break;
    }
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ENVIOUSKISS, po_procAppend_EnviousKiss);


function po_onAttack_EnviousKiss(CQQ2PdkLH, CQL3zn1afGr, CQlLZEST, CQIOwLr33n)
{
	if(!CQQ2PdkLH || CQIOwLr33n)	return false;
	if(!CQL3zn1afGr.isObjectType(17) || CQQ2PdkLH.getVar("Bool").getBool(0)) 	return false;
	CQQ2PdkLH.getVar("Bool").setBool(0, true);
	sq_AddDrawOnlyAniFromParent(CQQ2PdkLH, "passiveobject/changqing_751675335_new/atpriest/animation/atenviouskiss/heartend_normal.ani", 0 ,0 ,0);
	local CQ7tZ86HbDgt = CQQ2PdkLH.getTopCharacter();
	CQ7tZ86HbDgt = sq_GetCNRDObjectToCharacter(CQ7tZ86HbDgt);
	if(CQ7tZ86HbDgt)
	{
		CQ7tZ86HbDgt.getVar("EnviousKissTarget").clear_obj_vector();
		CQ7tZ86HbDgt.getVar("EnviousKissTarget").push_obj_vector(CQL3zn1afGr);
		
		local CQrbwvJmZ = "character/atpriest/_4temptress/enviouskiss/ap_enviouskiss.nut";
		local CQCj4iogjvx = CNSquirrelAppendage.sq_AppendAppendage(CQL3zn1afGr, CQ7tZ86HbDgt, SKILL_ENVIOUSKISS, false, CQrbwvJmZ, true);
		CQCj4iogjvx.getAppendageInfo().setValidTime(CQQ2PdkLH.getVar().get_vector(3));
		CQCj4iogjvx.getVar("info").clear_vector();
		CQCj4iogjvx.getVar("info").push_vector(CQQ2PdkLH.getVar().get_vector(2));
		
		local CQrbwvJmZ = "character/atpriest/_4temptress/enviouskiss/ap_enviouskisshold.nut";
		local CQPXj58i7 = CNSquirrelAppendage.sq_AppendAppendage(CQL3zn1afGr, CQ7tZ86HbDgt, SKILL_ENVIOUSKISS, false, CQrbwvJmZ, true);
		CQPXj58i7.getAppendageInfo().setValidTime(CQQ2PdkLH.getVar().get_vector(2));
		sq_HoldAndDelayDie(CQL3zn1afGr, CQ7tZ86HbDgt, true, true, true, 0, 0, ENUM_DIRECTION_NEUTRAL, CQPXj58i7);
	}
	
	
	if(CQQ2PdkLH.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQQ2PdkLH);
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ENVIOUSKISS, po_onAttack_EnviousKiss);
