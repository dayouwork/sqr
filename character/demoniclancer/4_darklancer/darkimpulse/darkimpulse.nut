
function checkExecutableSkill_DarkImpulse(CQNNgCRTgV6)
{
	if (!CQNNgCRTgV6) return false;
	local CQbGDdV3 = CQNNgCRTgV6.sq_IsUseSkill(SKILL_DARKIMPULSE);
	
	if (CQbGDdV3)
	{
		CQNNgCRTgV6.sq_IntVectClear();
		CQNNgCRTgV6.sq_IntVectPush(0);
		CQNNgCRTgV6.sq_AddSetStatePacket(STATE_DARKIMPULSE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DarkImpulse(CQFEvnIH5r)
{
	if (!CQFEvnIH5r) return false;
	return true;
}

function onSetState_DarkImpulse(CQ2wBET, CQmxtL3gVlc, CQJc98FM, CQkfOYtioL)
{
	if(!CQ2wBET) return;
	local CQa1ziz = CQ2wBET.sq_GetVectorData(CQJc98FM, 0);
	CQ2wBET.setSkillSubState(CQa1ziz);
	local CQ5JOJ4dw = sq_GetSkillLevel(CQ2wBET, SKILL_DARKIMPULSE);

	CQ2wBET.sq_StopMove();
	CQ2wBET.sq_ZStop();
	switch(CQa1ziz)
	{
	case 0:
		CQ2wBET.sq_PlaySound("R_DL_DARK_IMPULSE_01");
		CQ2wBET.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DARKIMPULSE][0]);
		
		DemonicLancerSetStaticSpeed(CQ2wBET);
		local CQwsz5pS119 = CQ2wBET.getVar("DemonicLancerSpeedRate").getFloat(0);
		local CQZrLxbW = sq_AddDrawOnlyAniFromParent(CQ2wBET, "character/demoniclancer/effect/animation/darkimpulse/start/darkstartbodyeffect_05.ani", 0 ,0 ,0);
		CQZrLxbW.getCurrentAnimation().setSpeedRate(CQwsz5pS119);
		break;
	case 1:
		CQ2wBET.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DARKIMPULSE][1]);
		local CQzvQy9xIi = 200;	
		local CQIg4FZChNH = sq_GetDistancePos(CQ2wBET.getXPos(), CQ2wBET.getDirection(), CQzvQy9xIi);
		CQ2wBET.getVar("pos").clear_vector();
		CQ2wBET.getVar("pos").push_vector(CQ2wBET.getXPos());
		CQ2wBET.getVar("pos").push_vector(CQIg4FZChNH);
		CQ2wBET.getVar("pos").push_vector(CQzvQy9xIi);
		
		DemonicLancerSetStaticSpeed(CQ2wBET);
		local CQwsz5pS119 = CQ2wBET.getVar("DemonicLancerSpeedRate").getFloat(0);
		sq_CreateDrawOnlyObject(CQ2wBET, "character/demoniclancer/effect/animation/darkimpulse/jump/dusteffect_01.ani", ENUM_DRAWLAYER_NORMAL, true);
		break;
	case 2:
		CQ2wBET.sq_PlaySound("R_DL_DARK_IMPULSE_02");
		CQ2wBET.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DARKIMPULSE][2]);
		DemonicLancerSetStaticSpeed(CQ2wBET);
		local CQwsz5pS119 = CQ2wBET.getVar("DemonicLancerSpeedRate").getFloat(0);
		
		local CQZrLxbW = sq_AddDrawOnlyAniFromParent(CQ2wBET, "character/demoniclancer/effect/animation/darkimpulse/attack/darkattackbodyeffect_03.ani", 0,0, -150);
		CQZrLxbW.getCurrentAnimation().setSpeedRate(CQwsz5pS119);
		break;
	}
}

function onEndCurrentAni_DarkImpulse(CQ4kWGK)
{
	if(!CQ4kWGK) return;
	if(!CQ4kWGK.isMyControlObject()) return;
	local CQiJJyNQMg = CQ4kWGK.getSkillSubState();
	switch(CQiJJyNQMg)
	{
	case 2:
		CQ4kWGK.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ4kWGK.sq_IntVectClear();
		CQ4kWGK.sq_IntVectPush(CQiJJyNQMg + 1);
		CQ4kWGK.sq_AddSetStatePacket(STATE_DARKIMPULSE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_DarkImpulse(CQdhnjkk)
{
	if(!CQdhnjkk) return;
	local CQy4Mw13Nl = CQdhnjkk.getSkillSubState();
	switch(CQy4Mw13Nl)
	{
	case 1:
		local CQNZyOS = sq_GetCurrentFrameIndex(CQdhnjkk);
		if(CQNZyOS == 0) break;
		local CQbPdBcUJ = CQdhnjkk.getVar("pos").get_vector(0);
		local CQFyAg6gRkm = CQdhnjkk.getVar("pos").get_vector(1);
		local CQ2ucmJGOp = sq_GetCurrentAnimation(CQdhnjkk);
		local CQmUAso = CQ2ucmJGOp.getDelaySum(1, 2);
		local CQJTxXvvn = CQdhnjkk.sq_GetStateTimer() - CQ2ucmJGOp.getDelaySum(0, 0);
		
		local CQk7Xd8NCis = 150;
		local CQaVenIA = sq_GetUniformVelocity(CQbPdBcUJ, CQFyAg6gRkm, CQJTxXvvn, CQmUAso);
		if(CQdhnjkk.isMovablePos(CQaVenIA, CQdhnjkk.getYPos()))
			sq_setCurrentAxisPos(CQdhnjkk, 0, CQaVenIA);
		local CQ5D6pqWFY = (CQk7Xd8NCis*sq_SinTable(sq_GetUniformVelocity(0, 90, CQJTxXvvn, CQ2ucmJGOp.getDelaySum(0, 2)))).tointeger();
		sq_setCurrentAxisPos(CQdhnjkk, 2, CQ5D6pqWFY);
		break;
	case 2:
		local CQ2ucmJGOp = sq_GetCurrentAnimation(CQdhnjkk);
		local CQmUAso = CQ2ucmJGOp.getDelaySum(0, 0);
		local CQJTxXvvn = CQdhnjkk.sq_GetStateTimer();
		local CQ5D6pqWFY = (150*sq_SinTable(sq_GetUniformVelocity(90, 180, CQJTxXvvn, CQmUAso))).tointeger();
		sq_setCurrentAxisPos(CQdhnjkk, 2, CQ5D6pqWFY);
		break;
	}
}

function onEndState_DarkImpulse(CQ8BJJ35sZ, CQWFU5G)
{
	if(!CQ8BJJ35sZ) return;
	if(CQWFU5G != CQ8BJJ35sZ.getCurrentSkillIndex() && CQ8BJJ35sZ.isMyControlObject())
	{
		local CQVp1xyQt = CQ8BJJ35sZ.getVar("flashobj").getObject(0);
		if(CQVp1xyQt)
		{
			local CQYQitxk5Kl = sq_GetCNRDObjectToFlashScreen(CQVp1xyQt);
			if(CQYQitxk5Kl)
				CQYQitxk5Kl.fadeOut();
		}
	}
}

function onKeyFrameFlag_DarkImpulse(CQSzRF5J, CQf9D3HpSp)
{
	if (!CQSzRF5J) return false;
	local CQuMfTn = CQSzRF5J.getVar("DemonicLancerSpeedRate").getFloat(0);
	local CQMHSrd1o = sq_GetSkillLevel(CQSzRF5J, SKILL_DARKIMPULSE);
	local CQnJYSXFBi7 = CQSzRF5J.getSkillSubState();
	switch(CQf9D3HpSp)
	{
	case 401:
		if(CQnJYSXFBi7 == 1)
		{
			local CQGsVMau = sq_AddDrawOnlyAniFromParent(CQSzRF5J, "character/demoniclancer/effect/animation/darkimpulse/jump/jumpeffect_06.ani", 0 ,0 ,0);
			CQGsVMau.getCurrentAnimation().setSpeedRate(CQuMfTn);
			local CQ3rWjU = getObjectAngleDemonicLancer(CQSzRF5J.getXPos(), CQSzRF5J.getYPos(), 0, CQSzRF5J.getVar("pos").get_vector(1), CQSzRF5J.getYPos(), 150);
			CQGsVMau.setCustomRotate(true, -PI/2+CQ3rWjU);
		}
		else if(CQnJYSXFBi7 == 2)
		{
			sq_CreateDrawOnlyObject(CQSzRF5J, "character/demoniclancer/effect/animation/darkimpulse/attack/dusteffect_01.ani", ENUM_DRAWLAYER_NORMAL, true);
			sq_CreateDrawOnlyObject(CQSzRF5J, "character/demoniclancer/effect/animation/darkimpulse/attack/dusteffectfloor_09.ani", ENUM_DRAWLAYER_NORMAL, true);
			sq_CreateDrawOnlyObject(CQSzRF5J, "character/demoniclancer/effect/animation/darkimpulse/attack/lightningeffect_00.ani", ENUM_DRAWLAYER_NORMAL, true);
			sq_CreateDrawOnlyObject(CQSzRF5J, "character/demoniclancer/effect/animation/darkimpulse/attack/slash_00.ani", ENUM_DRAWLAYER_NORMAL, true);
			if(!CQSzRF5J.isMyControlObject()) break;
			sq_SetMyShake(CQSzRF5J, 7, 300);
		}
		break;
	case 402:
		if(CQnJYSXFBi7 == 1)
		{
			local CQGsVMau = sq_AddDrawOnlyAniFromParent(CQSzRF5J, "character/demoniclancer/effect/animation/darkimpulse/jump/darkjumpbodyeffect_09.ani", 110,0, 60);
			CQGsVMau.getCurrentAnimation().setSpeedRate(CQuMfTn);
			
			CQGsVMau = sq_AddDrawOnlyAniFromParent(CQSzRF5J, "character/demoniclancer/effect/animation/darkimpulse/jump/skyeffect_01.ani", 110,0 , 300);
			CQGsVMau.getCurrentAnimation().setSpeedRate(CQuMfTn);
		}
		else if(CQnJYSXFBi7 == 2)
			sq_CreateDrawOnlyObject(CQSzRF5J, "character/demoniclancer/effect/animation/darkimpulse/floor/darkfloorshock_00.ani", 2, true);
		break;
	case 404:
		if(CQSzRF5J.isMyControlObject())
		{
			local CQKRIOSAIVY = CQSzRF5J.getVar("flashobj");
			local CQT2lBrY = sq_flashScreen(CQSzRF5J,80,10000,240,150, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			CQKRIOSAIVY.setObject(0,CQT2lBrY);
			
			CQSzRF5J.sq_StartWrite();
			CQSzRF5J.sq_WriteDword(SKILL_DARKIMPULSE);
			CQSzRF5J.sq_WriteDword(0);
			CQSzRF5J.sq_WriteDword(CQSzRF5J.getVar("pos").get_vector(2));
			CQSzRF5J.sq_WriteDword(CQSzRF5J.sq_GetBonusRateWithPassive(SKILL_DARKIMPULSE, STATE_DARKIMPULSE, 0,1.0));
			CQSzRF5J.sq_WriteDword(CQSzRF5J.sq_GetIntData(SKILL_DARKIMPULSE, 2));
			CQSzRF5J.sq_SendCreatePassiveObjectPacket(24384, 0, 0, 0, 0);
		}
		break;
	case 405:
		if(CQSzRF5J.isMyControlObject())
		{
			CQSzRF5J.sq_StartWrite();
			CQSzRF5J.sq_WriteDword(SKILL_DARKIMPULSE);
			CQSzRF5J.sq_WriteDword(1);
			CQSzRF5J.sq_WriteDword(CQSzRF5J.getVar("pos").get_vector(2));
			CQSzRF5J.sq_WriteDword(CQSzRF5J.sq_GetBonusRateWithPassive(SKILL_DARKIMPULSE, STATE_DARKIMPULSE, 1,1.0));
			CQSzRF5J.sq_WriteDword(CQSzRF5J.sq_GetBonusRateWithPassive(SKILL_DARKIMPULSE, STATE_DARKIMPULSE, 2,1.0));
			CQSzRF5J.sq_WriteDword(CQSzRF5J.sq_GetIntData(SKILL_DARKIMPULSE, 10));
			CQSzRF5J.sq_WriteDword(CQSzRF5J.sq_GetIntData(SKILL_DARKIMPULSE, 2));
			CQSzRF5J.sq_WriteDword(sq_GetCurrentAnimation(CQSzRF5J).getDelaySum(6,9));
			CQSzRF5J.sq_SendCreatePassiveObjectPacket(24384, 0, CQSzRF5J.getVar("pos").get_vector(2), 0, 0);
		}
		break;
	}
	return true;
}


function po_setCustomData_DarkImpulse(CQsKIRT8yI, CQ6ITm2)
{
	local CQeWKsDrk = CQsKIRT8yI.getTopCharacter();
	CQeWKsDrk = sq_GetCNRDObjectToCharacter(CQeWKsDrk);
	if(!CQeWKsDrk) 
	{
		if(CQsKIRT8yI.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQsKIRT8yI);
		return;
	}
	local CQXvqXWlDad = CQ6ITm2.readDword();
	if(CQXvqXWlDad == 0)	
	{
		local CQxg3d7Z = CQ6ITm2.readDword();
		local CQP3pnKsqj = CQ6ITm2.readDword();
		local CQ9Zgpp = sq_GetCustomAttackInfo(CQsKIRT8yI, 131);
		sq_SetCurrentAttackBonusRate(CQ9Zgpp, CQP3pnKsqj);
		sq_SetCurrentAttackInfo(CQsKIRT8yI, CQ9Zgpp);
		
		CQsKIRT8yI.getVar().push_vector(CQxg3d7Z);
		CQsKIRT8yI.getVar().push_vector(CQ6ITm2.readDword());	
		
		if(CQsKIRT8yI.isMyControlObject())	
			CQsKIRT8yI.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQXvqXWlDad == 1)
	{
		local CQxg3d7Z = CQ6ITm2.readDword();
		local CQP3pnKsqj = CQ6ITm2.readDword();
		local CQYnFYZ = CQ6ITm2.readDword();
		local CQ9Zgpp = sq_GetCustomAttackInfo(CQsKIRT8yI, 133);
		sq_SetCurrentAttackBonusRate(CQ9Zgpp, CQP3pnKsqj);
		sq_SetCurrentAttackInfo(CQsKIRT8yI, CQ9Zgpp);
		CQ9Zgpp = sq_GetCustomAttackInfo(CQsKIRT8yI, 135);
		sq_SetCurrentAttackBonusRate(CQ9Zgpp, CQYnFYZ);
		
		local CQf5BHh14YG = sq_GetIntData(CQeWKsDrk, SKILL_ENCROACH, 0)*0.001;			
		CQsKIRT8yI.getVar("encroach20").setInt(0, (CQP3pnKsqj*CQf5BHh14YG).tointeger());		
		CQsKIRT8yI.getVar("encroach21").setInt(0, (CQP3pnKsqj*CQf5BHh14YG).tointeger());		
		CQsKIRT8yI.getVar("encroach22").setInt(0, (CQP3pnKsqj*CQf5BHh14YG).tointeger());		
		CQsKIRT8yI.getVar("encroach23").setInt(0, (CQYnFYZ*CQf5BHh14YG).tointeger());		
		
		CQsKIRT8yI.getVar().push_vector(CQxg3d7Z);
		CQsKIRT8yI.getVar().push_vector(CQ6ITm2.readDword());	
		CQsKIRT8yI.getVar().push_vector(CQ6ITm2.readDword());	
		CQsKIRT8yI.getVar().push_vector(CQ6ITm2.readDword());	
		
		if(CQsKIRT8yI.isMyControlObject())	
			CQsKIRT8yI.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKIMPULSE, po_setCustomData_DarkImpulse);


function po_setState_DarkImpulse(CQu6t5NF, CQMC9xPbAC, CQnSPtw)
{
    switch(CQMC9xPbAC)
    {
    case 10:
		local CQpizFjDo = CQu6t5NF.getVar().get_vector(0);
		local CQ3mO3Ht = CQu6t5NF.getCustomAnimation(CQpizFjDo > 100 ?196:197);
		local CQqTzTucQT = CQu6t5NF.getVar().get_vector(1) / 100.0;
		CQ3mO3Ht.setImageRateFromOriginal(CQqTzTucQT, CQqTzTucQT);
		CQ3mO3Ht.setAutoLayerWorkAnimationAddSizeRate(CQqTzTucQT);
		sq_SetAttackBoundingBoxSizeRate(CQ3mO3Ht, CQqTzTucQT, CQqTzTucQT, CQqTzTucQT);
		CQu6t5NF.setCurrentAnimation(CQ3mO3Ht);
        break;
    case 20:
		local CQpizFjDo = CQu6t5NF.getVar().get_vector(0);
		local CQ3mO3Ht = CQu6t5NF.getCustomAnimation(CQpizFjDo > 100 ?199:201);
		local CQqTzTucQT = CQu6t5NF.getVar().get_vector(2) / 100.0;
		CQ3mO3Ht.setImageRateFromOriginal(CQqTzTucQT, CQqTzTucQT);
		CQ3mO3Ht.setAutoLayerWorkAnimationAddSizeRate(CQqTzTucQT);
		sq_SetAttackBoundingBoxSizeRate(CQ3mO3Ht, CQqTzTucQT, CQqTzTucQT, CQqTzTucQT);
		CQu6t5NF.setCurrentAnimation(CQ3mO3Ht);
		sq_ChangeDrawLayer(CQu6t5NF, 2);
		break;
    case 21:
		local CQ3mO3Ht = CQu6t5NF.getCustomAnimation(198);
		local CQqTzTucQT = CQu6t5NF.getVar().get_vector(2) / 100.0;
		CQ3mO3Ht.setImageRateFromOriginal(CQqTzTucQT, CQqTzTucQT);
		CQ3mO3Ht.setAutoLayerWorkAnimationAddSizeRate(CQqTzTucQT);
		sq_SetAttackBoundingBoxSizeRate(CQ3mO3Ht, CQqTzTucQT, CQqTzTucQT, CQqTzTucQT);
		CQu6t5NF.setCurrentAnimation(CQ3mO3Ht);
		break;
    case 22:
		local CQ3mO3Ht = CQu6t5NF.getCustomAnimation(198);
		local CQqTzTucQT = CQu6t5NF.getVar().get_vector(2) / 100.0;
		CQ3mO3Ht.setImageRateFromOriginal(CQqTzTucQT, CQqTzTucQT);
		CQ3mO3Ht.setAutoLayerWorkAnimationAddSizeRate(CQqTzTucQT);
		sq_SetAttackBoundingBoxSizeRate(CQ3mO3Ht, CQqTzTucQT, CQqTzTucQT, CQqTzTucQT);
		CQu6t5NF.setCurrentAnimation(CQ3mO3Ht);
		
		local CQPNGRm4SNs = CQu6t5NF.getVar().get_vector(3);
		local CQ9GnmgH = CQu6t5NF.getVar().get_vector(1);
		CQu6t5NF.setTimeEvent(0, CQPNGRm4SNs/CQ9GnmgH, CQ9GnmgH, false);
		CQu6t5NF.setTimeEvent(1, CQPNGRm4SNs + 800, 1, false);
		CQu6t5NF.setTimeEvent(2, CQPNGRm4SNs, 1, false);
        break;
    case 23:
		sq_SetCurrentAttackInfoFromCustomIndex(CQu6t5NF, 135);
		local CQ3mO3Ht = CQu6t5NF.getCustomAnimation(202);
		local CQqTzTucQT = CQu6t5NF.getVar().get_vector(2) / 100.0;
		CQ3mO3Ht.setImageRateFromOriginal(CQqTzTucQT, CQqTzTucQT);
		CQ3mO3Ht.setAutoLayerWorkAnimationAddSizeRate(CQqTzTucQT);
		sq_SetAttackBoundingBoxSizeRate(CQ3mO3Ht, CQqTzTucQT, CQqTzTucQT, CQqTzTucQT);
		CQu6t5NF.setCurrentAnimation(CQ3mO3Ht);
		
		local CQvefdlGz = sq_CreateDrawOnlyObject(CQu6t5NF, "character/demoniclancer/effect/animation/darkimpulse/floor/darkfloorshock_00.ani", 2, true);
        setPoolRateDemonicLancer(CQvefdlGz, CQqTzTucQT);
		CQvefdlGz = sq_CreateDrawOnlyObject(CQu6t5NF, "character/demoniclancer/effect/animation/darkimpulse/explosion/explosionback_01.ani", 1, true);
        setPoolRateDemonicLancer(CQvefdlGz, CQqTzTucQT);
		CQvefdlGz = sq_CreateDrawOnlyObject(CQu6t5NF, "character/demoniclancer/effect/animation/darkimpulse/explosion/explosionfront_02.ani", 1, true);
        setPoolRateDemonicLancer(CQvefdlGz, CQqTzTucQT);
		
		if(!CQu6t5NF.isMyControlObject()) break;
		sq_flashScreen(CQu6t5NF,0, 60, 0, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQu6t5NF, 10, 300);
		break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKIMPULSE, po_setState_DarkImpulse);


function po_onTimeEvent_DarkImpulse(CQDcAb3iHIw, CQRfcpFb, CQi1ALtNrT)
{
    switch(CQRfcpFb)
    {
    case 0:
		CQDcAb3iHIw.resetHitObjectList();
        break;
    case 1:
		for(local CQ1Jc7z = 0; CQ1Jc7z < CQDcAb3iHIw.getVar("light").get_obj_vector_size(); CQ1Jc7z++)
		{
			local CQUsXY4tb = CQDcAb3iHIw.getVar("light").get_obj_vector(CQ1Jc7z);
			if(!CQUsXY4tb) continue;
			local CQEWeipd = CQDcAb3iHIw.getXPos() - CQUsXY4tb.getXPos();
			local CQ4v6HnCko = CQDcAb3iHIw.getYPos() - CQUsXY4tb.getYPos();
			local CQQgs5d = CQ1Jc7z%3;
			local CQL3TzXx8 = "character/demoniclancer/effect/animation/darkimpulse/spear/spearattack0" + CQQgs5d.tostring() + "boom_02.ani";
			local CQUsXY4tb = sq_AddDrawOnlyAniFromParent(CQDcAb3iHIw, CQL3TzXx8, CQEWeipd, CQ4v6HnCko,0);
		}
        if(CQDcAb3iHIw.isMyControlObject())
            CQDcAb3iHIw.addSetStatePacket(23, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 2:
		for(local CQ1Jc7z = 0; CQ1Jc7z < 11; CQ1Jc7z++)
		{
			local CQQgs5d = CQ1Jc7z%3;
			local CQEWeipd = sq_getRandom(-150, 150);
			local CQ4v6HnCko = sq_getRandom(-40, 80);
			local CQL3TzXx8 = "character/demoniclancer/effect/animation/darkimpulse/spear/spearattack0" + CQQgs5d.tostring() + "start_02.ani";
			local CQUsXY4tb = sq_AddDrawOnlyAniFromParent(CQDcAb3iHIw, CQL3TzXx8, CQEWeipd, CQ4v6HnCko,0);
			CQDcAb3iHIw.getVar("light").push_obj_vector(CQUsXY4tb);
		}
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKIMPULSE, po_onTimeEvent_DarkImpulse);


function po_onEndCurrentAni_DarkImpulse(CQdPDUD2n5)
{
    local CQyAREY = CQdPDUD2n5.getState();
    switch(CQyAREY)
    {
    case 10:
    case 23:
        if(CQdPDUD2n5.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQdPDUD2n5);
        break;
    default:
        if(CQdPDUD2n5.isMyControlObject())
            CQdPDUD2n5.addSetStatePacket(CQyAREY + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKIMPULSE, po_onEndCurrentAni_DarkImpulse);


function po_onAttack_DarkImpulse(CQNuDZ7i6, CQbmY8KRo39, CQDTVvoN, CQR7WovSl)
{
    local CQiV8J8YGMH = CQNuDZ7i6.getState();
	if(CQiV8J8YGMH == 10)
		onAttack_AddEncroach_1(CQNuDZ7i6, CQbmY8KRo39, CQDTVvoN, CQR7WovSl, 100);	
	else
		onAttack_AddEncroach_2(CQNuDZ7i6, CQbmY8KRo39, CQDTVvoN, CQR7WovSl, CQNuDZ7i6.getVar("encroach" + CQiV8J8YGMH.tostring()).getInt(0));
	
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKIMPULSE, po_onAttack_DarkImpulse);


