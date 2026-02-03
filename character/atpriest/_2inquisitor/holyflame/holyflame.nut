
function checkExecutableSkill_HolyFlame(CQrfvH2kpC)
{
	if (!CQrfvH2kpC) return false;
	local CQC1B5DKN = CQrfvH2kpC.sq_IsUseSkill(SKILL_HOLYFLAME);
	
	if (CQC1B5DKN)
	{
		if(CQrfvH2kpC.getMyPassiveObjectCount(26464) < 1)
			CQrfvH2kpC.sq_SendCreatePassiveObjectPacket(26464, 0, 0, 0, 0);
		CQrfvH2kpC.sq_IntVectClear();
		CQrfvH2kpC.sq_IntVectPush(CQrfvH2kpC.getState() == 14 ? 1:0);
		CQrfvH2kpC.sq_AddSetStatePacket(STATE_HOLYFLAME, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_HolyFlame(CQc2tzWExIJ)
{
	if (!CQc2tzWExIJ) return false;
	return true;
}

function onEndCurrentAni_HolyFlame(CQAK9tlU)
{
	if(!CQAK9tlU) return;
	if(!CQAK9tlU.isMyControlObject()) return;
	CQAK9tlU.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_HolyFlame(CQdIPF32RT, CQyWz2oGWaWw, CQNvOTbu4)
{
	if(!CQdIPF32RT) return;
	if(CQyWz2oGWaWw != SKILL_HOLYFLAME) return;
	local CQbgze9RnUE = CQNvOTbu4.readDword();
	
}

function onKeyFrameFlag_HolyFlame(CQF3ZAZN, CQgLwMEAk1)
{
	if (!CQF3ZAZN) return false;
	local CQoO4hnYibcS = sq_GetSkillLevel(CQF3ZAZN, SKILL_HOLYFLAME);
	local CQ2tEQd98 = CQF3ZAZN.getSkillSubState();
	switch(CQgLwMEAk1)
	{
	case 401:	
	case 405:
		local CQmbjOPXQBq = CQF3ZAZN.sq_GetIntData(SKILL_HOLYFLAME, 0);
		if(sq_GetSkillLevel(CQF3ZAZN, SKILL_BRANDOFHERESY) > 0)
			CQmbjOPXQBq += sq_GetLevelData(CQF3ZAZN, SKILL_BRANDOFHERESY, 0, sq_GetSkillLevel(CQF3ZAZN, SKILL_BRANDOFHERESY));
		
		local CQJhHVwr = CNSquirrelAppendage.sq_AppendAppendage(CQF3ZAZN, CQF3ZAZN, SKILL_HOLYFLAME, false, "character/atpriest/_2inquisitor/holyflame/ap_holyflame.nut" , false);
		CQJhHVwr.setEnableIsBuff(true);
		CNSquirrelAppendage.sq_Append(CQJhHVwr, CQF3ZAZN, CQF3ZAZN, true);
		CQF3ZAZN.getVar("HolyFlameCount").setInt(0, CQmbjOPXQBq);
		
		if(CQF3ZAZN.isMyControlObject())
		{
			sq_SetMyShake(CQF3ZAZN, 2, 100);
			
			CQF3ZAZN.sq_AddSkillLoad(SKILL_HOLYFLAME, 110, CQmbjOPXQBq, 1000);
		}
		if(CQ2tEQd98 != 10) break;
		sq_AddDrawOnlyAniFromParent(CQF3ZAZN, "character/priest/effect/animation/atjudgmentblow/atjudgmentblow_att2_02.ani", 0 ,0 ,0);
		sq_CreateDrawOnlyObject(CQF3ZAZN, "character/priest/effect/animation/atjudgmentblow/atjudgmentblow_stone_6.ani", 1, true);
		sq_CreateDrawOnlyObject(CQF3ZAZN, "passiveobject/changqing_751675335_new/atpriest/animation/atjudgmentblow/atjudgmentblow_att1_12.ani", 2, true);
		return true;
	case 407:
		CQF3ZAZN.sq_StopMove();
		local CQk4hRjzcP = "passiveobject/changqing_751675335_new/atpriest/animation/atholyflame/holyflame_beffect2_bdodge2.ani";
		sq_AddDrawOnlyAniFromParent(CQF3ZAZN, CQk4hRjzcP, 0 ,0 ,0);
		return true;
	}
	return true;
}

function onProcCon_HolyFlame(CQaXGmM6s794)
{
	if(!CQaXGmM6s794) return;
	local CQ5AnaSs2 = CQaXGmM6s794.getSkillSubState();
	if(sq_GetSkillLevel(CQaXGmM6s794, SKILL_MALLEUSMALEFICARUM) < 1) return;
	local CQwuMXrQtIk = sq_GetSkill(CQaXGmM6s794, SKILL_ESSENCEOFPHLEGE);
	if(CQwuMXrQtIk && !CQwuMXrQtIk.isInCoolTime())
	{
		CQaXGmM6s794.setSkillCommandEnable(SKILL_ESSENCEOFPHLEGE, true);
		if(CQaXGmM6s794.sq_IsEnterSkill(SKILL_ESSENCEOFPHLEGE) != -1)
		{
			local CQZUu965 = CQaXGmM6s794.sq_IsUseSkill(SKILL_ESSENCEOFPHLEGE);
			if(CQZUu965)
			{
				CQaXGmM6s794.sq_IntVectClear();
				CQaXGmM6s794.sq_IntVectPush((sq_GetSkillLevel(CQaXGmM6s794, SKILL_POURESSENCE) > 0 && CQaXGmM6s794.sq_GetInputDirection(0) == CQaXGmM6s794.getDirection()) ? 2:0);
				CQaXGmM6s794.sq_AddSetStatePacket(STATE_ESSENCEOFPHLEGE, STATE_PRIORITY_IGNORE_FORCE, true);
			}
		}
	}
}

function onAttack_HolyFlame(CQzkdbJJUT, CQWTApipA, CQV7cKYj63e, CQYVA771)
{
	if(!CQzkdbJJUT || CQYVA771)	return false;
	if(!IsOnHolyFlame(CQzkdbJJUT)) 	return false;
	local CQSDcYKFBo = CQzkdbJJUT.sq_GetBonusRateWithPassive(SKILL_HOLYFLAME, STATE_HOLYFLAME, 1,1.0);
	Attack_HolyFlameAdd(CQzkdbJJUT, CQWTApipA, CQV7cKYj63e, CQYVA771, CQSDcYKFBo);
	return true;
}



function po_setCustomData_HolyFlame(CQfoXumnzMRB, CQuqeHRRH)
{
	local CQMl65BBfSz = CQuqeHRRH.readDword();
	local CQn8szOy = CQuqeHRRH.readDword();
	local CQGBTtQY3c = 1;
	if(CQMl65BBfSz == 8)
	{
		setCurrentAnimationFromCutomIndex(CQfoXumnzMRB,38 + CQn8szOy);
		CQGBTtQY3c = 28 + CQn8szOy;
	}
	else if(CQMl65BBfSz == 7)
	{
		setCurrentAnimationFromCutomIndex(CQfoXumnzMRB, 42);
		CQGBTtQY3c = 32;
	}
	else if(CQMl65BBfSz == 15)
	{
		setCurrentAnimationFromCutomIndex(CQfoXumnzMRB, 41);
		CQGBTtQY3c = 31;
	}
	else if(CQMl65BBfSz == STATE_RISINGSLASH)	
	{
		setCurrentAnimationFromCutomIndex(CQfoXumnzMRB, 55);
		CQGBTtQY3c = 31;
	}
	
	local CQhGJDh8bPMk = sq_GetCustomAttackInfo(CQfoXumnzMRB, CQGBTtQY3c);
	CQhGJDh8bPMk.setElement(ENUM_ELEMENT_FIRE);
	sq_SetCurrentAttackBonusRate(CQhGJDh8bPMk, CQuqeHRRH.readDword());
    sq_SetCurrentAttackInfo(CQfoXumnzMRB, CQhGJDh8bPMk);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYFLAME, po_setCustomData_HolyFlame);


function po_onEndCurrentAni_HolyFlame(CQoEk2FPX)
{
    if(CQoEk2FPX.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQoEk2FPX);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYFLAME, po_onEndCurrentAni_HolyFlame);


function po_onAttack_HolyFlame(CQ2wJTtrjz, CQmxmez7ussH, CQJd1A4Z7, CQkMiMGsqqF)
{
	if(!CQ2wJTtrjz || CQkMiMGsqqF)	return false;
	
	local CQaHRhyT = CQ2wJTtrjz.getTopCharacter();
	if(CQaHRhyT)
		Attack_HolyFlameAdd(CQaHRhyT, CQmxmez7ussH, null, CQkMiMGsqqF, 150);
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYFLAME, po_onAttack_HolyFlame);

