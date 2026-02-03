
function checkExecutableSkill_RisingSlash(CQdpOAamo)
{
	if (!CQdpOAamo) return false;
	local CQyQ8Mm2B1J = CQdpOAamo.sq_IsUseSkill(SKILL_RISINGSLASH);
	
	if (CQyQ8Mm2B1J)
	{
		CQdpOAamo.sq_AddSetStatePacket(STATE_RISINGSLASH, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_RisingSlash(CQNzOhRG)
{
	if (!CQNzOhRG) return false;
	return true;
}

function onSetState_RisingSlash(CQb9zQViHS, CQFMLIrRfNWW, CQR1QVTNI, CQiJ4R2S2P)
{
    if(!CQb9zQViHS) return;
    local CQ1sEUDYv7h7 = CQb9zQViHS.sq_GetVectorData(CQR1QVTNI, 0);
    CQb9zQViHS.setSkillSubState(CQ1sEUDYv7h7);
    local CQUrhaW9Z = sq_GetSkillLevel(CQb9zQViHS, SKILL_RISINGSLASH);
	
    CQb9zQViHS.sq_StopMove();
	if(sq_getGrowType(CQb9zQViHS) == 1)
	{
		CQb9zQViHS.sq_SetCurrentAnimation(ANI_6_CRUSADERISINGSLASH_BODY);
		CQb9zQViHS.sq_SetCurrentAttackInfo(ATK_ATPRIEST_RISINGSLASH);
		local CQHYpXlAjIc = CQb9zQViHS.sq_GetPowerWithPassive(SKILL_RISINGSLASH, STATE_RISINGSLASH, 1,-1, 1.0);
		CQb9zQViHS.sq_SetCurrentAttackPower(CQHYpXlAjIc);
	}
	else
	{
		local CQjRh9Kr = CQb9zQViHS.sq_GetBonusRateWithPassive(SKILL_RISINGSLASH, STATE_RISINGSLASH, 1, 1.0);
		if(IsOnDepravitySevenSins(CQb9zQViHS))
			CQb9zQViHS.setCurrentAnimation(CQb9zQViHS.getVar().GetAnimationMap("demonizationattack_basic_z_body", "character/priest/atanimation/demonizationattack_basic_z_body.ani"));
		else
			CQb9zQViHS.sq_SetCurrentAnimation(ANI_ATPRIEST_RISINGSLASH_BODY);
		
		if(IsOnHolyFlame(CQb9zQViHS))
		{
			CQb9zQViHS.sq_AddStateLayerAnimation(4,CQb9zQViHS.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/risingslash_body.ani"), 0, 0);
		
			if(CQb9zQViHS.isMyControlObject())
			{
				CQb9zQViHS.sq_StartWrite();
				CQb9zQViHS.sq_WriteDword(SKILL_HOLYFLAME);
				CQb9zQViHS.sq_WriteDword(STATE_RISINGSLASH);
				CQb9zQViHS.sq_WriteDword(0);
				CQb9zQViHS.sq_WriteDword(CQjRh9Kr);
				CQb9zQViHS.sq_SendCreatePassiveObjectPacket(24382, 0, -1, 0, 0);
			}
		}
		CQb9zQViHS.sq_SetCurrentAttackInfo(ATK_ATPRIEST_RISINGSLASH);
		CQb9zQViHS.sq_SetCurrentAttackBonusRate(CQjRh9Kr);
	}
	
	if(!IsOnDepravitySevenSins(CQb9zQViHS)) CQb9zQViHS.sq_PlaySound("PW_RISING_SLASH");
	local CQE2Gbpz7Q = CQb9zQViHS.sq_GetLevelData(SKILL_RISINGSLASH, 0, CQUrhaW9Z);
	sq_SetCurrentAttacknUpForce(sq_GetCurrentAttackInfo(CQb9zQViHS), CQE2Gbpz7Q);
	CQb9zQViHS.sq_SetStaticSpeedInfo(2, 2, 1000, 1000, 1.0, 1.0);
	
	CQb9zQViHS.sq_SetApplyConversionSkill();	
	CQb9zQViHS.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQb9zQViHS), 8);	
}

function onAttack_RisingSlash(CQ4KnobXqa2b, CQQINK9IN, CQLWy7ZQxU9, CQlvdcE5)
{
	if(!CQ4KnobXqa2b || CQlvdcE5)	return false;
	if(!IsOnHolyFlame(CQ4KnobXqa2b)) 	return false;
	local CQrgAuhKR1 = CQ4KnobXqa2b.sq_GetBonusRateWithPassive(SKILL_RISINGSLASH, STATE_RISINGSLASH, 1, 1.0);
	Attack_HolyFlameAdd(CQ4KnobXqa2b, CQQINK9IN, CQLWy7ZQxU9, CQlvdcE5, CQrgAuhKR1);		
	return true;
}

function onKeyFrameFlag_RisingSlash(CQC3dHNpW, CQcZP4Pj3Sb)
{
	if (!CQC3dHNpW) return false;
	switch(CQcZP4Pj3Sb)
	{
	case 403:
		local CQAPxzw2 = "character/priest/effect/animation/atrisingslash/risingslash_swordeffect.ani";
		local CQdyXtkFPY = "character/priest/effect/animation/atmistressattack/mistress_risingslash_02.ani";
		sq_AddDrawOnlyAniFromParent(CQC3dHNpW,(sq_GetSkillLevel(CQC3dHNpW, SKILL_BODYPRESSEDSIN) > 0 && !IsOnDepravitySevenSins(CQC3dHNpW)) ? CQdyXtkFPY:CQAPxzw2, 0 , -1, 0);
		return true;
	case 404:
		return true;
	case 401:
		
		return true;
	}
	return true;
}

function onEndCurrentAni_RisingSlash(CQyneD1nkP5l)
{
	if(!CQyneD1nkP5l) return;
	if(!CQyneD1nkP5l.isMyControlObject()) return;
	CQyneD1nkP5l.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onProcCon_RisingSlash(CQNj62uRi)
{
	if(!CQNj62uRi) return;
	
	
}

