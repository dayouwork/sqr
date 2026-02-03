
function checkExecutableSkill_MystFlare(CQgnEkA9)
{
	if (!CQgnEkA9) return false;
	local CQoj4eeC6o = CQgnEkA9.sq_IsUseSkill(SKILL_MYSTFLARE);
	
	if (CQoj4eeC6o)
	{
		CQgnEkA9.sq_IntVectClear();
		CQgnEkA9.sq_IntVectPush(CQgnEkA9.getState() == 6 ? 2:0);
		CQgnEkA9.sq_AddSetStatePacket(STATE_MYSTFLARE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_MystFlare(CQ25EAk)
{
	if (!CQ25EAk) return false;
	return true;
}

function onSetState_MystFlare(CQ3hMmVS, CQT8P2L, CQtZ6jnwihL, CQGN99FwlJE)
{
	if(!CQ3hMmVS) return;
	local CQvYIH4TCWE = CQ3hMmVS.sq_GetVectorData(CQtZ6jnwihL, 0);
	CQ3hMmVS.setSkillSubState(CQvYIH4TCWE);
	local CQDRT4G4 = sq_GetSkillLevel(CQ3hMmVS, SKILL_MYSTFLARE);
	CQ3hMmVS.getVar("MirageSub").setBool(0, true);

	CQ3hMmVS.sq_StopMove();
	CQ3hMmVS.sq_ZStop();
	switch(CQvYIH4TCWE)
	{
	case 0:
		CQ3hMmVS.sq_PlaySound("DL_MYSTFLARE");
		CQ3hMmVS.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_MYSTFLARE][0]);
		
		CQ3hMmVS.getVar("DemonicLancerDamagers").clear_obj_vector();
		CQ3hMmVS.getVar("MirageInfo").clear_vector();
		CQ3hMmVS.getVar("MirageInfo").push_vector(CQ3hMmVS.sq_GetBonusRateWithPassive(SKILL_MYSTFLARE, STATE_MYSTFLARE, 0,1.0));
		CQ3hMmVS.getVar("MirageInfo").push_vector(CQ3hMmVS.sq_GetBonusRateWithPassive(SKILL_MYSTFLARE, STATE_MYSTFLARE, 1,1.0));
		CQ3hMmVS.getVar("MirageInfo").push_vector(CQ3hMmVS.sq_GetIntData(SKILL_MYSTFLARE, 3));
		break;
	case 1:	
		CQ3hMmVS.sq_PlaySound("MYSTFLARE_WARP");
		CQ3hMmVS.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_MYSTFLARE][1]);
		CQ3hMmVS.sq_SetCurrentAttackInfo(ATK_9_MYSTFLARESHOCKWAVE);
		local CQR2KznEo8 = sq_GetCurrentAttackInfo(CQ3hMmVS);
		sq_SetAddWeaponDamage(CQR2KznEo8, true);
		CQ3hMmVS.sq_SetCurrentAttackBonusRate(CQ3hMmVS.sq_GetBonusRateWithPassive(SKILL_MYSTFLARE, STATE_MYSTFLARE, 0,1.0));
		
		local CQiKqWd = CQ3hMmVS.getCurrentAnimation();
		sq_ClearAttackBox(CQiKqWd);		
		sq_AddAttackBox(CQiKqWd, 20, -30, -30, 180, 60, 390);
		CQ3hMmVS.getVar("DemonicLancerDamagers").clear_obj_vector();
		
		CQ3hMmVS.getVar("Pos").clear_vector();
		CQ3hMmVS.getVar("Pos").push_vector(CQ3hMmVS.getXPos());
		CQ3hMmVS.getVar("Pos").push_vector(sq_GetDistancePos(CQ3hMmVS.getXPos(), CQ3hMmVS.getDirection(), 470));
		
		sq_AddDrawOnlyAniFromParent(CQ3hMmVS, "passiveobject/changqing_751675335_new/demoniclancer/animation/mystflare/mystflare_slash1.ani", 0 ,0 , 60);
		sq_AddDrawOnlyAniFromParent(CQ3hMmVS, "character/demoniclancer/effect/animation/mystflare/mystflare_att_start_eff_smoke1.ani", 0 ,0 , 40);
		sq_AddDrawOnlyAniFromParent(CQ3hMmVS, "character/demoniclancer/effect/animation/mystflare/mystflare_att_start_eff_dust1.ani", 0 ,0 ,0);
		sq_AddDrawOnlyAniFromParent(CQ3hMmVS, "character/demoniclancer/effect/animation/mystflare/mystflare_dust.ani", 0 ,0 ,0);
		
		if(!CQ3hMmVS.isMyControlObject())	break;
		destroyObjectByVar(CQ3hMmVS, "backPool");
		local CQ1I3DXhQ = sq_AddDrawOnlyAniFromParent(CQ3hMmVS, "character/demoniclancer/effect/animation/mystflare/mystflare_bg_eff.ani", 0,0 ,0);
		sq_moveWithParent(CQ3hMmVS, CQ1I3DXhQ);
		CQ3hMmVS.getVar("backPool").push_obj_vector(CQ1I3DXhQ);
		
		sq_SetMyShake(CQ3hMmVS, 10, 120);
		sq_flashScreen(CQ3hMmVS,0, 60, 180, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		
		local CQUWp2aGMTQ = CQ3hMmVS.getVar("flashobj");
		local CQHv2kUi = sq_flashScreen(CQ3hMmVS, 80,10000,240, 230, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		CQUWp2aGMTQ.setObject(0,CQHv2kUi);
		
		CQ3hMmVS.sq_StartWrite();
		CQ3hMmVS.sq_WriteDword(SKILL_MYSTFLARE);
		CQ3hMmVS.sq_WriteDword(1);
		CQ3hMmVS.sq_WriteDword(CQ3hMmVS.sq_GetBonusRateWithPassive(SKILL_MYSTFLARE, STATE_MYSTFLARE, 1,1.0));
		CQ3hMmVS.sq_WriteDword(CQ3hMmVS.sq_GetIntData(SKILL_MYSTFLARE, 3));
		CQ3hMmVS.sq_WriteDword(CQiKqWd.getDelaySum(false));
		CQ3hMmVS.sq_SendCreatePassiveObjectPacket(24384, 0, 0, 0, 0);
		break;
	case 2:	
		CQ3hMmVS.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_MYSTFLARE][2]);
		CQ3hMmVS.getVar("DemonicLancerDamagers").clear_obj_vector();
		CQ3hMmVS.getVar("MirageInfo").clear_vector();
		CQ3hMmVS.getVar("MirageInfo").push_vector(CQ3hMmVS.sq_GetBonusRateWithPassive(SKILL_MYSTFLARE, STATE_MYSTFLARE, 0,1.0));
		CQ3hMmVS.getVar("MirageInfo").push_vector(CQ3hMmVS.sq_GetBonusRateWithPassive(SKILL_MYSTFLARE, STATE_MYSTFLARE, 1,1.0));
		CQ3hMmVS.getVar("MirageInfo").push_vector(CQ3hMmVS.sq_GetIntData(SKILL_MYSTFLARE, 3));
		break;
	case 3:	
		CQ3hMmVS.sq_PlaySound("MYSTFLARE_WARP");
		CQ3hMmVS.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_MYSTFLARE][3]);
		CQ3hMmVS.sq_SetCurrentAttackInfo(ATK_9_MYSTFLARESHOCKWAVE);
		local CQR2KznEo8 = sq_GetCurrentAttackInfo(CQ3hMmVS);
		sq_SetAddWeaponDamage(CQR2KznEo8, true);
		CQ3hMmVS.sq_SetCurrentAttackBonusRate(CQ3hMmVS.sq_GetBonusRateWithPassive(SKILL_MYSTFLARE, STATE_MYSTFLARE, 0,1.0));
		
		local CQiKqWd = CQ3hMmVS.getCurrentAnimation();
		sq_ClearAttackBox(CQiKqWd);		
		sq_AddAttackBox(CQiKqWd, 20, -30, -30, 180, 60, 390);
		CQ3hMmVS.getVar("DemonicLancerDamagers").clear_obj_vector();
		
		local CQ44FNeSt = CQ3hMmVS.getZPos();
		local CQQZvhktZGT = PI/2.5;
		local CQIABQ1d = (tan(CQQZvhktZGT)*CQ44FNeSt).tointeger();
		
		CQ3hMmVS.getVar("Pos").clear_vector();
		CQ3hMmVS.getVar("Pos").push_vector(CQ3hMmVS.getXPos());
		CQ3hMmVS.getVar("Pos").push_vector(sq_GetDistancePos(CQ3hMmVS.getXPos(), CQ3hMmVS.getDirection(), CQIABQ1d));
		CQ3hMmVS.getVar("Pos").push_vector(CQ3hMmVS.getZPos());
		
		local CQQZvhktZGT = PI/2.5 + PI/2 + PI;
		sq_AddDrawOnlyAniFromParent(CQ3hMmVS, "passiveobject/changqing_751675335_new/demoniclancer/animation/mystflare/mystflare_slash1.ani", 0 ,0 , 60).setCustomRotate(true, CQQZvhktZGT);;
		sq_AddDrawOnlyAniFromParent(CQ3hMmVS, "character/demoniclancer/effect/animation/mystflare/mystflare_att_start_eff_smoke1.ani", 0 ,0 , 40).setCustomRotate(true, CQQZvhktZGT);;
		sq_AddDrawOnlyAniFromParent(CQ3hMmVS, "character/demoniclancer/effect/animation/mystflare/mystflare_att_start_eff_dust1.ani", 0 ,0 ,0);
		sq_AddDrawOnlyAniFromParent(CQ3hMmVS, "character/demoniclancer/effect/animation/mystflare/mystflare_dust.ani", 0 ,0 ,0);
		
		if(!CQ3hMmVS.isMyControlObject())	break;
		destroyObjectByVar(CQ3hMmVS, "backPool");
		local CQ1I3DXhQ = sq_AddDrawOnlyAniFromParent(CQ3hMmVS, "character/demoniclancer/effect/animation/mystflare/mystflare_air_bg_eff.ani", 0,0 ,0);
		sq_moveWithParent(CQ3hMmVS, CQ1I3DXhQ);
		CQ3hMmVS.getVar("backPool").push_obj_vector(CQ1I3DXhQ);
		
		sq_SetMyShake(CQ3hMmVS, 10, 120);
		sq_flashScreen(CQ3hMmVS,0, 60, 180, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		
		local CQUWp2aGMTQ = CQ3hMmVS.getVar("flashobj");
		local CQHv2kUi = sq_flashScreen(CQ3hMmVS, 80,10000,240, 230, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		CQUWp2aGMTQ.setObject(0,CQHv2kUi);
		
		CQ3hMmVS.sq_StartWrite();
		CQ3hMmVS.sq_WriteDword(SKILL_MYSTFLARE);
		CQ3hMmVS.sq_WriteDword(1);
		CQ3hMmVS.sq_WriteDword(CQ3hMmVS.sq_GetBonusRateWithPassive(SKILL_MYSTFLARE, STATE_MYSTFLARE, 1,1.0));
		CQ3hMmVS.sq_WriteDword(CQ3hMmVS.sq_GetIntData(SKILL_MYSTFLARE, 3));
		CQ3hMmVS.sq_WriteDword(CQiKqWd.getDelaySum(false));
		CQ3hMmVS.sq_SendCreatePassiveObjectPacket(24384, 0, 0, 0, 0);
		break;
	}
	DemonicLancerSetStaticSpeed(CQ3hMmVS);
}

function onEndState_MystFlare(CQACOaoIwX, CQdSzZv)
{
	if(!CQACOaoIwX) return;
	destroyObjectByVar(CQACOaoIwX, "backPool");
	
	if(CQdSzZv != STATE_MYSTFLARE && CQACOaoIwX.isMyControlObject())
	{
		local CQyiZ98kf = CQACOaoIwX.getVar("flashobj").getObject(0);
		if(CQyiZ98kf)
		{
			local CQNmwbLKILx = sq_GetCNRDObjectToFlashScreen(CQyiZ98kf);
			if(CQNmwbLKILx)
				CQNmwbLKILx.fadeOut();
		}
	}
}

function onEndCurrentAni_MystFlare(CQbT4oqE)
{
	if(!CQbT4oqE) return;
	if(!CQbT4oqE.isMyControlObject()) return;
	local CQF7EKgmbQ = CQbT4oqE.getSkillSubState();
	switch(CQF7EKgmbQ)
	{
	case 1:
	case 3:
		CQbT4oqE.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQbT4oqE.sq_IntVectClear();
		CQbT4oqE.sq_IntVectPush(CQF7EKgmbQ + 1);
		CQbT4oqE.sq_AddSetStatePacket(STATE_MYSTFLARE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
	
}

function onProc_MystFlare(CQgV47N)
{
	if(!CQgV47N) return;
	local CQoDEcPGk = CQgV47N.getSkillSubState();
	switch(CQoDEcPGk)
	{
	case 1:
	case 3:
		local CQ2ojuwiDi8 = CQgV47N.getVar("Pos").get_vector(0);
		local CQmQGGjR = CQgV47N.getVar("Pos").get_vector(1);
		local CQHwn4GNQR = sq_GetCurrentAnimation(CQgV47N);
		local CQjxMzyuNyG = CQHwn4GNQR.getDelaySum(0, 1);
		local CQEduWxY = CQgV47N.sq_GetStateTimer();
		local CQ4MdD59ad = sq_GetUniformVelocity(CQ2ojuwiDi8, CQmQGGjR, CQEduWxY, CQjxMzyuNyG);
		if(CQgV47N.isMovablePos(CQ4MdD59ad, CQgV47N.getYPos()))
			sq_setCurrentAxisPos(CQgV47N, 0, CQ4MdD59ad);
		if(CQoDEcPGk == 3)
			sq_setCurrentAxisPos(CQgV47N, 2, sq_GetUniformVelocity(CQgV47N.getVar("Pos").get_vector(2), 0, CQEduWxY, CQjxMzyuNyG));
		break;
	}
}

function onAttack_MystFlare(CQQHy2H, CQIadkurWX3, CQ7eAefz, CQrccPCXne)
{
	if(!CQQHy2H || CQrccPCXne)	return false;
	local CQCfXNs = CQQHy2H.getSkillSubState();
	CQQHy2H.getVar("DemonicLancerDamagers").push_obj_vector(CQIadkurWX3);
	
	if(CQIadkurWX3.isObjectType(17) && sq_IsHoldable(CQQHy2H,CQIadkurWX3))
	{
		local CQc1ehmQT = CNSquirrelAppendage.sq_AppendAppendage(CQIadkurWX3, CQQHy2H, SKILL_MYSTFLARE, false, "character/demoniclancer/2_vanguard/mystflare/ap_mystflare.nut", true);
		if(CQc1ehmQT)
			sq_HoldAndDelayDie(CQIadkurWX3, CQQHy2H, true, true, true, 150, 200, ENUM_DIRECTION_NEUTRAL, CQc1ehmQT);
		
		local CQAJ6qR5oEK = CQQHy2H.getVar("passiveObjectMystFlare").get_obj_vector(0);
		CQAJ6qR5oEK = sq_GetCNRDObjectToCollisionObject(CQAJ6qR5oEK);
		if(CQAJ6qR5oEK)
			CQAJ6qR5oEK.getVar("damager").push_obj_vector(CQIadkurWX3);
	}
	
	return true;
}

function onKeyFrameFlag_MystFlare(CQdssIVK, CQyr6Vrpwh)
{
	if (!CQdssIVK) return false;
	local CQNvafT = sq_GetSkillLevel(CQdssIVK, SKILL_MYSTFLARE);
	local CQbgkU22d = CQdssIVK.getSkillSubState();
	switch(CQyr6Vrpwh)
	{
	case 405:
		if(CQdssIVK.isMyControlObject())	sq_SetMyShake(CQdssIVK, 8, 150);
		break;
	case 403:
		onEndState_MystFlare(CQdssIVK, 0);
		if(CQdssIVK.isMyControlObject() && CQbgkU22d == 2) sq_SetMyShake(CQdssIVK, 8, 150);
		break;
	case 402:
		sq_CreateDrawOnlyObject(CQdssIVK, "character/demoniclancer/effect/animation/mystflare/mystflare_att_finish_eff_dust4.ani", ENUM_DRAWLAYER_NORMAL, true);
		break;
	}
	return true;
}

function onProcCon_MystFlare(CQF3JaFFsRa)
{
	if(!CQF3JaFFsRa) return;
	ForceUse_DemonicLancerMirage(CQF3JaFFsRa);	
}


function po_setCustomData_MystFlare(CQgLmZtn, CQoO29zRtV)
{
	local CQ2PivL = CQoO29zRtV.readDword();			
	if(CQ2PivL == 0)
	{
		local CQmy1opyj = CQoO29zRtV.readDword();		
		local CQJniKbYSXQ = CQoO29zRtV.readDword();			
		
		CQgLmZtn.getVar().push_vector(CQoO29zRtV.readDword());	
		CQgLmZtn.getVar().push_vector(CQoO29zRtV.readDword());	
		CQgLmZtn.getVar().push_vector(CQoO29zRtV.readDword());	
		
		local CQkjRT9B = CQoO29zRtV.readFloat();			
		CQgLmZtn.getVar().setFloat(0, CQkjRT9B);				
		if(CQgLmZtn.isMyControlObject())
		{
			local CQa5SrZPqe = sq_GetGlobalIntVector();
			sq_IntVectorClear(CQa5SrZPqe);
			sq_IntVectorPush(CQa5SrZPqe, CQJniKbYSXQ);
			CQgLmZtn.addSetStatePacket(10 + CQmy1opyj, CQa5SrZPqe, STATE_PRIORITY_AUTO, false, "");
		}
	}
	else if(CQ2PivL == 1)	
	{
		local CQ5XYSE = CQgLmZtn.getParent();
		if(!CQ5XYSE) 
		{
			if(CQgLmZtn.isMyControlObject()) 
				sq_SendDestroyPacketPassiveObject(CQgLmZtn);
			return;
		}
		CQ5XYSE.getVar("passiveObjectMystFlare").clear_obj_vector();
		CQ5XYSE.getVar("passiveObjectMystFlare").push_obj_vector(CQgLmZtn);
		
		local CQwAVMh8x = sq_GetCustomAttackInfo(CQgLmZtn, 26);
		sq_SetCurrentAttackBonusRate(CQwAVMh8x, CQoO29zRtV.readDword());
		sq_SetCurrentAttackInfo(CQgLmZtn, CQwAVMh8x);
		
		CQgLmZtn.getVar().push_vector(CQoO29zRtV.readDword());	
		CQgLmZtn.getVar().push_vector(CQoO29zRtV.readDword());	
		
		if(CQgLmZtn.isMyControlObject())
			CQgLmZtn.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
	
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_MYSTFLARE, po_setCustomData_MystFlare);


function po_setState_MystFlare(CQOuWjMZ, CQ8U8wAsfJ, CQWTrOe)
{
	local CQV77Bk43 = CQOuWjMZ.getTopCharacter();
	if(!CQV77Bk43) 
	{
		if(CQOuWjMZ.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQOuWjMZ);
		return;
	}
    switch(CQ8U8wAsfJ)
    {
    case 20:
        CQOuWjMZ.setTimeEvent(0, CQOuWjMZ.getVar().get_vector(1) - 50, 1, false);
        break;
    case 10:
        DemonicLancerPassiveObjectSetAlpha(CQOuWjMZ, CQWTrOe, CQV77Bk43, ANI_9_MYSTFLARE_CAST_BODY + 75);
        break;
    case 11:
        DemonicLancerPassiveObjectSetAlpha(CQOuWjMZ, CQWTrOe, CQV77Bk43, ANI_9_MYSTFLARE_ATT_BODY + 75);
		local CQYVIR1JbNr = CQOuWjMZ.getCurrentAnimation();
		sq_ClearAttackBox(CQYVIR1JbNr);		
		sq_AddAttackBox(CQYVIR1JbNr, 20, -30, -30, 180, 60, 390);
		
		CQOuWjMZ.getVar("Pos").clear_vector();
		CQOuWjMZ.getVar("Pos").push_vector(CQOuWjMZ.getXPos());
		CQOuWjMZ.getVar("Pos").push_vector(sq_GetDistancePos(CQOuWjMZ.getXPos(), CQOuWjMZ.getDirection(), 470));
		
		sq_AddDrawOnlyAniFromParent(CQOuWjMZ, "passiveobject/changqing_751675335_new/demoniclancer/animation/mystflare/mystflare_slash1.ani", 0 ,0 , 60);
		sq_AddDrawOnlyAniFromParent(CQOuWjMZ, "character/demoniclancer/effect/animation/mystflare/mystflare_att_start_eff_smoke1.ani", 0 ,0 , 40);
		sq_AddDrawOnlyAniFromParent(CQOuWjMZ, "character/demoniclancer/effect/animation/mystflare/mystflare_att_start_eff_dust1.ani", 0 ,0 ,0);
		sq_AddDrawOnlyAniFromParent(CQOuWjMZ, "character/demoniclancer/effect/animation/mystflare/mystflare_dust.ani", 0 ,0 ,0);
		
		local CQSDlmuq = sq_GetCustomAttackInfo(CQOuWjMZ, 45);
		sq_SetCurrentAttackBonusRate(CQSDlmuq, CQOuWjMZ.getVar().get_vector(0));
		sq_SetAddWeaponDamage(CQSDlmuq, true);
		sq_SetCurrentAttackInfo(CQOuWjMZ, CQSDlmuq);
		
		if(CQOuWjMZ.isMyControlObject())
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_MYSTFLARE);
			sq_BinaryWriteDword(1);
			sq_BinaryWriteDword(CQOuWjMZ.getVar().get_vector(1));
			sq_BinaryWriteDword(CQOuWjMZ.getVar().get_vector(2)); 
			sq_BinaryWriteDword(CQYVIR1JbNr.getDelaySum(false));
			sq_SendCreatePassiveObjectPacket(CQOuWjMZ, 24384, 0, 0, 0, 0, CQOuWjMZ.getDirection());
		}
			
		for(local CQfoLscjky = 0; CQfoLscjky < CQV77Bk43.getVar("DemonicLancerDamagers").get_obj_vector_size(); CQfoLscjky++)
		{
			local CQuqqX6 = CQV77Bk43.getVar("DemonicLancerDamagers").get_obj_vector(CQfoLscjky);
			CQuqqX6 = sq_GetCNRDObjectToCollisionObject(CQuqqX6);
			if(!CQuqqX6) continue;
			sq_AddHitObject(CQOuWjMZ, CQuqqX6);
			CQV77Bk43.getVar("DemonicLancerDamagers").remove_obj_vector(CQuqqX6);
		}
        break;
    case 12:
        sq_AddDrawOnlyAniFromParent(CQOuWjMZ, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 40);
		if(CQOuWjMZ.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQOuWjMZ);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_MYSTFLARE, po_setState_MystFlare);


function po_procAppend_MystFlare(CQMl3dJoV)
{
    local CQn8pninQWx = CQMl3dJoV.getState();
    switch(CQn8pninQWx)
    {
    case 11:
		local CQGB3pvM = CQMl3dJoV.getVar("Pos").get_vector(0);
		local CQhNpLVDxl = CQMl3dJoV.getVar("Pos").get_vector(1);
		local CQpGg7I = CQMl3dJoV.getCurrentAnimation();
		local CQ3EFYqd1 = CQpGg7I.getDelaySum(0, 1);
		local CQqwbigVWk8 = sq_GetCurrentTime(CQpGg7I);
		local CQKxNHBP = sq_GetUniformVelocity(CQGB3pvM, CQhNpLVDxl, CQqwbigVWk8, CQ3EFYqd1);
		sq_setCurrentAxisPos(CQMl3dJoV, 0, CQKxNHBP);
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_MYSTFLARE, po_procAppend_MystFlare);


function po_onKeyFrameFlag_MystFlare(CQTdt5OxhJ, CQs19xl)
{
	local CQ5Jtt3Z = CQTdt5OxhJ.getVar().getFloat(0);
	local CQzs9FFeoN = CQTdt5OxhJ.getState();
	switch(CQs19xl)
	{
	case 405:
		if(CQTdt5OxhJ.isMyControlObject())	sq_SetMyShake(CQTdt5OxhJ, 8, 150);
		break;
	case 403:
		destroyObjectByVar(CQTdt5OxhJ, "backPool");
		break;
	case 402:
		sq_CreateDrawOnlyObject(CQTdt5OxhJ, "character/demoniclancer/effect/animation/mystflare/mystflare_att_finish_eff_dust4.ani", ENUM_DRAWLAYER_NORMAL, true);
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_MYSTFLARE,po_onKeyFrameFlag_MystFlare);


function po_onTimeEvent_MystFlare(CQOrP3yTB, CQ8YzTx4zy4, CQWRZr5a)
{
    switch(CQ8YzTx4zy4)
    {
    case 0:	
        for(local CQV2wAEmdx = 0; CQV2wAEmdx < CQOrP3yTB.getVar("damager").get_obj_vector_size(); CQV2wAEmdx++)
		{
			local CQYK5Mn = CQOrP3yTB.getVar("damager").get_obj_vector(CQV2wAEmdx);
			CQYK5Mn = sq_GetCNRDObjectToActiveObject(CQYK5Mn);
			if(!CQYK5Mn) continue;
			local CQSIajdH2 = 50;
			if(CQYK5Mn.isInDamagableState(CQOrP3yTB))
			{
				sq_SendHitObjectPacket(CQOrP3yTB, CQYK5Mn, 0, 0, CQSIajdH2);
				sq_AddDrawOnlyAniFromParent(CQYK5Mn, "passiveobject/changqing_751675335_new/demoniclancer/animation/mystflare/mystflare_att_eff.ani", 0 ,0 ,CQSIajdH2);
			}
		}
		CQOrP3yTB.setTimeEvent(1, 200, 1, false);
        break;
    case 1:
        if(CQOrP3yTB.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQOrP3yTB);
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_MYSTFLARE, po_onTimeEvent_MystFlare);


function po_onEndCurrentAni_MystFlare(CQfW4QXivlK)
{
    local CQuvEOag = CQfW4QXivlK.getState();
    switch(CQuvEOag)
    {
    case 12:
        
        break;
    default:
        if(CQfW4QXivlK.isMyControlObject())
            CQfW4QXivlK.addSetStatePacket(CQuvEOag + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_MYSTFLARE, po_onEndCurrentAni_MystFlare);


function po_onAttack_MystFlare(CQMgjBUMjL, CQnhHRM, CQG4UmSv7, CQhXMardq1a)
{
	local CQpAuXTV = CQMgjBUMjL.getState();
    switch(CQpAuXTV)
    {
    case 11:
		if(CQnhHRM.isObjectType(17) && sq_IsHoldable(CQMgjBUMjL,CQnhHRM))
		{
			local CQ3ufd2Wxi = CNSquirrelAppendage.sq_AppendAppendage(CQnhHRM, CQMgjBUMjL, SKILL_MYSTFLARE, false, "character/demoniclancer/2_vanguard/mystflare/ap_mystflare.nut", true);
			if(CQ3ufd2Wxi)
				sq_HoldAndDelayDie(CQnhHRM, CQMgjBUMjL, true, true, true, 150, 200, ENUM_DIRECTION_NEUTRAL, CQ3ufd2Wxi);
			
			local CQqUubD = CQMgjBUMjL.getVar("passiveObjectMystFlare").get_obj_vector(0);
			CQqUubD = sq_GetCNRDObjectToCollisionObject(CQqUubD);
			if(CQqUubD)
				CQqUubD.getVar("damager").push_obj_vector(CQnhHRM);
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(STATE_MYSTFLARE, po_onAttack_MystFlare);
