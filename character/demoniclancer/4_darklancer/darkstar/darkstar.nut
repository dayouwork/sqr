
function checkExecutableSkill_DarkStar(CQk8oOi4E)
{
	if (!CQk8oOi4E) return false;
	local CQi1iWPdoS = CQk8oOi4E.sq_IsUseSkill(SKILL_DARKSTAR);
	
	if (CQi1iWPdoS)
	{
		CQk8oOi4E.sq_AddSetStatePacket(STATE_DARKSTAR, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_DarkStar(CQmBH2G8PK)
{
	if (!CQmBH2G8PK) return false;
	return true;
}

function onSetState_DarkStar(CQy78UHcA, CQNBOau8, CQbFzZYZoQ, CQFpO97)
{
	if(!CQy78UHcA) return;
	CQy78UHcA.sq_StopMove();
	CQy78UHcA.sq_SetCurrentAnimation(ANI_9_DARKSTARCASTING_BODY);
	CQy78UHcA.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DarkStar(CQgQzvKlw)
{
	if(!CQgQzvKlw) return;
	if(!CQgQzvKlw.isMyControlObject()) return;
	CQgQzvKlw.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_DarkStar(CQozLooLHmW, CQ29QKRa)
{
	if (!CQozLooLHmW) return false;
	local CQmN46Vqs2 = sq_GetSkillLevel(CQozLooLHmW, SKILL_DARKSTAR);
	
	local CQJGEcI = CQozLooLHmW.getObjectManager();
	local CQkEjuqHt = CQJGEcI.getFieldYPos(0, 0, ENUM_DRAWLAYER_NORMAL);
	local CQwaGGgo = CQJGEcI.getFieldZPos(0, CQkEjuqHt, ENUM_DRAWLAYER_NORMAL);
	
	switch(CQ29QKRa)
	{
	case 412:	
		if(CQozLooLHmW.isMyControlObject())
		{
			local CQZeh4Bhjv = sq_GetDistancePos(CQozLooLHmW.getXPos(), CQozLooLHmW.getDirection(), 250);	
			local CQzcGzt = CQkEjuqHt;													
			local CQOfnWzD7 = CQwaGGgo;													
			local CQ81MD4bqeu = CQozLooLHmW.getXPos();			
			local CQWKy1Gd = CQozLooLHmW.getYPos();			
			local CQCIdkyVx6 = CQozLooLHmW.getZPos();			
			local CQcWAextEQT = (CQWKy1Gd - CQCIdkyVx6) - (CQzcGzt - CQOfnWzD7);
			local CQAvdPZx = sq_Abs(CQ81MD4bqeu - CQZeh4Bhjv);
			local CQdgPNE7r4 = sq_Atan2( CQcWAextEQT.tofloat(), CQAvdPZx.tofloat());
			
			local CQy3xhn = sq_AddDrawOnlyAniFromParent(CQozLooLHmW, "character/demoniclancer/effect/animation/darkstar/tail1_00.ani", 150, 0, 350);
			sq_moveWithParent(CQozLooLHmW, CQy3xhn);
			CQy3xhn.setCustomRotate(true, CQdgPNE7r4);	
			
			CQozLooLHmW.sq_StartWrite();
			CQozLooLHmW.sq_WriteDword(SKILL_DARKSTAR);
			CQozLooLHmW.sq_WriteDword(0);
			CQozLooLHmW.sq_WriteDword(CQozLooLHmW.sq_GetBonusRateWithPassive(SKILL_DARKSTAR, STATE_DARKSTAR, 0,1.0));
			CQozLooLHmW.sq_WriteDword(CQozLooLHmW.sq_GetIntData(SKILL_DARKSTAR, 3));	
			CQozLooLHmW.sq_WriteDword(CQozLooLHmW.sq_GetIntData(SKILL_DARKSTAR, 1));	
			CQozLooLHmW.sq_WriteDword(CQJGEcI.getFieldZPos(-90, CQozLooLHmW.getYPos(), ENUM_DRAWLAYER_NORMAL));
			
			CQozLooLHmW.sq_WriteFloat(CQdgPNE7r4);
			CQozLooLHmW.sq_SendCreatePassiveObjectPacket(24384, 0, 50, 0, 150);
		}
		break;
	}
	return true;
}


function po_setCustomData_DarkStar(CQNLXqdwb, CQbOeIC6Pg5)
{
	local CQFt6CsL = CQNLXqdwb.getTopCharacter();
	CQFt6CsL = sq_GetCNRDObjectToCharacter(CQFt6CsL);
	if(!CQFt6CsL) 
	{
		if(CQNLXqdwb.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQNLXqdwb);
		return;
	}
	local CQgbafkaiD = CQbOeIC6Pg5.readDword();			
	if(CQgbafkaiD == 0)
	{
		CQNLXqdwb.getVar().push_vector(CQbOeIC6Pg5.readDword());	
		CQNLXqdwb.getVar().push_vector(CQbOeIC6Pg5.readDword());	
		CQNLXqdwb.getVar().push_vector(CQbOeIC6Pg5.readDword());	
		CQNLXqdwb.getVar().push_vector(CQNLXqdwb.getXPos());			
		CQNLXqdwb.getVar().push_vector(sq_GetDistancePos(CQNLXqdwb.getXPos(), CQNLXqdwb.getDirection(), 250));	
		CQNLXqdwb.getVar().push_vector(CQNLXqdwb.getZPos());			
		CQNLXqdwb.getVar().push_vector(CQbOeIC6Pg5.readDword());	
		
		local CQohkU1 = CQbOeIC6Pg5.readFloat();
		CQNLXqdwb.getVar().setFloat(0, CQohkU1);
		CQNLXqdwb.setCustomRotate(true, sq_ToRadian(40.0 + sq_ToDegree(CQohkU1)));
		
		if(CQNLXqdwb.isMyControlObject())
			CQNLXqdwb.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else
	{
		local CQ24aES3Q = CQbOeIC6Pg5.readDword();			
		local CQmZkZrHGAL = sq_GetCustomAttackInfo(CQNLXqdwb, 115);	
		sq_SetCurrentAttackBonusRate(CQmZkZrHGAL, CQ24aES3Q);
		sq_SetCurrentAttackInfo(CQNLXqdwb, CQmZkZrHGAL);
		
		local CQJXJ9TU = sq_GetIntData(CQFt6CsL, SKILL_ENCROACH, 0)*0.001;			
		CQNLXqdwb.getVar("encroach20").setInt(0, (CQ24aES3Q*CQJXJ9TU).tointeger());		
		
		CQNLXqdwb.setCustomRotate(true, sq_ToRadian(40.0 - 90.0));
		if(CQNLXqdwb.isMyControlObject())
			CQNLXqdwb.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKSTAR, po_setCustomData_DarkStar);


function po_setState_DarkStar(CQkSUv2gae, CQwi1oiM1, CQZmiKvuW68)
{
	local CQzTR68v = CQkSUv2gae.getTopCharacter();
	CQzTR68v = sq_GetCNRDObjectToCharacter(CQzTR68v);
	if(!CQzTR68v) 
	{
		if(CQkSUv2gae.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQkSUv2gae);
		return;
	}
	local CQO7DcLdhJ = CQkSUv2gae.getVar().getFloat(0);
    switch(CQwi1oiM1)
    {
    case 10:
		local CQ8Vfyp = sq_GetCustomAni(CQzTR68v, ANI_9_DARKLANCERWEAPON45_BODY);
		sq_Rewind(CQ8Vfyp);
		sq_ClearAttackBox(CQ8Vfyp);		
		CQkSUv2gae.setCurrentAnimation(CQ8Vfyp);
		
		destroyObjectByVar(CQkSUv2gae, "Pool");
		local CQWDSGbW6 = ["1_00.ani", "1_01.ani", "1_02.ani", "1_03.ani", "1_04.ani"];
		foreach(i, str in CQWDSGbW6)
		{
			local CQVoY4B9mGC = "character/demoniclancer/effect/animation/darkstar/thunder" + CQWDSGbW6[i];
			local CQYqVlOC = sq_AddDrawOnlyAniFromParent(CQkSUv2gae, CQVoY4B9mGC, 0, 0, 0);
			sq_moveWithParent(CQkSUv2gae, CQYqVlOC);
			CQYqVlOC.setCustomRotate(true, CQO7DcLdhJ);
			CQkSUv2gae.getVar("Pool").push_obj_vector(CQYqVlOC);
		}
		
        break;
    case 11:
		destroyObjectByVar(CQkSUv2gae, "Pool");
		CQkSUv2gae.setTimeEvent(0, 80, CQkSUv2gae.getVar().get_vector(1), false);
		
        break;
    case 20:
		local CQ8Vfyp = sq_GetCustomAni(CQzTR68v, ANI_9_DARKLANCERWEAPON90_BODY);
		sq_Rewind(CQ8Vfyp);
		sq_ClearAttackBox(CQ8Vfyp);		
		sq_AddAttackBox(CQ8Vfyp, -122, -30, -103, 183, 60, 210);
		CQkSUv2gae.setCurrentAnimation(CQ8Vfyp);
		destroyObjectByVar(CQkSUv2gae, "Pool");
		local CQYqVlOC = sq_AddDrawOnlyAniFromParent(CQkSUv2gae, "character/demoniclancer/effect/animation/darkstar/tail2_00.ani", 0, 0, 0);
		sq_moveWithParent(CQkSUv2gae, CQYqVlOC);
		CQYqVlOC.setCustomRotate(true, sq_ToRadian(-90.0));
		CQkSUv2gae.getVar("Pool").push_obj_vector(CQYqVlOC);
        break;
    case 21:
		local CQ8Vfyp = sq_GetCustomAni(CQzTR68v, ANI_9_DARKLANCERWEAPON90_BODY);
		sq_Rewind(CQ8Vfyp);
		sq_ClearAttackBox(CQ8Vfyp);		
		sq_AddAttackBox(CQ8Vfyp, -122, -30, -103, 183, 60, 210);
		CQkSUv2gae.setCurrentAnimation(CQ8Vfyp);
		
		destroyObjectByVar(CQkSUv2gae, "Pool");
		local CQWDSGbW6 = ["2_00.ani", "2_01.ani", "2_02.ani", "2_03.ani"];
		foreach(i, str in CQWDSGbW6)
		{
			local CQVoY4B9mGC = "character/demoniclancer/effect/animation/darkstar/thunder" + CQWDSGbW6[i];
			local CQYqVlOC = sq_AddDrawOnlyAniFromParent(CQkSUv2gae, CQVoY4B9mGC, 0, 0, 0);
			sq_moveWithParent(CQkSUv2gae, CQYqVlOC);
			CQkSUv2gae.getVar("Pool").push_obj_vector(CQYqVlOC);
		}
		
		sq_AddDrawOnlyAniFromParent(CQkSUv2gae, "character/demoniclancer/effect/animation/darkstar/finishboom_07.ani", 0 ,0 ,0);
		sq_CreateDrawOnlyObject(CQkSUv2gae, "character/demoniclancer/effect/animation/darkstar/finishboom_shockwave.ani", 2, true);
		sq_CreateDrawOnlyObject(CQkSUv2gae, "character/demoniclancer/effect/animation/darkstar/groundcrackbig03_01.ani", 2, true);
		if(!CQkSUv2gae.isMyControlObject()) break;
		sq_SetMyShake(CQkSUv2gae, 5, 140);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKSTAR, po_setState_DarkStar);


function po_onEndCurrentAni_DarkStar(CQhxKNH)
{
    local CQpcqgupj = CQhxKNH.getState();
    switch(CQpcqgupj)
    {
    case 12:
        if(CQhxKNH.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQhxKNH);
        break;
    default:
        if(CQhxKNH.isMyControlObject())
            CQhxKNH.addSetStatePacket(CQpcqgupj + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKSTAR, po_onEndCurrentAni_DarkStar);


function po_procAppend_DarkStar(CQ3f3qcUu6W)
{

    local CQq1pI6g = CQ3f3qcUu6W.getState();
    switch(CQq1pI6g)
    {
    case 10:
		local CQKJgCaFqJ = CQ3f3qcUu6W.getVar().get_vector(3);
		local CQ6sFfU = CQ3f3qcUu6W.getVar().get_vector(4);
		local CQergUfvxmD = CQ3f3qcUu6W.getVar().get_vector(5);
		local CQXYFEVB = CQ3f3qcUu6W.getVar().get_vector(6);
		local CQxRbZIAMR = sq_GetObjectTime(CQ3f3qcUu6W);
		local CQP2B8q = 200;
		sq_setCurrentAxisPos(CQ3f3qcUu6W, 0, sq_GetUniformVelocity(CQKJgCaFqJ, CQ6sFfU, CQxRbZIAMR, CQP2B8q));
		sq_setCurrentAxisPos(CQ3f3qcUu6W, 2, sq_GetUniformVelocity(CQergUfvxmD, CQXYFEVB, CQxRbZIAMR, CQP2B8q));
		if(CQxRbZIAMR > CQP2B8q && CQ3f3qcUu6W.isMyControlObject())
			CQ3f3qcUu6W.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 20:
		local CQxRbZIAMR = sq_GetObjectTime(CQ3f3qcUu6W);
		local CQP2B8q = 100;
		sq_setCurrentAxisPos(CQ3f3qcUu6W, 2, sq_GetUniformVelocity(CQ3f3qcUu6W.getZPos(), 0, CQxRbZIAMR, CQP2B8q));
		if(CQxRbZIAMR > CQP2B8q && CQ3f3qcUu6W.isMyControlObject())
			CQ3f3qcUu6W.addSetStatePacket(21, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 21:
		local CQxRbZIAMR = sq_GetObjectTime(CQ3f3qcUu6W);
		local CQP2B8q = 800;
		if(CQxRbZIAMR > CQP2B8q && CQ3f3qcUu6W.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQ3f3qcUu6W);
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKSTAR, po_procAppend_DarkStar);


function po_onAttack_DarkStar(CQDhOc3, CQf4zyFs, CQuZZGvQlL, CQMPw49)
{
	local CQny4lZJd = CQDhOc3.getState();
    onAttack_AddEncroach_2(CQDhOc3, CQf4zyFs, CQuZZGvQlL, CQMPw49, CQDhOc3.getVar("encroach" + CQny4lZJd.tostring()).getInt(0));	
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKSTAR, po_onAttack_DarkStar);


