
function checkExecutableSkill_Immolation(CQVyP7iY2Ryx)
{
	if (!CQVyP7iY2Ryx) return false;
	local CQMQlIrI55v = CQVyP7iY2Ryx.sq_IsUseSkill(SKILL_IMMOLATION);
	
	if (CQMQlIrI55v)
	{
		CQVyP7iY2Ryx.sq_IsEnterSkillLastKeyUnits(SKILL_IMMOLATION);
		CQVyP7iY2Ryx.sq_IntVectClear();
		CQVyP7iY2Ryx.sq_IntVectPush(CQVyP7iY2Ryx.sq_GetIntData(SKILL_IMMOLATION, 8) != 0 ? 10:0);	
		CQVyP7iY2Ryx.sq_AddSetStatePacket(STATE_IMMOLATION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Immolation(CQkUH636e8fX)
{
	if (!CQkUH636e8fX) return false;
	return true;
}

function onSetState_Immolation(CQWxIGm5vAVf, CQ6ImeOKHoBy, CQeW1PQQfHrUhN, CQXtiN3kIg5)
{
	if(!CQWxIGm5vAVf) return;
	local CQxbRhF33up9j = CQWxIGm5vAVf.sq_GetVectorData(CQeW1PQQfHrUhN, 0);
	CQWxIGm5vAVf.setSkillSubState(CQxbRhF33up9j);
	local CQPhDqtpyN = sq_GetSkillLevel(CQWxIGm5vAVf, SKILL_IMMOLATION);
	local CQ94fIzUXfSJ = CQWxIGm5vAVf.sq_GetIntData(SKILL_IMMOLATION, 4)/100.0;
	
	CQWxIGm5vAVf.sq_StopMove();
	switch(CQxbRhF33up9j)
	{
	case 10:
		CQWxIGm5vAVf.getVar("extraSpeed").setFloat(0, 0.0);
		CQWxIGm5vAVf.sq_SetCurrentAnimation(ATSWORDMAN_ANI_IMMOLATIONFIXINGCAST);
		changQingSetAnimationATSwordman(CQWxIGm5vAVf, "extraSpeed");
		if(CQWxIGm5vAVf.isMyControlObject())
		{
			local CQtZSV4gktxOfV = CQWxIGm5vAVf.sq_GetIntData(SKILL_IMMOLATION, 3);	
			if(sq_GetSkillLevel(CQWxIGm5vAVf, SKILL_VESPERS) > 0)	
				CQtZSV4gktxOfV += (CQtZSV4gktxOfV*CQWxIGm5vAVf.sq_GetLevelData(SKILL_VESPERS, 3, sq_GetSkillLevel(CQWxIGm5vAVf, SKILL_VESPERS))*0.01).tointeger();
			CQWxIGm5vAVf.sq_StartWrite();
			CQWxIGm5vAVf.sq_WriteDword(SKILL_IMMOLATION);
			CQWxIGm5vAVf.sq_WriteDword(0);
			CQWxIGm5vAVf.sq_WriteDword(CQWxIGm5vAVf.sq_GetBonusRateWithPassive(SKILL_IMMOLATION, STATE_IMMOLATION, 0,1.0));	
			CQWxIGm5vAVf.sq_WriteDword(CQWxIGm5vAVf.sq_GetBonusRateWithPassive(SKILL_IMMOLATION, STATE_IMMOLATION, 3,1.0));	
			CQWxIGm5vAVf.sq_WriteDword(CQWxIGm5vAVf.sq_GetIntData(SKILL_IMMOLATION, 2));						
			CQWxIGm5vAVf.sq_WriteDword(CQWxIGm5vAVf.sq_GetIntData(SKILL_IMMOLATION, 4));						
			CQWxIGm5vAVf.sq_WriteDword(CQtZSV4gktxOfV);													
			CQWxIGm5vAVf.sq_WriteDword(sq_GetLevelData(CQWxIGm5vAVf, SKILL_IMMOLATION, 1, CQPhDqtpyN));		
			CQWxIGm5vAVf.sq_WriteDword(CQWxIGm5vAVf.sq_GetIntData(SKILL_IMMOLATION, 1));						
			CQWxIGm5vAVf.sq_SendCreatePassiveObjectPacket(24381, 0, 400, 0, 0);
		}
		break;
	case 0:
		CQWxIGm5vAVf.getVar("extraSpeed").setFloat(0, 0.0);
		CQWxIGm5vAVf.sq_SetCurrentAnimation(ATSWORDMAN_ANI_IMMOLATIONCAST);
		changQingSetAnimationATSwordman(CQWxIGm5vAVf, "extraSpeed");
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQWxIGm5vAVf), CQ94fIzUXfSJ, CQ94fIzUXfSJ, CQ94fIzUXfSJ);
		
		CQWxIGm5vAVf.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_IMMOLATIONSTART);
		CQWxIGm5vAVf.sq_SetCurrentAttackBonusRate(CQWxIGm5vAVf.sq_GetBonusRateWithPassive(SKILL_IMMOLATION, STATE_IMMOLATION, 0,1.0));
		
		local CQBPYfHFSCL = CQWxIGm5vAVf.getVar("aniSpeedRate").getFloat(0);
		destroyObjectByVar(CQWxIGm5vAVf, "Immolation");
		local CQvyVUnu7xmU1 = sq_CreateDrawOnlyObject(CQWxIGm5vAVf, "character/swordman/effect/animation/atimmolation/cast222_05.ani", 2, true);
		changQingSetFloatSizeATSwordman(CQvyVUnu7xmU1, CQBPYfHFSCL);
		changQingATSwordmanMyAnimationS(CQvyVUnu7xmU1, CQ94fIzUXfSJ);
		CQWxIGm5vAVf.getVar("Immolation").push_obj_vector(CQvyVUnu7xmU1);
		
		sq_flashScreen(CQWxIGm5vAVf,0, 0, 240, 204, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		break;
	case 1:
		CQWxIGm5vAVf.sq_SetCurrentAnimation(ATSWORDMAN_ANI_IMMOLATIONLOOP);
		changQingSetAnimationATSwordman(CQWxIGm5vAVf, "extraSpeed");
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQWxIGm5vAVf), CQ94fIzUXfSJ, CQ94fIzUXfSJ, CQ94fIzUXfSJ);
		
		CQWxIGm5vAVf.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_IMMOLATIONMULTIHIT);
		CQWxIGm5vAVf.sq_SetCurrentAttackBonusRate(CQWxIGm5vAVf.sq_GetBonusRateWithPassive(SKILL_IMMOLATION, STATE_IMMOLATION, 0,1.0));
		
		local CQBPYfHFSCL = CQWxIGm5vAVf.getVar("aniSpeedRate").getFloat(0);
		destroyObjectByVar(CQWxIGm5vAVf, "Immolation");
		local CQvyVUnu7xmU1 = sq_CreateDrawOnlyObject(CQWxIGm5vAVf, "character/swordman/effect/animation/atimmolation/loop_02.ani", 2, true);
		changQingSetFloatSizeATSwordman(CQvyVUnu7xmU1, CQBPYfHFSCL);
		changQingATSwordmanMyAnimationS(CQvyVUnu7xmU1, CQ94fIzUXfSJ);
		CQWxIGm5vAVf.getVar("Immolation").push_obj_vector(CQvyVUnu7xmU1);
		
		local CQtZSV4gktxOfV = CQWxIGm5vAVf.sq_GetIntData(SKILL_IMMOLATION, 3);	
		if(sq_GetSkillLevel(CQWxIGm5vAVf, SKILL_VESPERS) > 0)	
			CQtZSV4gktxOfV += (CQtZSV4gktxOfV*CQWxIGm5vAVf.sq_GetLevelData(SKILL_VESPERS, 3, sq_GetSkillLevel(CQWxIGm5vAVf, SKILL_VESPERS))*0.01).tointeger();
		CQWxIGm5vAVf.setTimeEvent(0, CQtZSV4gktxOfV, 0, false);
		break;
	case 2:
		CQWxIGm5vAVf.stopTimeEvent(0);
		CQWxIGm5vAVf.sq_SetCurrentAnimation(ATSWORDMAN_ANI_IMMOLATIONEND);
		changQingSetAnimationATSwordman(CQWxIGm5vAVf, "extraSpeed");
		
		local CQBPYfHFSCL = CQWxIGm5vAVf.getVar("aniSpeedRate").getFloat(0);
		destroyObjectByVar(CQWxIGm5vAVf, "Immolation");
		local CQvyVUnu7xmU1 = sq_CreateDrawOnlyObject(CQWxIGm5vAVf, "character/swordman/effect/animation/atimmolation/end_magiccircle_01.ani", 2, true);
		changQingSetFloatSizeATSwordman(CQvyVUnu7xmU1, CQBPYfHFSCL);
		changQingATSwordmanMyAnimationS(CQvyVUnu7xmU1, CQ94fIzUXfSJ);
		
		local CQGilKAXWjGAZw = CQWxIGm5vAVf.sq_GetIntData(SKILL_IMMOLATION, 6);
		local CQhmK6er4ov = CQWxIGm5vAVf.sq_GetIntData(SKILL_IMMOLATION, 2);
		if(sq_GetSkillLevel(CQWxIGm5vAVf, SKILL_VESPERS) > 0)	
		{
			CQGilKAXWjGAZw += (CQGilKAXWjGAZw*CQWxIGm5vAVf.sq_GetLevelData(SKILL_VESPERS, 13, sq_GetSkillLevel(CQWxIGm5vAVf, SKILL_VESPERS))*0.01).tointeger();
			CQhmK6er4ov += (CQhmK6er4ov*CQWxIGm5vAVf.sq_GetLevelData(SKILL_VESPERS, 2, sq_GetSkillLevel(CQWxIGm5vAVf, SKILL_VESPERS))*0.01).tointeger();
		}
		local CQpTqckznHCQX = CQWxIGm5vAVf.sq_GetVectorData(CQeW1PQQfHrUhN, 1);
		local CQ373u25Ag = sq_GetShuttleValue(CQWxIGm5vAVf.sq_GetBonusRateWithPassive(SKILL_IMMOLATION, STATE_IMMOLATION, 2,1.0), CQWxIGm5vAVf.sq_GetBonusRateWithPassive(SKILL_IMMOLATION, STATE_IMMOLATION, 3,1.0), CQpTqckznHCQX, CQhmK6er4ov);
		
		if(CQWxIGm5vAVf.isMyControlObject())
		{
			CQWxIGm5vAVf.sq_StartWrite();
			CQWxIGm5vAVf.sq_WriteDword(SKILL_IMMOLATION);
			CQWxIGm5vAVf.sq_WriteDword(10);
			CQWxIGm5vAVf.sq_WriteDword(CQ373u25Ag);														
			CQWxIGm5vAVf.sq_WriteDword(CQWxIGm5vAVf.sq_GetIntData(SKILL_IMMOLATION, 4));						
			CQWxIGm5vAVf.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 100);
		}
		break;
	}
}

function onTimeEvent_Immolation(CQTVpGDsTu4fCS, CQsDh4WQiBo, CQ6FFl7jVffZS)
{
	if(!CQTVpGDsTu4fCS) return;
	CQTVpGDsTu4fCS.resetHitObjectList();
}

function onEndCurrentAni_Immolation(CQepgWKJQt)
{
	if(!CQepgWKJQt) return;
	if(!CQepgWKJQt.isMyControlObject()) return;
	local CQXQFDopGCzo = CQepgWKJQt.getSkillSubState();
	switch(CQXQFDopGCzo)
	{
	case 2:
	case 10:
		CQepgWKJQt.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQepgWKJQt.sq_IntVectClear();
		CQepgWKJQt.sq_IntVectPush(CQXQFDopGCzo + 1);
		CQepgWKJQt.sq_AddSetStatePacket(STATE_IMMOLATION, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onAttack_Immolation(CQxzb1vnczKQIP, CQP9Bk81srU, CQ9MteLF2ZNRO, CQtH9PqntT)
{
	if(!CQxzb1vnczKQIP || CQtH9PqntT)	return false;
	if(!CQP9Bk81srU.isObjectType(17)) 	return false;
	local CQBaPNhfZE75 = sq_GetSkillLevel(CQxzb1vnczKQIP, SKILL_IMMOLATION);
	
	local CQvexgNBjKaVEW = "character/atswordman/2_darktempler/immolation/ap_immolation.nut";
	local CQDcOqPySjh = CNSquirrelAppendage.sq_AppendAppendage(CQP9Bk81srU, CQxzb1vnczKQIP, SKILL_IMMOLATION, false, CQvexgNBjKaVEW, true);
	if(CQDcOqPySjh)
	{
		sq_MoveToAppendageForce(CQP9Bk81srU, CQxzb1vnczKQIP, CQxzb1vnczKQIP, 0, 0, CQP9Bk81srU.getZPos(), 1000, true, CQDcOqPySjh,true);
		CQDcOqPySjh.getAppendageInfo().setValidTime(CQxzb1vnczKQIP.sq_GetIntData(SKILL_IMMOLATION, 1));
		
		local CQRfzIwc6oDEw = CQxzb1vnczKQIP.sq_GetLevelData(SKILL_IMMOLATION, 1, CQBaPNhfZE75);
		local CQi1ZCj8oM = CQDcOqPySjh.sq_getChangeStatus("immolation");
		if(!CQi1ZCj8oM)
		{
			CQi1ZCj8oM = CQDcOqPySjh.sq_AddChangeStatus("immolation",CQP9Bk81srU, CQxzb1vnczKQIP, 0, 10, false, -CQRfzIwc6oDEw );
			CQi1ZCj8oM = CQDcOqPySjh.sq_AddChangeStatus("immolation",CQP9Bk81srU, CQxzb1vnczKQIP, 0, 11, false, -CQRfzIwc6oDEw );
		}
		else
		{
			CQi1ZCj8oM.clearParameter();
			CQi1ZCj8oM.addParameter(10, false, -CQRfzIwc6oDEw.tofloat());
			CQi1ZCj8oM.addParameter(11, false, -CQRfzIwc6oDEw.tofloat());
		}
	}
}

function onProcCon_Immolation(CQ1JwfGPBgXv)
{
	if(!CQ1JwfGPBgXv) return;
	local CQUs5UyezuQhUe = CQ1JwfGPBgXv.getSkillSubState();
	local CQHrEExlHB2 = sq_GetSkillLevel(CQ1JwfGPBgXv, SKILL_IMMOLATION);
	
	if(CQUs5UyezuQhUe == 1)
	{
		local CQjYjZ5ZffiVm = CQ1JwfGPBgXv.isDownSkillLastKey();
		local CQERE9Hsrt = CQ1JwfGPBgXv.sq_GetStateTimer();
		local CQL2jviq3COa = CQ1JwfGPBgXv.sq_GetIntData(SKILL_IMMOLATION, 6);
		local CQl3Hof4bzT = CQ1JwfGPBgXv.sq_GetIntData(SKILL_IMMOLATION, 2);
		if(sq_GetSkillLevel(CQ1JwfGPBgXv, SKILL_VESPERS) > 0)	
		{
			CQL2jviq3COa += (CQL2jviq3COa*CQ1JwfGPBgXv.sq_GetLevelData(SKILL_VESPERS, 13, sq_GetSkillLevel(CQ1JwfGPBgXv, SKILL_VESPERS))*0.01).tointeger();
			CQl3Hof4bzT += (CQl3Hof4bzT*CQ1JwfGPBgXv.sq_GetLevelData(SKILL_VESPERS, 2, sq_GetSkillLevel(CQ1JwfGPBgXv, SKILL_VESPERS))*0.01).tointeger();
		}
		if(CQERE9Hsrt > CQl3Hof4bzT || (CQERE9Hsrt > CQL2jviq3COa && !CQjYjZ5ZffiVm))
		{
			CQ1JwfGPBgXv.sq_IntVectClear();
			CQ1JwfGPBgXv.sq_IntVectPush(2);
			CQ1JwfGPBgXv.sq_IntVectPush(CQERE9Hsrt);
			CQ1JwfGPBgXv.sq_AddSetStatePacket(STATE_IMMOLATION, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	if(CQUs5UyezuQhUe != 2)
	{
		sq_SetKeyxEnable(CQ1JwfGPBgXv, E_JUMP_COMMAND, true);
		if(sq_IsEnterCommand(CQ1JwfGPBgXv, E_JUMP_COMMAND))
			CQ1JwfGPBgXv.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
	}
	
}



function ChangQingATSwordmanFun2Immolation(CQIZnJCJPrJvz, CQ7PM6sokZ, CQryucmhiTB6)
{
	destroyObjectByVar(CQIZnJCJPrJvz, "Immolation");
	local CQCnfyR17Er8jA = CQIZnJCJPrJvz.getVar().get_vector(2)*0.01;
	switch(CQ7PM6sokZ)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQIZnJCJPrJvz, 243);
		sq_SetAttackBoundingBoxSizeRate(CQIZnJCJPrJvz.getCurrentAnimation(), CQCnfyR17Er8jA, CQCnfyR17Er8jA, CQCnfyR17Er8jA);
		local CQcjAGViqK5 = sq_CreateDrawOnlyObject(CQIZnJCJPrJvz, "character/swordman/effect/animation/atimmolation/cast222_05.ani", 2, true);
		changQingATSwordmanMyAnimationS(CQcjAGViqK5, CQCnfyR17Er8jA);
		CQIZnJCJPrJvz.getVar("Immolation").push_obj_vector(CQcjAGViqK5);
		break;
	case 11:
		setCurrentAnimationFromCutomIndex(CQIZnJCJPrJvz, 241);
		sq_Rewind(CQIZnJCJPrJvz.getCurrentAnimation());
		sq_SetAttackBoundingBoxSizeRate(CQIZnJCJPrJvz.getCurrentAnimation(), CQCnfyR17Er8jA, CQCnfyR17Er8jA, CQCnfyR17Er8jA);
		local CQcjAGViqK5 = sq_CreateDrawOnlyObject(CQIZnJCJPrJvz, "character/swordman/effect/animation/atimmolation/loop_02.ani", 2, true);
		changQingATSwordmanMyAnimationS(CQcjAGViqK5, CQCnfyR17Er8jA);
		CQIZnJCJPrJvz.getVar("Immolation").push_obj_vector(CQcjAGViqK5);
		break;
	case 12:
		CQIZnJCJPrJvz.stopTimeEvent(1);
		setCurrentAnimationFromCutomIndex(CQIZnJCJPrJvz, 242);
		sq_SetAttackBoundingBoxSizeRate(CQIZnJCJPrJvz.getCurrentAnimation(), CQCnfyR17Er8jA, CQCnfyR17Er8jA, CQCnfyR17Er8jA);
		local CQcjAGViqK5 = sq_CreateDrawOnlyObject(CQIZnJCJPrJvz, "character/swordman/effect/animation/atimmolation/end_magiccircle_01.ani", 2, true);
		changQingATSwordmanMyAnimationS(CQcjAGViqK5, CQCnfyR17Er8jA);
		if(CQIZnJCJPrJvz.isMyControlObject())
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_IMMOLATION);
			sq_BinaryWriteDword(10);
			sq_BinaryWriteDword(CQIZnJCJPrJvz.getVar().get_vector(0));
			sq_BinaryWriteDword(CQIZnJCJPrJvz.getVar().get_vector(2));
			sq_SendCreatePassiveObjectPacket(CQIZnJCJPrJvz, 24381, 0, 0, 0, 100, CQIZnJCJPrJvz.getDirection());
		}
		break;
	}
}


function ChangQingATSwordmanFun4Immolation(CQyAcO2SaMSt, CQNuCBFt1gxURW, CQbUeRtcWuZ)
{
	switch(CQNuCBFt1gxURW)
	{
	case 0:
		if(CQyAcO2SaMSt.isMyControlObject())
			CQyAcO2SaMSt.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 1:
		CQyAcO2SaMSt.resetHitObjectList();
		break;
	}
	return false;
}


function ChangQingATSwordmanFun3Immolation(CQFk6mzVLBq82)
{
	local CQg6sa4Ohc = CQFk6mzVLBq82.getState();
	switch(CQg6sa4Ohc)
	{
	case 10:
	case 11:
		if(CQFk6mzVLBq82.isMyControlObject())
			CQFk6mzVLBq82.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQFk6mzVLBq82.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQFk6mzVLBq82);
		break;
	}
}


function ChangQingATSwordmanFun5Immolation(CQoCTXpeAtyJ, CQ2Ssdb76C8IBr)
{
	local CQmokb9LozI = CQoCTXpeAtyJ.getState();
	switch(CQmokb9LozI)
	{
	case 10:
		CQoCTXpeAtyJ.setTimeEvent(0, CQoCTXpeAtyJ.getVar().get_vector(1), 1, false);	
		CQoCTXpeAtyJ.setTimeEvent(1, CQoCTXpeAtyJ.getVar().get_vector(3), 0, false);	
		return true;
	}
	return true;
}


function ChangQingATSwordmanFun6Immolation(CQHqJpZaVskUN, CQjlmLETlZGTZk, CQEz27n3GTv, CQL9oYMEdE)
{
	local CQlNRuAmeJe2 = CQHqJpZaVskUN.getState();
    switch(CQlNRuAmeJe2)
    {
    case 11:
		if(!CQjlmLETlZGTZk.isObjectType(17)) return 0;
		if(sq_IsHoldable(CQHqJpZaVskUN,CQjlmLETlZGTZk) && !CNSquirrelAppendage.sq_IsAppendAppendage(CQjlmLETlZGTZk, "character/atswordman/2_darktempler/immolation/ap_immolation.nut"))
		{
			local CQIGDHeh2j4ZAW = CNSquirrelAppendage.sq_AppendAppendage(CQjlmLETlZGTZk, CQHqJpZaVskUN, SKILL_IMMOLATION, false, "character/atswordman/2_darktempler/immolation/ap_immolation.nut", true);				 
			if(CQIGDHeh2j4ZAW) 
			{
				sq_MoveToAppendageForce(CQjlmLETlZGTZk, CQHqJpZaVskUN, CQHqJpZaVskUN, 0, 0, CQjlmLETlZGTZk.getZPos(), 200, true, CQIGDHeh2j4ZAW,true);
				CQIGDHeh2j4ZAW.getAppendageInfo().setValidTime(CQHqJpZaVskUN.getVar().get_vector(4));
				
				local CQ7ER5kGvoo = CQHqJpZaVskUN.getVar().get_vector(5);
				local CQrwDz1iZMRiS = CQIGDHeh2j4ZAW.sq_getChangeStatus("immolation");
				if(!CQrwDz1iZMRiS)
				{
					CQrwDz1iZMRiS = CQIGDHeh2j4ZAW.sq_AddChangeStatus("immolation",CQjlmLETlZGTZk, CQHqJpZaVskUN, 0, 10, false, -CQ7ER5kGvoo );
					CQrwDz1iZMRiS = CQIGDHeh2j4ZAW.sq_AddChangeStatus("immolation",CQjlmLETlZGTZk, CQHqJpZaVskUN, 0, 11, false, -CQ7ER5kGvoo );
				}
				else
				{
					CQrwDz1iZMRiS.clearParameter();
					CQrwDz1iZMRiS.addParameter(10, false, -CQ7ER5kGvoo.tofloat());
					CQrwDz1iZMRiS.addParameter(11, false, -CQ7ER5kGvoo.tofloat());
				}
			}
		}
        break;
    }
    return 0;
}


