
function checkExecutableSkill_LungeStrike(CQKRagqh8)
{
	if (!CQKRagqh8) return false;
	local CQT2kqg1E4X = CQKRagqh8.sq_IsUseSkill(SKILL_LUNGESTRIKE);
	
	if (CQT2kqg1E4X)
	{
		CQKRagqh8.sq_IntVectClear();
		CQKRagqh8.sq_IntVectPush(0);
		CQKRagqh8.sq_AddSetStatePacket(STATE_LUNGESTRIKE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_LungeStrike(CQsKJIBD)
{
	if (!CQsKJIBD) return false;
	return true;
}

function onSetState_LungeStrike(CQ6ImCObcp, CQet1fl, CQXbiU3Bg, CQxhREFttDO)
{
	if(!CQ6ImCObcp) return;
	local CQP4DZtc = CQ6ImCObcp.sq_GetVectorData(CQXbiU3Bg, 0);
	CQ6ImCObcp.setSkillSubState(CQP4DZtc);
	local CQ9ZR9zVUY = sq_GetSkillLevel(CQ6ImCObcp, SKILL_LUNGESTRIKE);

	CQ6ImCObcp.sq_StopMove();
	switch(CQP4DZtc)
	{
	case 0:
		CQ6ImCObcp.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_LUNGESTRIKE][0]);
		CQ6ImCObcp.sq_SetCurrentAttackInfo(ATK_9_LUNGESTRIKEPIERCE);
		CQ6ImCObcp.sq_SetCurrentAttackBonusRate(CQ6ImCObcp.sq_GetBonusRateWithPassive(SKILL_LUNGESTRIKE, STATE_LUNGESTRIKE, 0,1.0));
		CQ6ImCObcp.getVar("LungeStrikePiecre").setBool(0, false);
		CQ6ImCObcp.getVar("LungeStrikePiecre").setBool(1, false);
		CQ6ImCObcp.getVar("LungeStrikeObject").clear_obj_vector();
		break;
	case 1:
		CQ6ImCObcp.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_LUNGESTRIKE][1]);
		break;
	case 2:
		CQ6ImCObcp.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_LUNGESTRIKE][2]);
		CQ6ImCObcp.getVar("LungeStrike").clear_vector();
		CQ6ImCObcp.getVar("LungeStrike").push_vector(CQ6ImCObcp.getXPos());
		CQ6ImCObcp.getVar("LungeStrike").push_vector(sq_GetDistancePos(CQ6ImCObcp.getXPos(), CQ6ImCObcp.getDirection(), 150));
		CQ6ImCObcp.getVar("LungeStrike").push_vector(sq_GetDistancePos(CQ6ImCObcp.getXPos(), CQ6ImCObcp.getDirection(), 300));
		sq_CreateDrawOnlyObject(CQ6ImCObcp, "character/demoniclancer/effect/animation/lungestrike/lungestrike_jumpdust.ani", ENUM_DRAWLAYER_NORMAL, true);
		
		local CQtPSv5 = CQ6ImCObcp.getCurrentAnimation();
		local CQByYoEel = "character/demoniclancer/1_duelist/lungestrike/ap_lungestrike.nut";
		for(local CQvnVJn7pxW = 0; CQvnVJn7pxW < CQ6ImCObcp.getVar("LungeStrikeObject").get_obj_vector_size(); CQvnVJn7pxW++)
		{
			local CQiUWTdL = CQ6ImCObcp.getVar("LungeStrikeObject").get_obj_vector(CQvnVJn7pxW);
			CQiUWTdL = sq_GetCNRDObjectToActiveObject(CQiUWTdL);
			if(!CQiUWTdL) continue;
			local CQ1k8rX = CNSquirrelAppendage.sq_GetAppendage(CQiUWTdL, CQByYoEel);
			if(!CQ1k8rX) continue;
			sq_MoveToAppendageForce(CQiUWTdL, CQ6ImCObcp, CQ6ImCObcp, 70, 0, 160, CQtPSv5.getDelaySum(0, 1), true, CQ1k8rX);
		}
		break;
	}
	CQ6ImCObcp.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_LungeStrike(CQU6IAaTH)
{
	if(!CQU6IAaTH) return;
	if(!CQU6IAaTH.isMyControlObject()) return;
	local CQHClMU3YaD = CQU6IAaTH.getSkillSubState();
	switch(CQHClMU3YaD)
	{
	case 2:
		CQU6IAaTH.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 0:
		if(!CQU6IAaTH.getVar("LungeStrikePiecre").getBool(0))
			CQU6IAaTH.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		else
		{
			CQU6IAaTH.sq_IntVectClear();
			CQU6IAaTH.sq_IntVectPush(CQHClMU3YaD + 1);
			CQU6IAaTH.sq_AddSetStatePacket(STATE_LUNGESTRIKE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	default:
		CQU6IAaTH.sq_IntVectClear();
		CQU6IAaTH.sq_IntVectPush(CQHClMU3YaD + 1);
		CQU6IAaTH.sq_AddSetStatePacket(STATE_LUNGESTRIKE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_LungeStrike(CQjSIjMH)
{
	if(!CQjSIjMH) return;
	local CQEilQAm3m = CQjSIjMH.getSkillSubState();
	switch(CQEilQAm3m)
	{
	case 2:
		local CQ4mKOe = CQjSIjMH.getVar("LungeStrike").get_vector(0);
		local CQQlqBTMX = CQjSIjMH.getVar("LungeStrike").get_vector(1);
		local CQK83R2imnu = CQjSIjMH.getVar("LungeStrike").get_vector(2);
		local CQTBpmD = sq_GetCurrentAnimation(CQjSIjMH);
		local CQsFhaYN8 = CQjSIjMH.sq_GetCurrentFrameIndex(CQTBpmD);
		local CQ6pFX7SpYk = CQTBpmD.getDelaySum(0, 1);
		local CQeQgdKt = CQTBpmD.getDelaySum(2, 2);
		local CQXzFbo9x8 = CQjSIjMH.sq_GetStateTimer();
		
		if(CQsFhaYN8 < 2)
		{
			local CQx9bpv = sq_GetAccel(CQ4mKOe, CQQlqBTMX, CQXzFbo9x8, CQ6pFX7SpYk, true);
			if(CQjSIjMH.isMovablePos(CQx9bpv, CQjSIjMH.getYPos()))
				sq_setCurrentAxisPos(CQjSIjMH, 0, CQx9bpv);
			local CQPNNL8OR = sq_GetAccel(0, 160, CQXzFbo9x8, CQ6pFX7SpYk, true);
			sq_setCurrentAxisPos(CQjSIjMH, 2, CQPNNL8OR); 
		}
		else if(CQsFhaYN8 == 2)
		{
			local CQx9bpv = sq_GetAccel(CQQlqBTMX, CQK83R2imnu, CQXzFbo9x8 - CQ6pFX7SpYk, CQeQgdKt, false);
			if(CQjSIjMH.isMovablePos(CQx9bpv, CQjSIjMH.getYPos()))
				sq_setCurrentAxisPos(CQjSIjMH, 0, CQx9bpv);
			local CQPNNL8OR = sq_GetAccel(160, 0, CQXzFbo9x8 - CQ6pFX7SpYk, CQeQgdKt, false);
			sq_setCurrentAxisPos(CQjSIjMH, 2, CQPNNL8OR); 
		}
		break;
	}
}

function onAttack_LungeStrike(CQBaPuhLna, CQve9HN, CQicP5PkTmz, CQ1Rzzw3)
{
	if(!CQBaPuhLna || CQ1Rzzw3)	return false;
	if(!CQve9HN.isObjectType(17)) 	return false;
	CQBaPuhLna.getVar("LungeStrikePiecre").setBool(0, true);
	
	local CQU2Zt4E91 = CQBaPuhLna.getCurrentAnimation();
	local CQHKwFG = "character/demoniclancer/1_duelist/lungestrike/ap_lungestrike.nut";
	if(!sq_IsFixture(CQve9HN))
	{
		CQBaPuhLna.getVar("LungeStrikeObject").push_obj_vector(CQve9HN);
		local CQjI52ygG = CNSquirrelAppendage.sq_AppendAppendage(CQve9HN, CQBaPuhLna, SKILL_LUNGESTRIKE, false, CQHKwFG, true);
		if(!CQjI52ygG) return true;
		sq_HoldAndDelayDie(CQve9HN, CQBaPuhLna, true, true, true, 120, 120, ENUM_DIRECTION_NEUTRAL, CQjI52ygG);
		CQve9HN.setCurrentDirection(sq_GetOppositeDirection(CQBaPuhLna.getDirection()));
		sq_MoveToAppendageForce(CQve9HN, CQBaPuhLna, CQBaPuhLna, 220, 0, 0, CQU2Zt4E91.getDelaySum(2, 4), true, CQjI52ygG);
	}
	
	return true;
}

function onKeyFrameFlag_LungeStrike(CQEWETxGcd8, CQ4vjr5u)
{
	if (!CQEWETxGcd8) return false;
	local CQQgEAJRgP = CQEWETxGcd8.getSkillSubState();
	local CQL3jMi = sq_GetSkillLevel(CQEWETxGcd8, SKILL_LUNGESTRIKE);
	switch(CQ4vjr5u)
	{
	case 402:
		if(CQQgEAJRgP != 0) break;
		CQEWETxGcd8.sq_PlaySound("DL_LUNGESTRIKE_01");
		if(CQEWETxGcd8.isMyControlObject())	sq_SetMyShake(CQEWETxGcd8, 5, 160);
		break;
	case 403:
		CQEWETxGcd8.getVar("LungeStrikePiecre").setBool(1, true);
		if(CQEWETxGcd8.isMyControlObject() && CQQgEAJRgP == 2)
		{
			local CQlLHhfSZ = CQEWETxGcd8.sq_GetBonusRateWithPassive(SKILL_LUNGESTRIKE, STATE_LUNGESTRIKE, 1,1.0);
			local CQIOnQCYUIC = CQEWETxGcd8.sq_GetIntData(SKILL_LUNGESTRIKE, 0);		
			
			CQEWETxGcd8.sq_StartWrite();
			CQEWETxGcd8.sq_WriteDword(SKILL_LUNGESTRIKE);
			CQEWETxGcd8.sq_WriteDword(CQlLHhfSZ);
			CQEWETxGcd8.sq_WriteDword(CQIOnQCYUIC);
			CQEWETxGcd8.sq_SendCreatePassiveObjectPacket(24384, 0, 0, 0, 0);
		}
		if(CQQgEAJRgP != 2) break;
		CQEWETxGcd8.sq_PlaySound("DL_LUNGESTRIKE_02");
		break;
	}
	
	switch(CQQgEAJRgP)
	{
	case 1:
		local CQ7tMOs9 = {
			[401] = [205, 170],
			[402] = [66, 190],
			[403] = [-70, 70]
		}
		if(!CQ7tMOs9.rawin(CQ4vjr5u)) break;
		
		local CQrbuVmC7Q = CQEWETxGcd8.getCurrentAnimation();
		local CQChfRR = "character/demoniclancer/1_duelist/lungestrike/ap_lungestrike.nut";
		for(local CQc4SmVzB = 0; CQc4SmVzB < CQEWETxGcd8.getVar("LungeStrikeObject").get_obj_vector_size(); CQc4SmVzB++)
		{
			local CQA6dar6wUP = CQEWETxGcd8.getVar("LungeStrikeObject").get_obj_vector(CQc4SmVzB);
			CQA6dar6wUP = sq_GetCNRDObjectToActiveObject(CQA6dar6wUP);
			if(!CQA6dar6wUP) continue;
			local CQdCAXls = CNSquirrelAppendage.sq_GetAppendage(CQA6dar6wUP, CQChfRR);
			if(!CQdCAXls) continue;
			sq_MoveToAppendageForce(CQA6dar6wUP, CQEWETxGcd8, CQEWETxGcd8, CQ7tMOs9[CQ4vjr5u][0], 0, CQ7tMOs9[CQ4vjr5u][1], CQrbuVmC7Q.getDelaySum(CQ4vjr5u - 400, CQ4vjr5u - 400), true, CQdCAXls);
		}
		break;
	case 2:
		if(CQ4vjr5u != 402) break;
		
		local CQrbuVmC7Q = CQEWETxGcd8.getCurrentAnimation();
		local CQChfRR = "character/demoniclancer/1_duelist/lungestrike/ap_lungestrike.nut";
		for(local CQc4SmVzB = 0; CQc4SmVzB < CQEWETxGcd8.getVar("LungeStrikeObject").get_obj_vector_size(); CQc4SmVzB++)
		{
			local CQA6dar6wUP = CQEWETxGcd8.getVar("LungeStrikeObject").get_obj_vector(CQc4SmVzB);
			CQA6dar6wUP = sq_GetCNRDObjectToActiveObject(CQA6dar6wUP);
			if(!CQA6dar6wUP) continue;
			local CQdCAXls = CNSquirrelAppendage.sq_GetAppendage(CQA6dar6wUP, CQChfRR);
			if(!CQdCAXls) continue;
			sq_MoveToAppendageForce(CQA6dar6wUP, CQEWETxGcd8, CQEWETxGcd8, 130, 0, -CQEWETxGcd8.getZPos(), CQrbuVmC7Q.getDelaySum(2, 2), true, CQdCAXls);
		}
		break;
	}
	return true;
}

function onProcCon_LungeStrike(CQmVTYp)
{
	if(!CQmVTYp) return;
	
	ForceUse_ImpactSmash(CQmVTYp, SKILL_DEMONICLANCERSMASH, [10, 12], STATE_DEMONICLANCERSMASH);
	
}




function po_setCustomData_LungeStrike(CQJDsubFi, CQkokH9n8eD)
{
    local CQaqJ5ZR = sq_GetCustomAttackInfo(CQJDsubFi, 4);
    sq_SetCurrentAttackBonusRate(CQaqJ5ZR, CQkokH9n8eD.readDword());
    sq_SetCurrentAttackInfo(CQJDsubFi, CQaqJ5ZR);
	
	local CQ5lmzaBN5 = CQkokH9n8eD.readDword() / 100.0;
	local CQw82tj = CQJDsubFi.getCustomAnimation(7);
	CQw82tj.setImageRateFromOriginal(CQ5lmzaBN5, CQ5lmzaBN5);
	CQw82tj.setAutoLayerWorkAnimationAddSizeRate(CQ5lmzaBN5);
	sq_SetAttackBoundingBoxSizeRate(CQw82tj, CQ5lmzaBN5, CQ5lmzaBN5, CQ5lmzaBN5);
	CQJDsubFi.setCurrentAnimation(CQw82tj);
	
	sq_CreateDrawOnlyObject(CQJDsubFi, "passiveobject/changqing_751675335_new/demoniclancer/animation/lungestrike/lungestrikefinishfloor_floora.ani", 2, true);
	
	if(!CQJDsubFi.isMyControlObject()) return;
	sq_flashScreen(CQJDsubFi,0, 160, 240, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
	sq_SetMyShake(CQJDsubFi, 25, 240);
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_LUNGESTRIKE, po_setCustomData_LungeStrike);


function po_onEndCurrentAni_LungeStrike(CQiaP27tZuB)
{
	if(CQiaP27tZuB.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQiaP27tZuB);
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_LUNGESTRIKE, po_onEndCurrentAni_LungeStrike);



