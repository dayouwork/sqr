
function checkExecutableSkill_UltimateBlade(CQygGN87ElCcw)
{
	if (!CQygGN87ElCcw) return false;
	local CQN3ngLZfw = CQygGN87ElCcw.sq_IsUseSkill(SKILL_ULTIMATEBLADE);
	
	if (CQN3ngLZfw)
	{
		CQygGN87ElCcw.sq_IntVectClear();
		CQygGN87ElCcw.sq_IntVectPush(0);
		CQygGN87ElCcw.sq_AddSetStatePacket(STATE_ULTIMATEBLADE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_UltimateBlade(CQbZNqperK34)
{
	if (!CQbZNqperK34) return false;
	return true;
}

function onSetState_UltimateBlade(CQFPbIglKkiXU1, CQgyNCB4bpd, CQonyfOaPHPpm, CQ2jdUQqkg)
{
	if(!CQFPbIglKkiXU1) return;
	local CQm5PEjhiiJc = CQFPbIglKkiXU1.sq_GetVectorData(CQonyfOaPHPpm, 0);
	CQFPbIglKkiXU1.setSkillSubState(CQm5PEjhiiJc);
	local CQJ6xZMHVNngvM = sq_GetSkillLevel(CQFPbIglKkiXU1, SKILL_ULTIMATEBLADE);
	local CQkCX8yoQfN = CQFPbIglKkiXU1.getVar("aniSpeedRate").getFloat(0);
	
	CQFPbIglKkiXU1.sq_StopMove();
	switch(CQm5PEjhiiJc)
	{
	case 0:
		CQFPbIglKkiXU1.getVar("extraRare").setFloat(0, 0.0);
		CQFPbIglKkiXU1.sq_SetCurrentAnimation(ATSWORDMAN_ANI_ULTIMATEBLADE_START_GRAB);
		changQingSetAnimationATSwordman(CQFPbIglKkiXU1, "extraRare");
		CQkCX8yoQfN = CQFPbIglKkiXU1.getVar("aniSpeedRate").getFloat(0);
		CQFPbIglKkiXU1.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_ULTIMATEBLADESTART);
		CQFPbIglKkiXU1.sq_SetCurrentAttackBonusRate(CQFPbIglKkiXU1.sq_GetBonusRateWithPassive(SKILL_ULTIMATEBLADE, STATE_ULTIMATEBLADE, 0,1.0));
		CQFPbIglKkiXU1.getVar("UltimateBladeDamager").clear_obj_vector();
		changQingSetFloatSizeATSwordman(sq_CreateDrawOnlyObject(CQFPbIglKkiXU1, "character/swordman/effect/animation/atultimateblade/start/start_grab_floor01.ani", 2, true), CQkCX8yoQfN);
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQFPbIglKkiXU1, "character/swordman/effect/animation/atultimateblade/start/start_grab_clawn02.ani", 0, 0, 0), CQkCX8yoQfN);
		if(!CQFPbIglKkiXU1.isMyControlObject()) break;
		sq_flashScreen(CQFPbIglKkiXU1,160, 0, 0, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		CQFPbIglKkiXU1.getVar("ultimateBladeForce").setBool(0, false);
		CQFPbIglKkiXU1.getVar("UltimateBlade").clear_vector();
		CQFPbIglKkiXU1.getVar("UltimateBlade").push_vector(CQFPbIglKkiXU1.getDirection());
		break;
	case 1:
		CQFPbIglKkiXU1.sq_SetCurrentAnimation(ATSWORDMAN_ANI_ULTIMATEBLADE_START_PULL);
		changQingSetFloatSizeATSwordman(sq_CreateDrawOnlyObject(CQFPbIglKkiXU1, "character/swordman/effect/animation/atultimateblade/start/start_pull_floorn01.ani", 2, true), CQkCX8yoQfN);
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQFPbIglKkiXU1, "character/swordman/effect/animation/atultimateblade/start/start_pull_clawn02.ani", 0, 0, 0), CQkCX8yoQfN);
		if(!CQFPbIglKkiXU1.isMyControlObject()) break;
		sq_SetMyShake(CQFPbIglKkiXU1, 3, 40);
		break;
	case 2:
		CQFPbIglKkiXU1.sq_PlaySound("SW_ULTIMATE_BLADE_02");
		CQFPbIglKkiXU1.sq_SetCurrentAnimation(ATSWORDMAN_ANI_ULTIMATEBLADE_BASIC_ATTACK01);
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQFPbIglKkiXU1, "character/swordman/effect/animation/atultimateblade/attackbasic/basic_attack01_clawn03.ani", 0, 0, 0), CQkCX8yoQfN);
		
		if(!CQFPbIglKkiXU1.isMyControlObject()) break;
		sq_flashScreen(CQFPbIglKkiXU1,0, 0, 40, 25, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQFPbIglKkiXU1, 3, 40);
		
		CQFPbIglKkiXU1.sq_StartWrite();
		CQFPbIglKkiXU1.sq_WriteDword(SKILL_ULTIMATEBLADE);
		CQFPbIglKkiXU1.sq_WriteDword(149);																				
		CQFPbIglKkiXU1.sq_WriteDword(CQFPbIglKkiXU1.sq_GetBonusRateWithPassive(SKILL_ULTIMATEBLADE, STATE_ULTIMATEBLADE, 2,1.0));	
		CQFPbIglKkiXU1.sq_WriteDword(286);																	
		CQFPbIglKkiXU1.sq_WriteDword(CQFPbIglKkiXU1.sq_GetIntData(SKILL_ULTIMATEBLADE, 0));							
		CQFPbIglKkiXU1.sq_SendCreatePassiveObjectPacket(24381, 0, 133, 0, 0);
		break;
	case 3:
		CQFPbIglKkiXU1.sq_SetCurrentAnimation(ATSWORDMAN_ANI_ULTIMATEBLADE_BASIC_ATTACK02);
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQFPbIglKkiXU1, "character/swordman/effect/animation/atultimateblade/attackbasic/basic_attack02_clawn03.ani", 0, 0, 0), CQkCX8yoQfN);
		if(!CQFPbIglKkiXU1.isMyControlObject()) break;
		sq_flashScreen(CQFPbIglKkiXU1,0, 0, 40, 25, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQFPbIglKkiXU1, 3, 40);
		
		CQFPbIglKkiXU1.sq_StartWrite();
		CQFPbIglKkiXU1.sq_WriteDword(SKILL_ULTIMATEBLADE);
		CQFPbIglKkiXU1.sq_WriteDword(149);																				
		CQFPbIglKkiXU1.sq_WriteDword(CQFPbIglKkiXU1.sq_GetBonusRateWithPassive(SKILL_ULTIMATEBLADE, STATE_ULTIMATEBLADE, 2,1.0));	
		CQFPbIglKkiXU1.sq_WriteDword(286);																	
		CQFPbIglKkiXU1.sq_WriteDword(CQFPbIglKkiXU1.sq_GetIntData(SKILL_ULTIMATEBLADE, 0));							
		CQFPbIglKkiXU1.sq_SendCreatePassiveObjectPacket(24381, 0, -87, 0, 0);
		break;
	case 4:
		CQFPbIglKkiXU1.sq_SetCurrentAnimation(ATSWORDMAN_ANI_ULTIMATEBLADE_BASIC_ATTACK03);
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQFPbIglKkiXU1, "character/swordman/effect/animation/atultimateblade/attackbasic/basic_attack03_clawn03.ani", 0, 0, 0), CQkCX8yoQfN);
		if(!CQFPbIglKkiXU1.isMyControlObject()) break;
		sq_flashScreen(CQFPbIglKkiXU1,0, 0, 40, 25, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQFPbIglKkiXU1, 3, 40);
		
		CQFPbIglKkiXU1.sq_StartWrite();
		CQFPbIglKkiXU1.sq_WriteDword(SKILL_ULTIMATEBLADE);
		CQFPbIglKkiXU1.sq_WriteDword(149);																				
		CQFPbIglKkiXU1.sq_WriteDword(CQFPbIglKkiXU1.sq_GetBonusRateWithPassive(SKILL_ULTIMATEBLADE, STATE_ULTIMATEBLADE, 2,1.0));	
		CQFPbIglKkiXU1.sq_WriteDword(286);																	
		CQFPbIglKkiXU1.sq_WriteDword(CQFPbIglKkiXU1.sq_GetIntData(SKILL_ULTIMATEBLADE, 0));							
		CQFPbIglKkiXU1.sq_SendCreatePassiveObjectPacket(24381, 0, 155, 0, 0);
		break;
	case 5:
		CQFPbIglKkiXU1.sq_SetCurrentAnimation(ATSWORDMAN_ANI_ULTIMATEBLADE_BASIC_ATTACK04);
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQFPbIglKkiXU1, "character/swordman/effect/animation/atultimateblade/attackbasic/basic_attack04_clawn03.ani", 0, 0, 0), CQkCX8yoQfN);
		if(!CQFPbIglKkiXU1.isMyControlObject()) break;
		sq_flashScreen(CQFPbIglKkiXU1,0, 0, 40, 25, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM);	
		sq_SetMyShake(CQFPbIglKkiXU1, 3, 40);
		
		CQFPbIglKkiXU1.sq_StartWrite();
		CQFPbIglKkiXU1.sq_WriteDword(SKILL_ULTIMATEBLADE);
		CQFPbIglKkiXU1.sq_WriteDword(149);																				
		CQFPbIglKkiXU1.sq_WriteDword(CQFPbIglKkiXU1.sq_GetBonusRateWithPassive(SKILL_ULTIMATEBLADE, STATE_ULTIMATEBLADE, 2,1.0));	
		CQFPbIglKkiXU1.sq_WriteDword(286);																	
		CQFPbIglKkiXU1.sq_WriteDword(CQFPbIglKkiXU1.sq_GetIntData(SKILL_ULTIMATEBLADE, 0));							
		CQFPbIglKkiXU1.sq_SendCreatePassiveObjectPacket(24381, 0, -90, 0, 0);
		break;
	case 6:
		if(CQFPbIglKkiXU1.sq_GetVectorData(CQonyfOaPHPpm, 1) < 2)
			CQFPbIglKkiXU1.setDirection(CQFPbIglKkiXU1.sq_GetVectorData(CQonyfOaPHPpm, 1));
		CQFPbIglKkiXU1.sq_SetCurrentAnimation(ATSWORDMAN_ANI_ULTIMATEBLADE_FINISH);
		changQingSetFloatSizeATSwordman(sq_CreateDrawOnlyObject(CQFPbIglKkiXU1, "character/swordman/effect/animation/atultimateblade/finish/finish_floorn01.ani", 1, true), CQkCX8yoQfN);
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQFPbIglKkiXU1, "character/swordman/effect/animation/atultimateblade/finish/finish_dust02.ani", 0, 0, 0), CQkCX8yoQfN);
		if(!CQFPbIglKkiXU1.isMyControlObject()) break;
		sq_flashScreen(CQFPbIglKkiXU1,160, 0, 0, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	}
	changQingSetAnimationATSwordman(CQFPbIglKkiXU1, "extraRare");
}

function onAttack_UltimateBlade(CQwSevxbFt, CQZiXo5M9V6D, CQzmwJHDa9Epjk, CQOT56ut1rh)
{
	if(!CQwSevxbFt || CQOT56ut1rh)	return false;
	if(!CQZiXo5M9V6D.isObjectType(17)) 	return false;
	local CQ87accdYZDck = CQwSevxbFt.getSkillSubState();
	
	switch(CQ87accdYZDck)
	{
	case 0:
		local CQWVkAXVLl = sq_GetCurrentAttackInfo(CQwSevxbFt);
		CQwSevxbFt.getVar("ultimateBladeForce").setBool(0, true);	
		
		if(sq_IsGrabable(CQwSevxbFt, CQZiXo5M9V6D) && CQwSevxbFt.sq_GetIntData(SKILL_ULTIMATEBLADE, 1) == 0)
		{
			CQwSevxbFt.getVar("UltimateBladeDamager").push_obj_vector(CQZiXo5M9V6D);
			local CQVDHMathwZj = CNSquirrelAppendage.sq_AppendAppendage(CQZiXo5M9V6D, CQwSevxbFt, SKILL_ULTIMATEBLADE, false, "character/atswordman/3_demonslayer/ultimateblade/ap_ultimateblade.nut", true);
			if(CQVDHMathwZj)
				sq_HoldAndDelayDie(CQZiXo5M9V6D, CQwSevxbFt, true, true, true, 150, 150, ENUM_DIRECTION_NEUTRAL, CQVDHMathwZj);
			sq_SetCurrentAttackBonusRate(CQWVkAXVLl, CQwSevxbFt.sq_GetBonusRateWithPassive(SKILL_ULTIMATEBLADE, STATE_ULTIMATEBLADE, 0,1.0));
		}
		else	
			sq_SetCurrentAttackBonusRate(CQWVkAXVLl, CQwSevxbFt.sq_GetBonusRateWithPassive(SKILL_ULTIMATEBLADE, STATE_ULTIMATEBLADE, 1,1.0));
		break;
	}

	return true;
}

function onEndCurrentAni_UltimateBlade(CQYpUjmxAKq6R4)
{
	if(!CQYpUjmxAKq6R4) return;
	if(!CQYpUjmxAKq6R4.isMyControlObject()) return;
	local CQAQ1QR76k2 = CQYpUjmxAKq6R4.getSkillSubState();
	switch(CQAQ1QR76k2)
	{
	case 5:
		CQYpUjmxAKq6R4.sq_IntVectClear();
		CQYpUjmxAKq6R4.sq_IntVectPush(6);
		CQYpUjmxAKq6R4.sq_IntVectPush(CQYpUjmxAKq6R4.getVar("UltimateBlade").get_vector(0));
		CQYpUjmxAKq6R4.sq_AddSetStatePacket(STATE_ULTIMATEBLADE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 6:
		CQYpUjmxAKq6R4.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 1:
		if(CQYpUjmxAKq6R4.getVar("UltimateBladeDamager").get_obj_vector_size() > 0)
		{
			CQYpUjmxAKq6R4.sq_IntVectClear();
			CQYpUjmxAKq6R4.sq_IntVectPush(CQAQ1QR76k2 + 1);
			CQYpUjmxAKq6R4.sq_AddSetStatePacket(STATE_ULTIMATEBLADE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
			CQYpUjmxAKq6R4.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQYpUjmxAKq6R4.sq_IntVectClear();
		CQYpUjmxAKq6R4.sq_IntVectPush(CQAQ1QR76k2 + 1);
		CQYpUjmxAKq6R4.sq_AddSetStatePacket(STATE_ULTIMATEBLADE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_UltimateBlade(CQdzUOVOmpuG, CQy91VIwBH9a8F)
{
	if (!CQdzUOVOmpuG) return false;
	local CQNNuRTTlgI = sq_GetSkillLevel(CQdzUOVOmpuG, SKILL_ULTIMATEBLADE);
	local CQbGfm2LpiTbB = CQdzUOVOmpuG.getSkillSubState();
	switch(CQbGfm2LpiTbB)
	{
	case 0:
		if(!CQdzUOVOmpuG.isMyControlObject()) break;
		switch(CQy91VIwBH9a8F)
		{
		case 402: sq_flashScreen(CQdzUOVOmpuG,0, 0, 160, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	break;
		case 0:	sq_flashScreen(CQdzUOVOmpuG,0, 0, 160, 51, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM); sq_SetMyShake(CQdzUOVOmpuG, 4, 160); break;
		}
		break;
	case 1:
		switch(CQy91VIwBH9a8F)
		{
		case 401: 	
			if(!CQdzUOVOmpuG.isMyControlObject()) break;
			sq_SetMyShake(CQdzUOVOmpuG, 2, 80);
			break;
		case 402:	
			if(!CQdzUOVOmpuG.isMyControlObject()) break;
			sq_SetMyShake(CQdzUOVOmpuG, 1, 180);
			break;
		case 403: 	
			grabMonsters_Ultimateblade(CQdzUOVOmpuG, -37, 0, 148);
			break;	
		case 404:	
			grabMonsters_Ultimateblade(CQdzUOVOmpuG, -27, 0, 182);
			break;
		}
		break;
	case 2:
		switch(CQy91VIwBH9a8F)
		{
		case 401: 
			grabMonsters_Ultimateblade(CQdzUOVOmpuG, 133, 0, 130);
			break;	
		case 402: 
			grabMonsters_Ultimateblade(CQdzUOVOmpuG, 150, 0, 197);
			break;
		}
		break;
	case 3:
		switch(CQy91VIwBH9a8F)
		{
		case 401: 
			grabMonsters_Ultimateblade(CQdzUOVOmpuG, -87, 0, 166);
			break;	
		case 402: 
			grabMonsters_Ultimateblade(CQdzUOVOmpuG, -132, 0, 171);
			break;
		}
		break;
	case 4:
		switch(CQy91VIwBH9a8F)
		{
		case 401: 
			grabMonsters_Ultimateblade(CQdzUOVOmpuG, 155, 0, 124);
			break;	
		case 402: 
			grabMonsters_Ultimateblade(CQdzUOVOmpuG, 149, 0, 171);
			break;
		}
		break;
	case 5:
		switch(CQy91VIwBH9a8F)
		{
		case 401: 
			grabMonsters_Ultimateblade(CQdzUOVOmpuG, -90, 0, 168);
			break;	
		case 402: 
			grabMonsters_Ultimateblade(CQdzUOVOmpuG, -127, 0, 170);
			break;
		}
		break;
	case 6:
		switch(CQy91VIwBH9a8F)
		{
		case 400: 
			grabMonsters_Ultimateblade(CQdzUOVOmpuG, -47, 0, 224);
			break;
		case 401: 
			grabMonsters_Ultimateblade(CQdzUOVOmpuG, -25, 0, 242);
			break;	
		case 0: 
			grabMonsters_Ultimateblade(CQdzUOVOmpuG, -127, 0, 170);
			if(!CQdzUOVOmpuG.isMyControlObject()) break;
			sq_flashScreen(CQdzUOVOmpuG,0, 0, 160, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQdzUOVOmpuG, 6, 240);
			
			break;
		case 1: 
			grabMonsters_Ultimateblade(CQdzUOVOmpuG, 228, 0, 65);
			for(local CQFESaDEdN = 0; CQFESaDEdN < CQdzUOVOmpuG.getVar("UltimateBladeDamager").get_obj_vector_size(); CQFESaDEdN++)
			{
				local CQgwYXWmefb7 = CQdzUOVOmpuG.getVar("UltimateBladeDamager").get_obj_vector(CQFESaDEdN);
				CQgwYXWmefb7 = sq_GetCNRDObjectToCollisionObject(CQgwYXWmefb7);
				if(CQgwYXWmefb7)
					CNSquirrelAppendage.sq_RemoveAppendage(CQgwYXWmefb7, "character/atswordman/3_demonslayer/ultimateblade/ap_ultimateblade.nut");
			}
			if(!CQdzUOVOmpuG.isMyControlObject()) break;
			CQdzUOVOmpuG.sq_StartWrite();
			CQdzUOVOmpuG.sq_WriteDword(SKILL_ULTIMATEBLADE);
			CQdzUOVOmpuG.sq_WriteDword(148);																				
			CQdzUOVOmpuG.sq_WriteDword(CQdzUOVOmpuG.sq_GetBonusRateWithPassive(SKILL_ULTIMATEBLADE, STATE_ULTIMATEBLADE, 4,1.0));	
			CQdzUOVOmpuG.sq_WriteDword(285);																	
			CQdzUOVOmpuG.sq_WriteDword(CQdzUOVOmpuG.sq_GetIntData(SKILL_ULTIMATEBLADE, 0));							
			CQdzUOVOmpuG.sq_SendCreatePassiveObjectPacket(24381, 0, 228, 0, 0);
			break;	
		}
		break;
	}
	return true;
}


function ChangQingATSwordmanFun1UltimateBlade(CQoxVdl32tVBZD, CQ2crb3GvVe)
{
	local CQmfCppiOx5sX = sq_GetCustomAttackInfo(CQoxVdl32tVBZD, CQ2crb3GvVe.readDword());
	sq_SetCurrentAttackBonusRate(CQmfCppiOx5sX, CQ2crb3GvVe.readDword());
	sq_SetCurrentAttackInfo(CQoxVdl32tVBZD, CQmfCppiOx5sX);
	setCurrentAnimationFromCutomIndex(CQoxVdl32tVBZD, CQ2crb3GvVe.readDword());
	changQingATSwordmanMyAnimationS(CQoxVdl32tVBZD, CQ2crb3GvVe.readDword()*0.01);
}


function ChangQingATSwordmanFun3UltimateBlade(CQJ1rKbgjr)
{
	if(CQJ1rKbgjr.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQJ1rKbgjr);
}
