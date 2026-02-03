
ROSARY_CHANGQING_751675335_POS <- [
	[-46, -2, 30],	
	[-60, -1, 54],	
	[-58, -30, 50],	
	[-25, -2, 43],	
	[-24, -29, 40],	
	[-38, -1, 90]	
]

function checkExecutableSkill_RosaryShooting(CQ5SutEX)
{
	if (!CQ5SutEX) return false;
	if(CQ5SutEX.isCurrentCutomAniIndex(ANI_6_ROSARYSHOOTING_STAND))
		return false;
	
	local CQwidFhIvs = CQ5SutEX.sq_IsUseSkill(SKILL_ROSARYSHOOTING);
	if (CQwidFhIvs)
	{
		CQ5SutEX.sq_IsEnterSkillLastKeyUnits(SKILL_ROSARYSHOOTING);
		if(CQ5SutEX.getZPos() > 1)
		{
			CQ5SutEX.sq_IntVectClear();
			CQ5SutEX.sq_IntVectPush(1);
			CQ5SutEX.sq_AddSetStatePacket(STATE_ROSARYSHOOTING, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
		{
			CQ5SutEX.sq_IntVectClear();
			CQ5SutEX.sq_IntVectPush(SKILL_ROSARYSHOOTING);
			CQ5SutEX.sq_IntVectPush(0);
			CQ5SutEX.sq_AddSetStatePacket(8, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		return true;
	}
	return false;
}

function checkCommandEnable_RosaryShooting(CQZmA3NQILyz)
{
	if (!CQZmA3NQILyz) return false;
	return true;
}

function onSetState_RosaryShooting(CQzTcTP53, CQO7CrwKyEI, CQ8VrSjq, CQYD6MMjkh)
{
	if(!CQzTcTP53) return;
	CQzTcTP53.sq_StopMove();
	CQzTcTP53.sq_ZStop();
	CQzTcTP53.sq_SetCurrentAnimation(ANI_6_ROSARYSHOOTING_JUMP);
	CQzTcTP53.getVar("extraRate").setFloat(0, sq_GetIntData(CQzTcTP53, SKILL_ROSARYSHOOTING, 0)*0.01);
	characterSetStaticSpeed(CQzTcTP53, "extraRate");
	local CQSoejy2D = CQzTcTP53.getVar("aniSpeedRate").getFloat(0);
	CQzTcTP53.getVar("RosaryShootSpeed").setFloat(0, CQSoejy2D);
	CQzTcTP53.getVar("RosaryShootCount").setInt(0, 6);			
	
	CQzTcTP53.getVar("RosaryShootPos").clear_vector();
	CQzTcTP53.getVar("RosaryShootPos").push_vector(CQzTcTP53.getXPos());
	CQzTcTP53.getVar("RosaryShootPos").push_vector(CQzTcTP53.getZPos());
}

function onProc_RosaryShooting(CQfq6wxp8MV)
{
	if(!CQfq6wxp8MV) return;
	local CQulsO6n = sq_GetCurrentAnimation(CQfq6wxp8MV);
	local CQM8TBJRMy = CQfq6wxp8MV.sq_GetCurrentFrameIndex(CQulsO6n);
	local CQndJRiFcBp2 = CQfq6wxp8MV.getVar("RosaryShootPos").get_vector(1);
}

function onEndState_RosaryShooting(CQGMmmYyK, CQhH2s7YgWA)
{
	if(!CQGMmmYyK) return;
	local CQpaoXsB = CQGMmmYyK.getSkillSubState();
	if(CQGMmmYyK.isMyControlObject())	
	{
		local CQ3e1dmP4z = CQGMmmYyK.getVar("RosaryPassive").get_obj_vector(0);
		CQ3e1dmP4z = sq_GetCNRDObjectToCollisionObject(CQ3e1dmP4z);
		for(local CQqcinRrnsme = 0; CQqcinRrnsme < 6; CQqcinRrnsme++)
		{
			local CQKfRpV8A = CQ3e1dmP4z.getVar("rosaryPool").get_obj_vector(CQqcinRrnsme);
			if(!CQKfRpV8A)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(0);
				sq_BinaryWriteDword(CQqcinRrnsme);
				sq_SendChangeSkillEffectPacket(CQ3e1dmP4z, 0);
			}
		}
	}
}

function onTimeEvent_RosaryShooting(CQT1DLIZTkt, CQsJv8Qe, CQ6sVY3l92)
{
	if(!CQT1DLIZTkt) return false;
	if(CQsJv8Qe == 0)
	{
		sq_GetCurrentAnimation(CQT1DLIZTkt).setCurrentFrameWithChildLayer(2);
		CQT1DLIZTkt.sq_PlaySound("R_PW_ROSARY_SHOOTING");
		
		sq_SetVelocity(CQT1DLIZTkt, 2, -200.0);
	}
	
	return false;
}

function onProcCon_RosaryShooting(CQerWiF5whjD)
{
	if(!CQerWiF5whjD) return;
	local CQXY8HtaH = CQerWiF5whjD.isDownSkillLastKey();
	if(!CQXY8HtaH)
	{
		if(CQerWiF5whjD.getZPos() > 1)
			onEndCurrentAni_RosaryShooting(CQerWiF5whjD);
		else
			CQerWiF5whjD.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
	}
	if(CQerWiF5whjD.getZPos() <= 1)
		CQerWiF5whjD.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onEndCurrentAni_RosaryShooting(CQxRW5zqYMY)
{
	if(!CQxRW5zqYMY) return;
	if(!CQxRW5zqYMY.sq_IsMyControlObject()) return;
	CQxRW5zqYMY.sq_IntVectClear();
	CQxRW5zqYMY.sq_IntVectPush(1);
	CQxRW5zqYMY.sq_IntVectPush(0);
	CQxRW5zqYMY.sq_IntVectPush(0);
	CQxRW5zqYMY.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
}

function onKeyFrameFlag_RosaryShooting(CQP28x4j, CQ9LItGH3y)
{
	if (!CQP28x4j) return false;
	local CQYOlFbot = CQP28x4j.getVar("RosaryShootCount").getInt(0);		
	local CQStL39nZc = CQP28x4j.getVar("RosaryShootSpeed").getFloat(0);
	local CQfbQTZMjWdN = (200.0/CQStL39nZc).tointeger();
	if(CQYOlFbot < 1)
		return true;
	
	if(CQP28x4j.sq_GetInputDirection(0) != CQP28x4j.getDirection())
		sq_SetVelocity(CQP28x4j, 0, CQP28x4j.getDirection() == 0 ? 100.0:-100.0);
	if(CQP28x4j.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQP28x4j.getDirection()))
		sq_SetVelocity(CQP28x4j, 0, CQP28x4j.getDirection() == 0 ? 400.0:-400.0);
	CQP28x4j.setTimeEvent(0, CQfbQTZMjWdN, 1, false);	
	CQP28x4j.getVar("RosaryShootCount").setInt(0, CQYOlFbot - 1);
	if(CQP28x4j.isMyControlObject())	
	{
		local CQun4raDS = CQP28x4j.getVar("RosaryPassive").get_obj_vector(0);
		CQun4raDS = sq_GetCNRDObjectToCollisionObject(CQun4raDS);
		if(CQun4raDS)
		{
			local CQMjpAUy7ll = sq_GetGlobalIntVector();
			sq_IntVectorClear(CQMjpAUy7ll);
			sq_IntVectorPush(CQMjpAUy7ll, CQP28x4j.getZPos());
			sq_IntVectorPush(CQMjpAUy7ll, 6 - CQYOlFbot);
			sq_IntVectorPush(CQMjpAUy7ll, (CQStL39nZc*100.0).tointeger());
			CQun4raDS.addSetStatePacket(11, CQMjpAUy7ll, STATE_PRIORITY_AUTO, false, "");
		}
	}
	return true;
}




function po_setCustomData_RosaryShooting(CQn53Mff, CQGXpjAVNL)
{
	local CQhAhQetxkNk = CQn53Mff.getTopCharacter();
	if(!CQhAhQetxkNk)
	{
		sq_SendDestroyPacketPassiveObject(CQn53Mff);
		return;
	}
	local CQpuFOkcJ = CQGXpjAVNL.readDword();
	local CQ3UbB17R26 = CQGXpjAVNL.readDword();
	
	local CQqkNRSO = CQGXpjAVNL.readDword();
	CQn53Mff.getVar().push_vector(CQqkNRSO);
	sq_SetCurrentAttackInfoFromCustomIndex(CQn53Mff, 51 + CQqkNRSO);
	local CQK6ymre3i = sq_GetCurrentAttackInfo(CQn53Mff);
	sq_SetCurrentAttackBonusRate(CQK6ymre3i, CQpuFOkcJ);
	CQhAhQetxkNk.applyBasicAttackUp(CQK6ymre3i,CQhAhQetxkNk.getState());	
	sq_SetCurrentAttackInfo(CQn53Mff,CQK6ymre3i);
	
	local CQTCds7TbMDt = 0.0;
	if(CQhAhQetxkNk.getZPos() > 5)
	{
		CQTCds7TbMDt = -PI/5;
		CQn53Mff.setCustomRotate(true, -PI/5);
		CQn53Mff.getVar("floa").setFloat(0, -20.0);
	}
	else
		CQn53Mff.getVar("floa").setFloat(0, sq_ToDegree(CQTCds7TbMDt));
	
	local CQsDtXKLX = CQGXpjAVNL.readDword();	
	local CQ6o9doakyZ = CQGXpjAVNL.readDword();	
	local CQeqPbvm = CQGXpjAVNL.readDword();	
	local CQXlxp838c = CQn53Mff.getXPos();			
	local CQx8XLLHQOuH = CQn53Mff.getYPos();			
	local CQPBw7qoG = CQn53Mff.getZPos();			
	
	local CQBF5YggclI = (CQx8XLLHQOuH - CQPBw7qoG) - (CQ6o9doakyZ - CQeqPbvm);
	local CQvpaiBMss = sq_Abs(CQXlxp838c - CQsDtXKLX);
	CQTCds7TbMDt = sq_Atan2( CQBF5YggclI.tofloat(), CQvpaiBMss.tofloat());
	if(CQGXpjAVNL.readDword() == 1)
	{
		CQn53Mff.getVar("floa").setFloat(0, sq_ToDegree(CQTCds7TbMDt));
		CQn53Mff.setCustomRotate(true, CQTCds7TbMDt);
	}
	
	local CQDE5HOD2LHq = CQGXpjAVNL.readDword();
	CQn53Mff.getVar("speed").push_vector(CQDE5HOD2LHq);
	if(CQn53Mff.isMyControlObject())	
		CQn53Mff.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYSHOOTING,po_setCustomData_RosaryShooting);


function po_setState_RosaryShooting(CQRwa5wvt, CQixjzjdLp8, CQ1dHtGS)
{
	local CQUMUFyWAh = CQRwa5wvt.getVar("speed").get_vector(0);
	switch(CQixjzjdLp8)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQRwa5wvt,75);
		CQRwa5wvt.getCurrentAnimation().setSpeedRate(CQUMUFyWAh*1.0 + 50.0);
		break;
	case 11:
		setCurrentAnimationFromCutomIndex(CQRwa5wvt,74);
		
		local CQHH12xx6iGP = CQRwa5wvt.getVar("floa").getFloat(0);
		CQRwa5wvt.sq_SetMoveParticle("particle/exorcismus.ptl", 0.0, CQHH12xx6iGP);
		sq_SetSpeedToMoveParticle(CQRwa5wvt, 0, 1500);
		local CQjsuq5Co = "passiveobject/changqing_751675335_new/atpriest/animation/atrosarybead/shooting/shooting_shot_03.ani";
		local CQErMIHOBvC = sq_AddDrawOnlyAniFromParent(CQRwa5wvt, CQjsuq5Co, 0 ,0 ,0);
		CQErMIHOBvC.setCustomRotate(true, sq_ToRadian(CQHH12xx6iGP));
		break;
	}
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYSHOOTING,po_setState_RosaryShooting);


function po_onEndCurrentAni_RosaryShooting(CQ4YuCuw)
{
	local CQQRffd6HV = CQ4YuCuw.getState();
	switch(CQQRffd6HV)
	{
	case 11:
		if(CQ4YuCuw.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQ4YuCuw);
		break;
	default:
		if(CQ4YuCuw.isMyControlObject())
			CQ4YuCuw.addSetStatePacket(CQQRffd6HV + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYSHOOTING,po_onEndCurrentAni_RosaryShooting);


function po_onAttack_RosaryShooting(CQuP4Q35b, CQ9xRgdQ, CQIICZmk3XP, CQ7Wr8R3)
{
	onAttack_TalismanChange(CQuP4Q35b, CQ9xRgdQ, CQIICZmk3XP, CQ7Wr8R3);
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYSHOOTING, po_onAttack_RosaryShooting);



function po_setCustomData_RosaryChangqing(CQrv7vVGZa, CQCgrorUj4Ue)
{
	local CQc36JTgu = CQCgrorUj4Ue.readDword();
	local CQALs62F7pt = sq_GetCustomAttackInfo(CQrv7vVGZa, 96);
	sq_SetCurrentAttackBonusRate(CQALs62F7pt, CQc36JTgu);
	CQALs62F7pt.setElement(ENUM_ELEMENT_NONE);
	sq_SetCurrentAttackInfo(CQrv7vVGZa, CQALs62F7pt);
	
	local CQNZTcDu = CQrv7vVGZa.getTopCharacter();
	if(!CQNZTcDu)
	{
		sq_SendDestroyPacketPassiveObject(CQrv7vVGZa);
		return;
	}
	CQNZTcDu.getVar("RosaryPassive").clear_obj_vector();
	CQNZTcDu.getVar("RosaryPassive").push_obj_vector(CQrv7vVGZa);


	
        
	local CQbPKyWvFnaC = CQrv7vVGZa.getXPos();
	local CQFymGlNx = CQrv7vVGZa.getYPos();
	local CQgU24LAaND = CQrv7vVGZa.getZPos();
		
	local CQikolpW = CQNZTcDu.getXPos();	
	local CQ162Wb9W = CQNZTcDu.getYPos();
	local CQUCoS9XLVQ = CQNZTcDu.getZPos();			
	CQrv7vVGZa.getVar("ChrPos").clear_vector();
	CQrv7vVGZa.getVar("ChrPos").push_vector(CQbPKyWvFnaC);		
	CQrv7vVGZa.getVar("ChrPos").push_vector(CQikolpW);		
	CQrv7vVGZa.getVar("ChrPos").push_vector(CQFymGlNx);		
	CQrv7vVGZa.getVar("ChrPos").push_vector(CQ162Wb9W - 1);		
	CQrv7vVGZa.getVar("ChrPos").push_vector(CQgU24LAaND);		
	CQrv7vVGZa.getVar("ChrPos").push_vector(CQUCoS9XLVQ);		
    if(CQrv7vVGZa.isMyControlObject())
		CQrv7vVGZa.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(0, po_setCustomData_RosaryChangqing);


function po_setState_RosaryChangqing(CQHSR1ZI, CQjiDkEzPO, CQEmvwh55XdD)
{
    switch(CQjiDkEzPO)
    {
    case 10:	
		destroyObjectByVar(CQHSR1ZI, "rosaryPool");
        for(local CQ4TBPNKi = 0; CQ4TBPNKi < 6; CQ4TBPNKi++)
		{
			local CQQ7tNPQVaT = ROSARY_CHANGQING_751675335_POS[CQ4TBPNKi];
			local CQLV8gwj = "passiveobject/changqing_751675335_new/atpriest/animation/atrosarybead/create/create.ani";	
			local CQlDWqk2Gk = sq_AddDrawOnlyAniFromParent(CQHSR1ZI, CQLV8gwj, CQQ7tNPQVaT[0], CQQ7tNPQVaT[1], CQQ7tNPQVaT[2]);
			
			CQHSR1ZI.getVar("rosaryPool").push_obj_vector(CQlDWqk2Gk);
		}
		CQHSR1ZI.setTimeEvent(0, 100, 0, false);
        break;
    case 11:
		local CQIo8s1pdpBk = sq_GetVectorData(CQEmvwh55XdD, 0);
		local CQ7qOCuUs = sq_GetVectorData(CQEmvwh55XdD, 1);
		local CQrlzfc12n5 = sq_GetVectorData(CQEmvwh55XdD, 2);
		local CQC9Ln6F = CQHSR1ZI.getVar("rosaryPool").get_obj_vector_size();
		if(CQC9Ln6F != 6) return;
		local CQcdQEJuZN = CQHSR1ZI.getVar("rosaryPool").get_obj_vector(CQ7qOCuUs);
		if(!CQcdQEJuZN) return;
		local CQAM4ZifhYSt = CQcdQEJuZN.getXPos();
		local CQNHE8YByAx = CQcdQEJuZN.getYPos();
		local CQba3vCA = CQcdQEJuZN.getZPos();
		CQHSR1ZI.getVar("rosaryPool").set_obj_vector(CQ7qOCuUs, null);
		CQcdQEJuZN.setValid(false);
		local CQFeposcmx = CQHSR1ZI.getTopCharacter();
		if(CQHSR1ZI.isMyControlObject())
		{
			local CQgchJq8BI1N = CQHSR1ZI.sq_FindFirstTarget(0, 400, 100, 250);
			local CQofG6gXz = 50;
			if(CQgchJq8BI1N && CQgchJq8BI1N.getCurrentAnimation())
				CQofG6gXz = sq_GetObjectHeight(CQgchJq8BI1N)/2;
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_ROSARYSHOOTING);
			sq_BinaryWriteDword(CQFeposcmx ? sq_GetBonusRateWithPassive(CQFeposcmx, SKILL_ROSARYSHOOTING, -1, 0,1.0):100);
			sq_BinaryWriteDword(CQIo8s1pdpBk);			
			sq_BinaryWriteDword(CQ7qOCuUs);
			sq_BinaryWriteDword(CQgchJq8BI1N ? CQgchJq8BI1N.getXPos():CQAM4ZifhYSt);				
			sq_BinaryWriteDword(CQgchJq8BI1N ? CQgchJq8BI1N.getYPos():CQAM4ZifhYSt);				
			sq_BinaryWriteDword(CQgchJq8BI1N ? (CQgchJq8BI1N.getZPos() + CQofG6gXz):CQAM4ZifhYSt);				
			sq_BinaryWriteDword(CQgchJq8BI1N ? 1:0);
			sq_BinaryWriteDword(CQrlzfc12n5);
			sq_SendCreatePassiveObjectPacketPos(CQHSR1ZI, 24382, 0, CQAM4ZifhYSt, CQNHE8YByAx, CQba3vCA);
		}
        break;
    case 12:	
        destroyObjectByVar(CQHSR1ZI, "rosaryPool");
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(0, po_setState_RosaryChangqing);


function po_onChangeSkillEffect_RosaryChangqing(CQ21nxBrEl8, CQmJNyOl, CQJsyGl5r3)
{
	if(CQmJNyOl != 0) return;
	local CQkrd33sKkGm = CQJsyGl5r3.readDword();
	local CQaYylFqb = "passiveobject/changqing_751675335_new/atpriest/animation/atrosarybead/create/create.ani";	
	if(CQkrd33sKkGm == 0)
	{
		local CQ5RdWt4O1V = CQJsyGl5r3.readDword();
		local CQw3PSzJ = ROSARY_CHANGQING_751675335_POS[CQ5RdWt4O1V];
		local CQZLx15oui = CQ21nxBrEl8.getVar("rosaryPool").get_obj_vector(CQ5RdWt4O1V);
		if(CQZLx15oui) return;
		
		local CQzOXkEhCNoP = sq_AddDrawOnlyAniFromParent(CQ21nxBrEl8, CQaYylFqb, CQw3PSzJ[0], CQw3PSzJ[1], CQw3PSzJ[2]);
		CQ21nxBrEl8.getVar("rosaryPool").set_obj_vector(CQ5RdWt4O1V, CQzOXkEhCNoP);
	}
	else if(CQkrd33sKkGm == 1)
	{
		for(local CQOtewn1q = 0 ; CQOtewn1q < 6; CQOtewn1q++)
		{
			local CQw3PSzJ = ROSARY_CHANGQING_751675335_POS[CQOtewn1q];
			local CQZLx15oui = CQ21nxBrEl8.getVar("rosaryPool").get_obj_vector(CQOtewn1q);
			if(CQZLx15oui) continue;
			
			local CQzOXkEhCNoP = sq_AddDrawOnlyAniFromParent(CQ21nxBrEl8, CQaYylFqb, CQw3PSzJ[0], CQw3PSzJ[1], CQw3PSzJ[2]);
			CQ21nxBrEl8.getVar("rosaryPool").set_obj_vector(CQOtewn1q, CQzOXkEhCNoP);
		}
	}
	
}
onChangeSkillEffect_ChangQing_751675335_ATPriest_Tab.rawset(0,po_onChangeSkillEffect_RosaryChangqing);


function po_onTimeEvent_RosaryChangqing(CQY5aqUB1IU2, CQuXksMtY, CQMAHCAc)
{
	local CQnuUfe8ha = CQY5aqUB1IU2.getTopCharacter();
	if(!CQnuUfe8ha)
	{
		sq_SendDestroyPacketPassiveObject(CQY5aqUB1IU2);
		return;
	}
    switch(CQuXksMtY)
    {
    case 0:
        
		local CQGU1nTOP3ap = CQY5aqUB1IU2.getXPos();
		local CQhkiE2e5 = CQY5aqUB1IU2.getYPos();
		local CQp61LDlUpF = CQY5aqUB1IU2.getZPos();
		
		local CQ3Vu8YL = CQnuUfe8ha.getXPos();	
		local CQqDfv7alb = CQnuUfe8ha.getYPos();
		local CQJoSiKTpDQ = CQnuUfe8ha.getZPos();			
		if(sq_GetDistanceObject(CQY5aqUB1IU2, CQnuUfe8ha, true) > 5 || CQp61LDlUpF != CQJoSiKTpDQ)	
		{
			CQY5aqUB1IU2.getVar("sTime").setInt(0, sq_GetObjectTime(CQY5aqUB1IU2));		
			CQY5aqUB1IU2.getVar("ChrPos").clear_vector();
			CQY5aqUB1IU2.getVar("ChrPos").push_vector(CQGU1nTOP3ap);		
			CQY5aqUB1IU2.getVar("ChrPos").push_vector(CQ3Vu8YL);		
			CQY5aqUB1IU2.getVar("ChrPos").push_vector(CQhkiE2e5);		
			CQY5aqUB1IU2.getVar("ChrPos").push_vector(CQqDfv7alb - 1);		
			CQY5aqUB1IU2.getVar("ChrPos").push_vector(CQp61LDlUpF);		
			CQY5aqUB1IU2.getVar("ChrPos").push_vector(CQJoSiKTpDQ);		
		}
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(0, po_onTimeEvent_RosaryChangqing);


function po_onEndCurrentAni_RosaryChangqing(CQkqYJo4)
{
    local CQalV6vHeY = CQkqYJo4.getState();
    switch(CQalV6vHeY)
    {
    case 12:
        if(CQkqYJo4.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQkqYJo4);
        break;
    default:
        if(CQkqYJo4.isMyControlObject())
            CQkqYJo4.addSetStatePacket(CQalV6vHeY + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(0, po_onEndCurrentAni_RosaryChangqing);


function po_destroy_RosaryChangqing(CQ58rx8mJPdw)
{
	destroyObjectByVar(CQ58rx8mJPdw, "rosaryPool");
}
destroy_ChangQing_751675335_ATPriest_Tab.rawset(0, po_destroy_RosaryChangqing);







