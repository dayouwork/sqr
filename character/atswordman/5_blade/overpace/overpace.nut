
function checkExecutableSkill_Overpace(CQ89RI8DTFQ)
{
	if (!CQ89RI8DTFQ) return false;
	local CQWNDVZyFf39x = CQ89RI8DTFQ.sq_IsUseSkill(SKILL_OVERPACE);
	
	if (CQWNDVZyFf39x)
	{
		CQ89RI8DTFQ.getVar("deepDuskUse").setBool(0, false);
		CQ89RI8DTFQ.sq_IntVectClear();
		CQ89RI8DTFQ.sq_IntVectPush(0);
		CQ89RI8DTFQ.sq_AddSetStatePacket(STATE_OVERPACE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Overpace(CQVGYfEf9t)
{
	if (!CQVGYfEf9t) return false;
	return true;
}

function onSetState_Overpace(CQfEVUnBaVdK, CQuwWadP19O, CQMx8ZXcYrlAY, CQndI9w8LZ)
{
	if(!CQfEVUnBaVdK) return;
	local CQGM7bjOhlnQ = CQfEVUnBaVdK.sq_GetVectorData(CQMx8ZXcYrlAY, 0);
	CQfEVUnBaVdK.setSkillSubState(CQGM7bjOhlnQ);
	local CQhHIoMeywBxzf = sq_GetSkillLevel(CQfEVUnBaVdK, SKILL_OVERPACE);

	CQfEVUnBaVdK.sq_StopMove();
	switch(CQGM7bjOhlnQ)
	{
	case 0:
		CQfEVUnBaVdK.getVar("extraRate").setFloat(0, 0.0);
		CQfEVUnBaVdK.sq_PlaySound("OVERPACE_CAST");
		CQfEVUnBaVdK.sq_SetCurrentAnimation(ATSWORDMAN_ANI_OVERPACEATTACK1_BODY);
		CQfEVUnBaVdK.getVar("licenseInfo").clear_vector();
		CQfEVUnBaVdK.getVar("licenseInfo").push_vector(CQfEVUnBaVdK.sq_GetBonusRateWithPassive(SKILL_OVERPACE, STATE_OVERPACE, 0,1.0));
		CQfEVUnBaVdK.getVar("licenseInfo").push_vector(CQfEVUnBaVdK.sq_GetBonusRateWithPassive(SKILL_OVERPACE, STATE_OVERPACE, 1,1.0)*CQfEVUnBaVdK.sq_GetIntData(SKILL_OVERPACE, 2));
		CQfEVUnBaVdK.getVar("licenseInfo").push_vector(CQfEVUnBaVdK.sq_GetBonusRateWithPassive(SKILL_OVERPACE, STATE_OVERPACE, 2,1.0));
		Body5Blade(CQfEVUnBaVdK, "OVERPACEATTACK1_BODY");
		changQingSetAnimationATSwordman(CQfEVUnBaVdK, "extraRate");
		
		CQfEVUnBaVdK.getVar("overpaceBool").setBool(0, false);
		CQfEVUnBaVdK.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_OVERPACEATTACK1);
		CQfEVUnBaVdK.sq_SetCurrentAttackBonusRate(CQfEVUnBaVdK.sq_GetBonusRateWithPassive(SKILL_OVERPACE, STATE_OVERPACE, 0,1.0));
		break;
	case 1:
		CQfEVUnBaVdK.sq_SetCurrentAnimation(ATSWORDMAN_ANI_OVERPACEATTACK2_BODY);
		Body5Blade(CQfEVUnBaVdK, "OVERPACEATTACK2_BODY");
		changQingSetAnimationATSwordman(CQfEVUnBaVdK, "extraRate");
		CQfEVUnBaVdK.setShowEquipmentLayer(10, false);
		
		CQfEVUnBaVdK.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_OVERPACEATTACK2);
		CQfEVUnBaVdK.sq_SetCurrentAttackBonusRate(CQfEVUnBaVdK.sq_GetBonusRateWithPassive(SKILL_OVERPACE, STATE_OVERPACE, 1,1.0));
		CQfEVUnBaVdK.getVar("overPaceDamager").clear_obj_vector();
		break;
	case 2:
		CQfEVUnBaVdK.sq_PlaySound("OVERPACE_EXP_02");
		CQfEVUnBaVdK.sq_SetCurrentAnimation(ATSWORDMAN_ANI_OVERPACEATTACK3_BODY);
		Body5Blade(CQfEVUnBaVdK, "OVERPACEATTACK3_BODY");
		changQingSetAnimationATSwordman(CQfEVUnBaVdK, "extraRate");
		
		
		changQingSetFloatSizeATSwordman(sq_CreateDrawOnlyObject(CQfEVUnBaVdK, "character/swordman/effect/animation/atoverpace/attack3/attackbottom_00.ani", 2, true), CQfEVUnBaVdK.getVar("aniSpeedRate").getFloat(0));
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQfEVUnBaVdK, "character/swordman/effect/animation/atoverpace/attack3/attackhitfront_00.ani", 0, 0, 0), CQfEVUnBaVdK.getVar("aniSpeedRate").getFloat(0));
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQfEVUnBaVdK, "character/swordman/effect/animation/atoverpace/attack3/overpaceattack3_02.ani", 0, 0, 0), CQfEVUnBaVdK.getVar("aniSpeedRate").getFloat(0));
		for(local CQpalKAl5Kr = 0; CQpalKAl5Kr < CQfEVUnBaVdK.getVar("overPaceDamager").get_obj_vector_size(); CQpalKAl5Kr++)
		{
			local CQ3eL7rLUk639 = CQfEVUnBaVdK.getVar("overPaceDamager").get_obj_vector(CQpalKAl5Kr);
			CQ3eL7rLUk639 = sq_GetCNRDObjectToCollisionObject(CQ3eL7rLUk639);
			if(!CQ3eL7rLUk639) continue;
			CNSquirrelAppendage.sq_RemoveAppendage(CQ3eL7rLUk639, "character/atswordman/5_blade/overpace/ap_overpace.nut");
		}
		if(!CQfEVUnBaVdK.isMyControlObject()) break;
		sq_flashScreen(CQfEVUnBaVdK,0, 400, 150, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		sq_SetMyShake(CQfEVUnBaVdK, 10, 200);
		CQfEVUnBaVdK.sq_StartWrite();
		CQfEVUnBaVdK.sq_WriteDword(SKILL_OVERPACE);
		CQfEVUnBaVdK.sq_WriteDword(CQfEVUnBaVdK.sq_GetBonusRateWithPassive(SKILL_OVERPACE, STATE_OVERPACE, 2,1.0));	
		CQfEVUnBaVdK.sq_WriteDword(CQfEVUnBaVdK.sq_GetIntData(SKILL_OVERPACE, 1));									
		CQfEVUnBaVdK.sq_WriteFloat(CQfEVUnBaVdK.getVar("aniSpeedRate").getFloat(0));
		CQfEVUnBaVdK.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		break;
	}
}

function onAttack_Overpace(CQqYqcTaSp, CQKR3uJqlHgA, CQTgpGi3pgSo5d, CQs3h4YHdic)
{
	if(!CQqYqcTaSp || CQs3h4YHdic)	return false;
	CQqYqcTaSp.getVar("licenseInfo").set_vector(CQqYqcTaSp.getSkillSubState(), 0);
	CQqYqcTaSp.getVar("overpaceBool").setBool(0, true);
	
	if(CQqYqcTaSp.getSkillSubState() == 1)
	{
		if(sq_IsHoldable(CQqYqcTaSp,CQKR3uJqlHgA))
		{
			local CQ6Lpz7oeFZx6 = CNSquirrelAppendage.sq_AppendAppendage(CQKR3uJqlHgA, CQqYqcTaSp, SKILL_OVERPACE, false, "character/atswordman/5_blade/overpace/ap_overpace.nut", true);
			if(CQ6Lpz7oeFZx6)
			{
				sq_HoldAndDelayDie(CQKR3uJqlHgA, CQqYqcTaSp, true, true, true, 0, 0, ENUM_DIRECTION_NEUTRAL, CQ6Lpz7oeFZx6);
				CQ6Lpz7oeFZx6.getAppendageInfo().setValidTime(CQqYqcTaSp.sq_GetIntData(SKILL_OVERPACE, 11));
				if(!CQqYqcTaSp.getVar("overPaceDamager").is_obj_vector(CQKR3uJqlHgA))
					CQqYqcTaSp.getVar("overPaceDamager").push_obj_vector(CQKR3uJqlHgA);
			}
		}
	}
	return true;
}

function onEndState_Overpace(CQeOgWKhJf, CQXtFDoMvt13)
{
	if(!CQeOgWKhJf) return;
	if(CQXtFDoMvt13 != STATE_OVERPACE)
		CQeOgWKhJf.setShowEquipmentLayer(10, true);
	
	if(!FORCEUSESKILLINFO_LICENSESTATE.rawin(CQXtFDoMvt13))
		CQeOgWKhJf.getVar("licenseInfo").clear_vector();
}

function onEndCurrentAni_Overpace(CQxbb2RDOVyZ2V)
{
	if(!CQxbb2RDOVyZ2V) return;
	if(!CQxbb2RDOVyZ2V.isMyControlObject()) return;
	local CQPhNkVb499 = CQxbb2RDOVyZ2V.getSkillSubState();
	switch(CQPhNkVb499)
	{
	case 2:
		CQxbb2RDOVyZ2V.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQxbb2RDOVyZ2V.sq_IntVectClear();
		CQxbb2RDOVyZ2V.sq_IntVectPush(CQPhNkVb499 + 1);
		CQxbb2RDOVyZ2V.sq_AddSetStatePacket(STATE_OVERPACE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_Overpace(CQ94yeOdurIFK, CQtZ9PQSXZ)
{
	if (!CQ94yeOdurIFK) return false;
	local CQBPPNhtmlGr = sq_GetSkillLevel(CQ94yeOdurIFK, SKILL_OVERPACE);
	local CQRy9hNxDwb = CQ94yeOdurIFK.getSkillSubState();
	switch(CQRy9hNxDwb)
	{
	case 0:
		if(CQtZ9PQSXZ == 401)
		{
			
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQ94yeOdurIFK, "character/swordman/effect/animation/atoverpace/attack1/attackhitfront_05.ani", 0, 0, 0), CQ94yeOdurIFK.getVar("aniSpeedRate").getFloat(0));
			sq_AddDrawOnlyAniFromParent(CQ94yeOdurIFK, "character/swordman/effect/animation/atoverpace/attack1/attacksmoke_00.ani", 0, 0, 0);
		}
		else if(CQtZ9PQSXZ == 402)
		{
			
			if(!CQ94yeOdurIFK.isMyControlObject()) break;
			sq_SetMyShake(CQ94yeOdurIFK, 10, 100);
		}
		break;
	case 1:
		if(CQtZ9PQSXZ == 401)
		{
			local CQinPqtC8KVhZ = CQ94yeOdurIFK.sq_GetIntData(SKILL_OVERPACE, 2);
			CQ94yeOdurIFK.setTimeEvent(0, CQ94yeOdurIFK.getCurrentAnimation().getDelaySum(1, 8)/CQinPqtC8KVhZ, CQinPqtC8KVhZ, false);
			CQ94yeOdurIFK.sq_PlaySound("OVERPACE_HOOK");
			
			changQingSetFloatSizeATSwordman(sq_CreateDrawOnlyObject(CQ94yeOdurIFK, "character/swordman/effect/animation/atoverpace/attack2/attackbottom_00.ani", 2, true), CQ94yeOdurIFK.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_CreateDrawOnlyObject(CQ94yeOdurIFK, "character/swordman/effect/animation/atoverpace/attack2/overpaceattack2_02.ani", 2, true), CQ94yeOdurIFK.getVar("aniSpeedRate").getFloat(0));
			if(!CQ94yeOdurIFK.isMyControlObject()) break;
			sq_SetMyShake(CQ94yeOdurIFK, 3, 300);
		}
		else if(CQtZ9PQSXZ == 404)
		{
			
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQ94yeOdurIFK, "character/swordman/effect/animation/atoverpace/attack2/attackstone_02.ani", -40, 0, 0), CQ94yeOdurIFK.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQ94yeOdurIFK, "character/swordman/effect/animation/atoverpace/attack2/attackbottomstoneback.ani", 0, -1, 0), CQ94yeOdurIFK.getVar("aniSpeedRate").getFloat(0));
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQ94yeOdurIFK, "character/swordman/effect/animation/atoverpace/attack2/attackbottomstonefront.ani", 0, 1, 0), CQ94yeOdurIFK.getVar("aniSpeedRate").getFloat(0));
		}
		else if(CQtZ9PQSXZ == 412)
		{
			if(!CQ94yeOdurIFK.isMyControlObject()) break;
			sq_flashScreen(CQ94yeOdurIFK,40, 40, 0, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		}
		break; 
	}
	return true;
}

function onTimeEvent_Overpace(CQ1kzIzOEj, CQU6ZV4eMp4V, CQHCwfG6cHoFHR)
{
	if(!CQ1kzIzOEj) return false;
	CQ1kzIzOEj.resetHitObjectList();
	if(!CQ1kzIzOEj) return false;
}



function ChangQingATSwordmanFun1Overpace(CQjS5UyLKgR, CQEiaaxaguAra)
{
	local CQ4mjZXktN = sq_GetCustomAttackInfo(CQjS5UyLKgR, 197);
	sq_SetCurrentAttackBonusRate(CQ4mjZXktN, CQEiaaxaguAra.readDword());
	sq_SetCurrentAttackInfo(CQjS5UyLKgR, CQ4mjZXktN);
	
	setCurrentAnimationFromCutomIndex(CQjS5UyLKgR, 373);
	changQingATSwordmanMyAnimationS(CQjS5UyLKgR, CQEiaaxaguAra.readDword()*0.01);
	changQingSetFloatSizeATSwordman(CQjS5UyLKgR, CQEiaaxaguAra.readFloat());
	
}


function ChangQingATSwordmanFun3Overpace(CQQqE9a35fKj)
{
	if(CQQqE9a35fKj.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQQqE9a35fKj);
}
