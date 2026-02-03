

function onSetState_DemonicLancerBackJump(CQJ35Pt3Pk1, CQnpnlaUXh, CQB1VNCh, CQvKWhIMZl)
{
	if(!CQJ35Pt3Pk1) return;
	CQJ35Pt3Pk1.sq_StopMove();
	CQJ35Pt3Pk1.sq_SetCurrentAnimation(ANI_9_BACKSWAYMIRAGE);
	CQJ35Pt3Pk1.sq_SetStaticMoveInfo(0, -600, -600, true, 200, true);
	CQJ35Pt3Pk1.sq_SetMoveDirection(CQJ35Pt3Pk1.getDirection(), ENUM_DIRECTION_NEUTRAL);
}
function onEndCurrentAni_DemonicLancerBackJump(CQSI8qq)
{
	if(!CQSI8qq) return;
	if(!CQSI8qq.isMyControlObject()) return;
	CQSI8qq.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}
function onProcCon_DemonicLancerBackJump(CQfWOIgb)	
{
	if(!CQfWOIgb) return;
	if(CQfWOIgb.sq_GetStateTimer() > 250)
		CQfWOIgb.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
	
	sq_SetKeyxEnable(CQfWOIgb, E_ATTACK_COMMAND, true);
	if(sq_IsEnterCommand(CQfWOIgb, E_ATTACK_COMMAND) && sq_GetSkillLevel(CQfWOIgb, SKILL_SPEARMANSHIP) > 0)	
		CQfWOIgb.sq_AddSetStatePacket(STATE_DARKLANCERBACKATTACK, STATE_PRIORITY_IGNORE_FORCE, false);
	
	
	ForceUse_DemonicLancer(CQfWOIgb, SKILL_DARKAMBITION, [1], STATE_DARKAMBITION);
	ForceUse_DemonicLancer(CQfWOIgb, SKILL_DEMONICLANCERDOUBLETHROW, [10], STATE_DEMONICLANCERDOUBLETHROW);
	ForceUse_DemonicLancer(CQfWOIgb, SKILL_HELIXSPEAR, [1], STATE_HELIXSPEAR);
	ForceUse_DemonicLancer(CQfWOIgb, SKILL_PIERCINGDRIVE, [10], STATE_PIERCINGDRIVE);
	ForceUse_DemonicLancer(CQfWOIgb, SKILL_DARKBURIAL, [10], STATE_DARKBURIAL);
	ForceUse_DemonicLancer(CQfWOIgb, SKILL_SPIRALRUSH, [1], STATE_SPIRALRUSH);
	ForceUse_DemonicLancer(CQfWOIgb, SKILL_DIFFUSION, [1], STATE_DIFFUSION);
}




function onSetState_DarkLancerJumpAttack(CQuvzCDd7k, CQMbLfW, CQnhQUltD, CQG44E3xzhz)
{
	if(!CQuvzCDd7k) return;
	CQuvzCDd7k.sq_StopMove();
	CQuvzCDd7k.sq_SetCurrentAnimation(ANI_9_SPEARMANSHIPJUMPATTACK_BODY);
	
	CQuvzCDd7k.getVar("pos").clear_vector();
	CQuvzCDd7k.getVar("pos").push_vector(CQuvzCDd7k.getXPos());
	CQuvzCDd7k.getVar("pos").push_vector(sq_GetDistancePos(CQuvzCDd7k.getXPos(), CQuvzCDd7k.getDirection(), CQuvzCDd7k.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQuvzCDd7k.getDirection()) ? -280:-200));
	
	local CQhZQZFC = "character/demoniclancer/effect/animation/darknessontheabyss/spearmanshipjumpattackslash_00.ani";
	local CQpP49tOMN = sq_AddDrawOnlyAniFromParent(CQuvzCDd7k, CQhZQZFC, 0 , 0,0);
	CQpP49tOMN.setCustomRotate(true, sq_ToRadian(20.0));
	sq_moveWithParent(CQuvzCDd7k, CQpP49tOMN);
		
	CQuvzCDd7k.sq_PlaySound("R_DL_JUMPATK_MANSHIP");
	CQuvzCDd7k.sq_PlaySound("R_PIKE_04");
	CQuvzCDd7k.setCustomRotate(true, sq_ToRadian(20.0));
	CQuvzCDd7k.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}
function onEndCurrentAni_DarkLancerJumpAttack(CQ3ypv8)
{
	if(!CQ3ypv8) return;
	if(!CQ3ypv8.sq_IsMyControlObject()) return;
	CQ3ypv8.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}
function onKeyFrameFlag_DarkLancerJumpAttack(CQqnhoZ6K, CQKjGJELbV7)
{
	if (!CQqnhoZ6K) return false;
	
	if(sq_GetSkillLevel(CQqnhoZ6K, SKILL_SPEARMANSHIP) > 0)	
	{
		if(!CQqnhoZ6K.isMyControlObject()) return true;
		if(CQKjGJELbV7 != 401) return true;
		
		local CQ65n6naPx = 220;
		CQqnhoZ6K.sq_StartWrite();
		CQqnhoZ6K.sq_WriteDword(SKILL_SPEARMANSHIP);
		CQqnhoZ6K.sq_WriteDword(7);			
		CQqnhoZ6K.sq_WriteDword(0);			
		CQqnhoZ6K.sq_WriteDword(CQ65n6naPx);		
		CQqnhoZ6K.sq_WriteFloat(-15.0);		
		CQqnhoZ6K.sq_SendCreatePassiveObjectPacket(24384, 0, 120, -1, 50);
	}
	return true;
}
function onProc_DarkLancerJumpAttack(CQeXMcd)
{
	if(!CQeXMcd) return;
	
	local CQXSyyX3i = sq_GetCurrentFrameIndex(CQeXMcd);
	local CQxiNGwHVlY = CQeXMcd.getVar("pos").get_vector(0);
	local CQPmy4jU = CQeXMcd.getVar("pos").get_vector(1);
	local CQ9TdlMgF4 = sq_GetCurrentAnimation(CQeXMcd);
	local CQt7PWA = CQ9TdlMgF4.getDelaySum(false);
	local CQBVxDeua = CQeXMcd.sq_GetStateTimer();
	
	local CQvDX1Tv11d = sq_GetUniformVelocity(CQxiNGwHVlY, CQPmy4jU, CQBVxDeua, CQt7PWA);
	if(CQeXMcd.isMovablePos(CQvDX1Tv11d, CQeXMcd.getYPos()))
		sq_setCurrentAxisPos(CQeXMcd, 0, CQvDX1Tv11d);
	local CQDoekJN = (50*sq_SinTable(sq_GetUniformVelocity(0, 90, CQBVxDeua, CQ9TdlMgF4.getDelaySum(0, 2)))).tointeger();
	if(CQXSyyX3i > 2)
	{
		CQDoekJN = (50*sq_SinTable(sq_GetUniformVelocity(90, 180, CQBVxDeua - CQ9TdlMgF4.getDelaySum(0, 2), CQ9TdlMgF4.getDelaySum(3, 5)))).tointeger();
	
	}
	sq_setCurrentAxisPos(CQeXMcd, 2, CQDoekJN);
}
function onEndState_DarkLancerJumpAttack(CQRp6wiSLi, CQiQwPY)
{
	if(!CQRp6wiSLi) return;
	CQRp6wiSLi.setCustomRotate(true, 0.0);
}


function onAfterSetState_DemonicLancerDashAttack(CQOHbghrDlc, CQTirVfXBk, CQHNkpoI, CQjGJLRzSx)
{
	if(!CQOHbghrDlc) return;
	local CQEaU7V = CQOHbghrDlc.sq_GetVectorData(CQHNkpoI, 0);
	
	CQOHbghrDlc.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQOHbghrDlc),CQOHbghrDlc.getState());
	sq_SetCurrentAttackInfo(CQOHbghrDlc, sq_GetCurrentAttackInfo(CQOHbghrDlc));
	if(sq_GetSkillLevel(CQOHbghrDlc, SKILL_SPEARMANSHIP) > 0)
		sq_CreateDrawOnlyObject(CQOHbghrDlc, "character/demoniclancer/effect/animation/spearmanship/spearmanshipdashattackdust_00.ani", ENUM_DRAWLAYER_NORMAL, true);
}
function onKeyFrameFlag_DemonicLancerDashAttack(CQ4e1YOKp, CQQciiQQdlS)
{
	if (!CQ4e1YOKp) return false;
	if(CQQciiQQdlS == 1 || CQQciiQQdlS == 403 || CQQciiQQdlS == 405)
		CQ4e1YOKp.resetHitObjectList();
	
	if(sq_GetSkillLevel(CQ4e1YOKp, SKILL_SPEARMANSHIP) > 0)	
	{
		if(!CQ4e1YOKp.isMyControlObject()) return true;
		if(CQQciiQQdlS != 401) return true;
		
		local CQIf1Hhk = 200;
		CQ4e1YOKp.sq_StartWrite();
		CQ4e1YOKp.sq_WriteDword(SKILL_SPEARMANSHIP);
		CQ4e1YOKp.sq_WriteDword(15);			
		CQ4e1YOKp.sq_WriteDword(0);			
		CQ4e1YOKp.sq_WriteDword(CQIf1Hhk);		
		CQ4e1YOKp.sq_WriteFloat(-10.0);		
		CQ4e1YOKp.sq_SendCreatePassiveObjectPacket(24384, 0, 120, -1, 50);
	}
	return true;
}


function onKeyFrameFlag_DemonicLancerJumpAttack(CQ71i5N, CQrJfztpv)
{
	if (!CQ71i5N) return false;
	CQ71i5N.resetHitObjectList();
	
	
	if(sq_GetSkillLevel(CQ71i5N, SKILL_SPEARMANSHIP) > 0)	
	{
		if(!CQ71i5N.isMyControlObject()) return true;
		if(CQrJfztpv != 401) return true;
		
		local CQCsStzUOp1 = 200;
		CQ71i5N.sq_StartWrite();
		CQ71i5N.sq_WriteDword(SKILL_SPEARMANSHIP);
		CQ71i5N.sq_WriteDword(7);			
		CQ71i5N.sq_WriteDword(0);			
		CQ71i5N.sq_WriteDword(CQCsStzUOp1);		
		CQ71i5N.sq_WriteFloat(-35.0);		
		CQ71i5N.sq_SendCreatePassiveObjectPacket(24384, 0, 120, -1, 20);
	}
	return true;
}
function onSetState_DemonicLancerJumpAttack(CQcrYF42, CQAYV2GFun, CQdRrTy, CQy27rxRq)
{
	if (!CQcrYF42)	return;

	local CQNKrAXBDYG = CQcrYF42.sq_GetVectorData(CQdRrTy, 0);
	CQcrYF42.setSkillSubState(CQNKrAXBDYG);
	
	CQcrYF42.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQcrYF42),CQcrYF42.getState());
	sq_SetCurrentAttackInfo(CQcrYF42, sq_GetCurrentAttackInfo(CQcrYF42));
	if(sq_GetSkillLevel(CQcrYF42, SKILL_SPEARMANSHIP) > 0)	
	{
		local CQbL7MaA = "character/demoniclancer/effect/animation/darknessontheabyss/spearmanshipjumpattackslash_00.ani";
		local CQFOIhUYEV = sq_AddDrawOnlyAniFromParent(CQcrYF42, CQbL7MaA, 0 , 0,0);
		sq_moveWithParent(CQcrYF42, CQFOIhUYEV);	
	}
}
function onProcCon_DemonicLancerJumpAttack(CQgyTQf)
{
	if(!CQgyTQf) return;
	local CQonKOCXc = sq_GetCurrentFrameIndex(CQgyTQf);
	
	if(CQgyTQf.isCurrentCutomAniIndex(ANI_9_HUNTERSMOVESET_AIR1HIT_BODY) && CQonKOCXc > 3 && sq_IsKeyDown(OPTION_HOTKEY_ATTACK, ENUM_SUBKEY_TYPE_ALL))
	{
		CQgyTQf.sq_IntVectClear();
		CQgyTQf.sq_IntVectPush(2);
		CQgyTQf.sq_AddSetStatePacket(7, STATE_PRIORITY_IGNORE_FORCE, true);
	}
}


function onSetState_DemonicLancerAttack(CQ1jqVsrKX, CQU53Rk, CQHXqm15t, CQjA2aSs53z)
{
	if (!CQ1jqVsrKX)	return;
	local CQEuoXrQ = CQ1jqVsrKX.sq_GetVectorData(CQHXqm15t, 0);
	CQ1jqVsrKX.setSkillSubState(CQEuoXrQ);

	switch(CQEuoXrQ)
	{
	case 3:
		CQ1jqVsrKX.resetHitObjectList();
		break;
	}
	CQ1jqVsrKX.getVar("DemonicLancerSpeedRate").setFloat(0, 100.0);
	CQ1jqVsrKX.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQ1jqVsrKX),CQ1jqVsrKX.getState());
	sq_SetCurrentAttackInfo(CQ1jqVsrKX, sq_GetCurrentAttackInfo(CQ1jqVsrKX));
	DemonicLancerSetStaticSpeed(CQ1jqVsrKX);
}
function onAfterSetState_DemonicLancerAttack(CQ4UgdljVp, CQQkFb3, CQI6bpopobt, CQ7CBKvh)
{
	if(!CQ4UgdljVp) return;
	local CQrSt781wN = CQ4UgdljVp.sq_GetVectorData(CQI6bpopobt, 0);
	
	if(sq_GetSkillLevel(CQ4UgdljVp, SKILL_SPEARMANSHIP) > 0)
	{
		local CQCiBYL = "character/demoniclancer/effect/animation/darknessontheabyss/spearmanshipbasicattack0" + (CQrSt781wN + 1).tostring() + "slash_00.ani";
		local CQcmtupbY = sq_AddDrawOnlyAniFromParent(CQ4UgdljVp, CQCiBYL, 0 , CQrSt781wN == 0 ? 0:-1,0);
		sq_moveWithParent(CQ4UgdljVp, CQcmtupbY);
	}
}
function onKeyFrameFlag_DemonicLancerAttack(CQAT8HbfIVY, CQdzO5BB)
{
	if (!CQAT8HbfIVY) return false;
	local CQy9zzOyyI = CQAT8HbfIVY.getSkillSubState();
	
	switch(CQdzO5BB)
	{
	case 402:
		if(sq_GetSkillLevel(CQAT8HbfIVY, SKILL_FORMLESSSPEARMAN) > 0 && CQAT8HbfIVY.isMyControlObject())	
		{
			local CQNNZtw = ((100 + CQy9zzOyyI*50)*CQAT8HbfIVY.sq_GetLevelData(SKILL_FORMLESSSPEARMAN, 0, sq_GetSkillLevel(CQAT8HbfIVY, SKILL_FORMLESSSPEARMAN))*0.01).tointeger();
			CQAT8HbfIVY.sq_StartWrite();
			CQAT8HbfIVY.sq_WriteDword(SKILL_FORMLESSSPEARMAN);
			CQAT8HbfIVY.sq_WriteDword(8);			
			CQAT8HbfIVY.sq_WriteDword(CQy9zzOyyI);	
			CQAT8HbfIVY.sq_WriteDword(CQNNZtw);		
			CQAT8HbfIVY.sq_WriteFloat(CQAT8HbfIVY.getVar("DemonicLancerSpeedRate").getFloat(0)); 	
			CQAT8HbfIVY.sq_SendCreatePassiveObjectPacket(24384, 0, 0, -1, 0);
		}
		break;
	case 401:	
	case 403:	
	case 404:	
		if(sq_GetSkillLevel(CQAT8HbfIVY, SKILL_SPEARMANSHIP) > 0)	
		{
			if(!CQAT8HbfIVY.isMyControlObject()) return;
			if(CQy9zzOyyI == 0 && CQdzO5BB != 401) break;
			if(CQy9zzOyyI == 1 && CQdzO5BB != 403) break;
			if(CQy9zzOyyI == 2 && CQdzO5BB != 404) break;
			
			local CQNNZtw = 100 + CQy9zzOyyI*35;
			CQAT8HbfIVY.sq_StartWrite();
			CQAT8HbfIVY.sq_WriteDword(SKILL_SPEARMANSHIP);
			CQAT8HbfIVY.sq_WriteDword(8);			
			CQAT8HbfIVY.sq_WriteDword(CQy9zzOyyI);	
			CQAT8HbfIVY.sq_WriteDword(CQNNZtw);		
			CQAT8HbfIVY.sq_WriteFloat(-10.0);		
			CQAT8HbfIVY.sq_SendCreatePassiveObjectPacket(24384, 0, 120, -1, 50);
		}
		break;
	}
	return true;
}


function onProcCon_DemonicLancerJump(CQFE42MPDad)
{
	if(!CQFE42MPDad) return;
	
	sq_SetKeyxEnable(CQFE42MPDad, E_ATTACK_COMMAND, true);
	if(sq_IsEnterCommand(CQFE42MPDad, E_ATTACK_COMMAND) && sq_GetSkillLevel(CQFE42MPDad, SKILL_SPEARMANSHIP) > 0)	
		CQFE42MPDad.sq_AddSetStatePacket(7, STATE_PRIORITY_IGNORE_FORCE, false);
	
}


function po_setCustomData_Formlessspearman(CQgwQTAe, CQox4eelpj)
{
	local CQ2dEA5 = CQgwQTAe.getTopCharacter();
	CQ2dEA5 = sq_GetCNRDObjectToCharacter(CQ2dEA5);
	if(!CQ2dEA5) 
	{
		if(CQgwQTAe.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQgwQTAe);
		return;
	}
	
	local CQmMjMHax = CQox4eelpj.readDword();			
	CQgwQTAe.getVar("sign").push_vector(CQmMjMHax);			
	switch(CQmMjMHax)
	{
	case 8:
		local CQJHGhuTJbB = CQox4eelpj.readDword();		
		
		local CQkanQc4 = sq_GetCustomAttackInfo(CQgwQTAe, CQJHGhuTJbB == 3 ? 57:(55 + CQJHGhuTJbB));
		sq_SetCurrentAttackBonusRate(CQkanQc4, CQox4eelpj.readDword());
		CQ2dEA5.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQgwQTAe), 8);
		sq_SetCurrentAttackInfo(CQgwQTAe, CQkanQc4);
	
		local CQaeMO6JON = CQox4eelpj.readFloat();			
		local CQ5cuVK = sq_GetCustomAni(CQ2dEA5, ANI_9_ATTACK1 + CQJHGhuTJbB);
		CQ5cuVK.setSpeedRate(CQaeMO6JON);
		CQgwQTAe.setCustomOutline(true, sq_RGBA(255,255,255, 150), false, 1);
		sq_Rewind(CQ5cuVK);
		CQ5cuVK.setRGBA(255, 255, 255, 50);
		for(local CQwfMRmhn = 0; CQwfMRmhn < sq_AniLayerListSize(CQ5cuVK); CQwfMRmhn++)
		{
			local CQO2yUR1 = sq_getAniLayerListObject(CQ5cuVK, CQwfMRmhn);
			if(CQO2yUR1) CQO2yUR1.setRGBA(255, 255, 255, 50);
		}
		CQgwQTAe.setCurrentAnimation(CQ5cuVK);
		
		CQgwQTAe.getVar("Pos").push_vector(CQgwQTAe.getXPos());
		CQgwQTAe.getVar("Pos").push_vector(sq_GetDistancePos(CQgwQTAe.getXPos(), CQgwQTAe.getDirection(), 100));
		break;
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_FORMLESSSPEARMAN, po_setCustomData_Formlessspearman);


function po_procAppend_Formlessspearman(CQ8KdaViTx)
{
    local CQWIAXI = CQ8KdaViTx.getVar("sign").get_vector(0);
    switch(CQWIAXI)
    {
    case 8:
		local CQVWc9qf8 = CQ8KdaViTx.getVar("Pos").get_vector(0);
		local CQYtXbgSQl1 = CQ8KdaViTx.getVar("Pos").get_vector(1);
		local CQSbepDt = CQ8KdaViTx.getCurrentAnimation();
		local CQfh6KWcc3 = CQSbepDt.getDelaySum(0, 4);
		local CQu4e7l = sq_GetCurrentTime(CQSbepDt);
		local CQMZ6Y4Og = sq_GetAccel(CQVWc9qf8, CQYtXbgSQl1, CQu4e7l, CQfh6KWcc3, true);
		sq_setCurrentAxisPos(CQ8KdaViTx, 0, CQMZ6Y4Og);
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_FORMLESSSPEARMAN, po_procAppend_Formlessspearman);


function po_onEndCurrentAni_Formlessspearman(CQnPauGet1H)
{
	if(CQnPauGet1H.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQnPauGet1H);
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_FORMLESSSPEARMAN, po_onEndCurrentAni_Formlessspearman);



function po_setCustomData_SpearmanShip(CQGykHy7, CQhnJ49LUS)
{
	local CQpjmzZ = CQGykHy7.getTopCharacter();
	CQpjmzZ = sq_GetCNRDObjectToCharacter(CQpjmzZ);
	if(!CQpjmzZ) 
	{
		if(CQGykHy7.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQGykHy7);
		return;
	}
	
	local CQ352tET7 = CQhnJ49LUS.readDword();			
	local CQqCiDn3pPp = CQhnJ49LUS.readDword();		
	CQGykHy7.getVar("sign").push_vector(CQ352tET7);			
	CQGykHy7.getVar("sign").push_vector(CQqCiDn3pPp);			
	
	if(sq_GetSkillLevel(CQpjmzZ, SKILL_DARKNESSONTHEABYSS) > 0) 
		CQGykHy7.getVar("engoach").setBool(0, true);
	
	local CQJS12dE = sq_GetCustomAttackInfo(CQGykHy7, 100);
	sq_SetCurrentAttackBonusRate(CQJS12dE, CQhnJ49LUS.readDword());
	CQpjmzZ.applyBasicAttackUp(CQJS12dE, CQ352tET7);
	
	sq_SetCurrentAttackInfo(CQGykHy7, CQJS12dE);
	
	local CQkiiTXmw = CQhnJ49LUS.readFloat();
	CQGykHy7.setCustomRotate(true, sq_ToRadian(40.0 + CQkiiTXmw));
	CQGykHy7.getVar().setFloat(0, CQkiiTXmw);
	if(CQGykHy7.isMyControlObject())	
		CQGykHy7.addSetStatePacket(50, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SPEARMANSHIP, po_setCustomData_SpearmanShip);


function po_setState_SpearmanShip(CQamRewgHIz, CQ5TDAkG, CQz7YN1iIT)
{
	local CQOVVhSb3 = CQamRewgHIz.getVar("sign").get_vector(0);
	local CQ8DWQrNb3t = CQamRewgHIz.getVar("sign").get_vector(1);
	local CQWFVITS = CQamRewgHIz.getTopCharacter();
	CQWFVITS = sq_GetCNRDObjectToCharacter(CQWFVITS);
	if(!CQWFVITS) 
	{
		if(CQamRewgHIz.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQamRewgHIz);
		return;
	}
	switch(CQ5TDAkG)
	{
	case 50:
		local CQVprVJtko = sq_GetCustomAni(CQWFVITS, ANI_9_DARKLANCERWEAPON_BODY);
		sq_Rewind(CQVprVJtko);
		sq_ClearAttackBox(CQVprVJtko);		
		sq_AddAttackBox(CQVprVJtko, -165, -24, 72, 120, 48, 55);
		sq_AddAttackBox(CQVprVJtko, -119, -24, 30, 125, 48, 54);
		sq_AddAttackBox(CQVprVJtko, -80, -24, -20, 130, 48, 65);
		sq_AddAttackBox(CQVprVJtko, -210, -24, 117, 105, 48, 52);
		CQamRewgHIz.setCurrentAnimation(CQVprVJtko);
		CQamRewgHIz.sq_SetMoveParticle("particle/stright.ptl", 0.0, CQamRewgHIz.getVar().getFloat(0));
		sq_SetSpeedToMoveParticle(CQamRewgHIz, 0, 1500);
		
		local CQYQ7Ri = "character/demoniclancer/effect/animation/spearmanship/spearmanshipspear_pass01.ani";
		if(CQOVVhSb3 != 8 || (CQOVVhSb3 == 8 && CQ8DWQrNb3t == 2)) CQYQ7Ri = "character/demoniclancer/effect/animation/spearmanship/spearmanshipspear_pass02.ani";
		local CQSzIUYC8 = sq_AddDrawOnlyAniFromParent(CQamRewgHIz, CQYQ7Ri, 0 ,0 ,0);
		sq_moveWithParent(CQamRewgHIz, CQSzIUYC8);
		CQSzIUYC8.setCustomRotate(true, sq_ToRadian(CQamRewgHIz.getVar().getFloat(0)));
		CQamRewgHIz.getVar("pool").push_obj_vector(CQSzIUYC8);
		break;
	case 51:
		CQamRewgHIz.getVar("time").push_vector(sq_GetObjectTime(CQamRewgHIz));
		destroyObjectByVar(CQamRewgHIz, "pool");
		local CQYQ7Ri = "character/demoniclancer/effect/animation/spearmanship/spearmanshipspear_pass01end.ani";
		if(CQOVVhSb3 != 8 || (CQOVVhSb3 == 8 && CQ8DWQrNb3t == 2)) CQYQ7Ri = "character/demoniclancer/effect/animation/spearmanship/spearmanshipspear_pass02end.ani";
		local CQSzIUYC8 = sq_AddDrawOnlyAniFromParent(CQamRewgHIz, CQYQ7Ri, 0 ,0 ,0);
		sq_moveWithParent(CQamRewgHIz, CQSzIUYC8);
		CQSzIUYC8.setCustomRotate(true, sq_ToRadian(CQamRewgHIz.getVar().getFloat(0)));
		
		CQYQ7Ri = "character/demoniclancer/effect/animation/spearmanship/spearmanshipbasicattackgroundcrack03_01.ani";
		if(CQOVVhSb3 != 8 || (CQOVVhSb3 == 8 && CQ8DWQrNb3t == 2)) CQYQ7Ri = "character/demoniclancer/effect/animation/spearmanship/spearmanshipbasicattackgroundcrack02_01.ani";
		sq_CreateDrawOnlyObject(CQamRewgHIz, CQYQ7Ri, 2, true);
		
		CQYQ7Ri = "character/demoniclancer/effect/animation/spearmanship/spearmanshipbasicattackgroundhit01_01.ani";
		if(CQOVVhSb3 == 8 && CQ8DWQrNb3t == 2) 
			CQYQ7Ri = "character/demoniclancer/effect/animation/spearmanship/spearmanshipbasicattackgroundhit02_01.ani";
		else if(CQOVVhSb3 == 7 || CQOVVhSb3 == 15)
			CQYQ7Ri = "character/demoniclancer/effect/animation/spearmanship/spearmanshipdashattackgroundhit_01.ani";
		sq_CreateDrawOnlyObject(CQamRewgHIz, CQYQ7Ri, 1, true);
		
		local CQVprVJtko = sq_GetCustomAni(CQWFVITS, CQOVVhSb3 == 7 ? (ANI_9_DARKLANCERWEAPON_BODY + 1):ANI_9_RISINGLANCERPICKEDWEAPON);
		sq_Rewind(CQVprVJtko);
		CQamRewgHIz.setCurrentAnimation(CQVprVJtko);
		
		if(!CQamRewgHIz.isMyControlObject()) break;
		if(sq_GetSkillLevel(CQWFVITS, SKILL_DARKNESSONTHEABYSS) > 0) 
		{
			if(CQamRewgHIz.getVar("sign").get_vector(0) == 8 && CQamRewgHIz.getVar("sign").get_vector(1) == 2)	
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(SKILL_DARKNESSONTHEABYSS);
				sq_BinaryWriteDword(sq_GetLevelData(CQWFVITS, SKILL_DARKNESSONTHEABYSS, 7, sq_GetSkillLevel(CQWFVITS, SKILL_DARKNESSONTHEABYSS)));
				sq_SendCreatePassiveObjectPacketPos(CQWFVITS, 24384, 0, CQamRewgHIz.getXPos(), CQamRewgHIz.getYPos(), 0);
			}
		}
		break;
	}
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SPEARMANSHIP,po_setState_SpearmanShip);


function po_procAppend_SpearmanShip(CQna3bg)
{
    local CQGeqoBQR = CQna3bg.getState();
    switch(CQGeqoBQR)
    {
    case 50:
		if(CQna3bg.isMyControlObject() && CQna3bg.getZPos() == 0)
			CQna3bg.addSetStatePacket(51, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 51:
		local CQhc3KOkWxf = sq_GetObjectTime(CQna3bg) - CQna3bg.getVar("time").get_vector(0);
		if(CQhc3KOkWxf > 700 && CQna3bg.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQna3bg);
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SPEARMANSHIP, po_procAppend_SpearmanShip);


function po_onEndCurrentAni_SpearmanShip(CQpfp7QK)
{
	if(CQpfp7QK.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQpfp7QK);
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SPEARMANSHIP, po_onEndCurrentAni_SpearmanShip);


function po_onAttack_SpearmanShip(CQ31gchEn5, CQqJFuN, CQKsbHt2T, CQTrN4zGo3N)
{
	if(!CQ31gchEn5 || CQTrN4zGo3N)	return false;
	if(!CQqJFuN.isObjectType(17)) 	return false;
	local CQsYyz5u = CQ31gchEn5.getState();
	switch(CQsYyz5u)
	{
	case 50:
		if(CQ31gchEn5.getVar("sign").get_vector(0) == 8 && CQ31gchEn5.getVar("sign").get_vector(1) == 2)	
		{
			onAttack_AddEncroach_1(CQ31gchEn5, CQqJFuN, CQKsbHt2T, CQTrN4zGo3N, 100);
			return 0;
		}
		break;
	default:
		
		break;
	}
	if(CQ31gchEn5.getVar("engoach").getBool(0))	
		onAttack_AddEncroach_1(CQ31gchEn5, CQqJFuN, CQKsbHt2T, CQTrN4zGo3N, 100);
	return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SPEARMANSHIP,po_onAttack_SpearmanShip);



function po_setCustomData_DarknessOnTheAbyss(CQ6RBWHRQo, CQx2tDuNG)
{
	local chr = CQ6RBWHRQo.getTopCharacter();
	chr = sq_GetCNRDObjectToCharacter(chr);
	if(!chr) 
	{
		if(CQ6RBWHRQo.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQ6RBWHRQo);
		return;
	}
	sq_SetCurrentAttackInfoFromCustomIndex(CQ6RBWHRQo, 128);
	chr.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQ6RBWHRQo), 8);
	sq_ChangeDrawLayer(CQ6RBWHRQo, 2);
	CQ6RBWHRQo.setTimeEvent(1, CQx2tDuNG.readDword(), 1, false);
	if(CQ6RBWHRQo.isMyControlObject())
		CQ6RBWHRQo.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKNESSONTHEABYSS, po_setCustomData_DarknessOnTheAbyss);


function po_setState_DarknessOnTheAbyss(CQP392cAdbh, CQ9LPkXY, CQtPzea92B)
{
    switch(CQ9LPkXY)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQP392cAdbh, 188);
        break;
    case 11:
        setCurrentAnimationFromCutomIndex(CQP392cAdbh, 190);
        CQP392cAdbh.setTimeEvent(0, 200, 0, true);
        break;
    case 12:
		CQP392cAdbh.removeAllTimeEvent();
        setCurrentAnimationFromCutomIndex(CQP392cAdbh, 189);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKNESSONTHEABYSS, po_setState_DarknessOnTheAbyss);


function po_onTimeEvent_DarknessOnTheAbyss(CQByZAU, CQvnwNfrZ, CQDj5hCzj72)
{
    switch(CQvnwNfrZ)
    {
    case 0:
		CQByZAU.resetHitObjectList();
        break;
    case 1:
        if(CQByZAU.isMyControlObject())
            CQByZAU.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKNESSONTHEABYSS, po_onTimeEvent_DarknessOnTheAbyss);


function po_onEndCurrentAni_DarknessOnTheAbyss(CQR5wQsX)
{
    local CQiX4LTs7I = CQR5wQsX.getState();
    switch(CQiX4LTs7I)
    {
    case 12:
        if(CQR5wQsX.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQR5wQsX);
        break;
    default:
        if(CQR5wQsX.isMyControlObject())
            CQR5wQsX.addSetStatePacket(CQiX4LTs7I + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKNESSONTHEABYSS, po_onEndCurrentAni_DarknessOnTheAbyss);


function po_onAttack_DarknessOnTheAbyss(CQo3Ub9CoNq, CQJBdNZkas, CQ7ZrvnE, CQbFylFEB)
{
	onAttack_AddEncroach_1(CQo3Ub9CoNq, CQJBdNZkas, CQ7ZrvnE, true, 100);
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKNESSONTHEABYSS, po_onAttack_DarknessOnTheAbyss);

