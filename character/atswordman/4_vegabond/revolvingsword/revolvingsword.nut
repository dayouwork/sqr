
function checkExecutableSkill_RevolvingSword(CQjsbSu1XFByr6)
{
	if (!CQjsbSu1XFByr6) return false;
	local CQQUCYccVsDyn = CQjsbSu1XFByr6.sq_IsUseSkill(SKILL_REVOLVINGSWORD);
	
	if (CQQUCYccVsDyn)
	{
		CQjsbSu1XFByr6.sq_IntVectClear();
		CQjsbSu1XFByr6.sq_IntVectPush(0);
		CQjsbSu1XFByr6.sq_AddSetStatePacket(STATE_REVOLVINGSWORD, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_RevolvingSword(CQAYwAJtbAnN)
{
	if (!CQAYwAJtbAnN) return false;
	return true;
}

function onSetState_RevolvingSword(CQ1mcwjP4WYj, CQyG5drrIjfp, CQNEanT83oAayv, CQbwjp2ZyGz)
{
	if(!CQ1mcwjP4WYj) return;
	local CQFxHLDeXRKbi = CQ1mcwjP4WYj.sq_GetVectorData(CQNEanT83oAayv, 0);
	CQ1mcwjP4WYj.setSkillSubState(CQFxHLDeXRKbi);
	local CQ2dj8WlkuUj = sq_GetSkillLevel(CQ1mcwjP4WYj, SKILL_REVOLVINGSWORD);
	
	CQ1mcwjP4WYj.sq_StopMove();
	switch(CQFxHLDeXRKbi)
	{
	case 0:
		CQ1mcwjP4WYj.getVar("extraRate").setFloat(0, CQ1mcwjP4WYj.sq_GetIntData(SKILL_REVOLVINGSWORD, 1)*0.01 - 1.0);
		CQ1mcwjP4WYj.sq_PlaySound("SW_REVOLVING_SWORD");
		CQ1mcwjP4WYj.sq_SetCurrentAnimation(ATSWORDMAN_ANI_REVOLVINGSWORDREADY);
		CQ1mcwjP4WYj.getVar("RevolvingSword").clear_vector();
		CQ1mcwjP4WYj.getVar("RevolvingSword").push_vector(CQ1mcwjP4WYj.sq_GetIntData(SKILL_REVOLVINGSWORD, 0) + (CNSquirrelAppendage.sq_IsAppendAppendage(CQ1mcwjP4WYj, "character/atswordman/4_vegabond/appendage/ap_twohandweapon.nut") ? CQ1mcwjP4WYj.sq_GetIntData(SKILL_REVOLVINGSWORD, 3):0));
		if(CQ1mcwjP4WYj.isMyControlObject())
			sq_SetMyShake(CQ1mcwjP4WYj, 1, 200);
		break;
	case 1:
		CQ1mcwjP4WYj.sq_SetCurrentAnimation(ATSWORDMAN_ANI_REVOLVINGSWORDSPIN);
		CQ1mcwjP4WYj.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_REVOLVINGSWORDMULTIHIT);
		CQ1mcwjP4WYj.sq_SetCurrentAttackBonusRate(CQ1mcwjP4WYj.sq_GetBonusRateWithPassive(SKILL_REVOLVINGSWORD, STATE_REVOLVINGSWORD, 0,1.0));
		break;
	case 2:
		CQ1mcwjP4WYj.sq_SetCurrentAnimation(ATSWORDMAN_ANI_REVOLVINGSWORDFINISH);
		CQ1mcwjP4WYj.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_REVOLVINGSWORDFINAL);
		CQ1mcwjP4WYj.sq_SetCurrentAttackBonusRate(CQ1mcwjP4WYj.sq_GetBonusRateWithPassive(SKILL_REVOLVINGSWORD, STATE_REVOLVINGSWORD, 1,1.0));
		if(CQ1mcwjP4WYj.isMyControlObject())
			sq_SetMyShake(CQ1mcwjP4WYj, 5, 200);
		break;
	}
	changQingSetAnimationATSwordman(CQ1mcwjP4WYj, "extraRate");
}

function onEndCurrentAni_RevolvingSword(CQmMHY75DBM6oG)
{
	if(!CQmMHY75DBM6oG) return;
	if(!CQmMHY75DBM6oG.isMyControlObject()) return;
	local CQJHUiLa8dt = CQmMHY75DBM6oG.getSkillSubState();
	switch(CQJHUiLa8dt)
	{
	case 2:
		CQmMHY75DBM6oG.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQmMHY75DBM6oG.sq_IntVectClear();
		CQmMHY75DBM6oG.sq_IntVectPush(CQJHUiLa8dt + 1);
		CQmMHY75DBM6oG.sq_AddSetStatePacket(STATE_REVOLVINGSWORD, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_RevolvingSword(CQksMHpqQW7Gq, CQaru5bjMC)
{
	if (!CQksMHpqQW7Gq) return false;
	local CQ5Yfx9Hc8hr = sq_GetSkillLevel(CQksMHpqQW7Gq, SKILL_REVOLVINGSWORD);
	local CQwRStZoseFbbo = CQksMHpqQW7Gq.getSkillSubState();
	switch(CQwRStZoseFbbo)
	{
	case 1:
		CQksMHpqQW7Gq.resetHitObjectList();
		local CQZ2cFQnRLY = CQksMHpqQW7Gq.getVar("RevolvingSword").get_vector(0);
		CQksMHpqQW7Gq.getVar("RevolvingSword").set_vector(0, CQZ2cFQnRLY - 1);
		if(CQZ2cFQnRLY <= 2 && CQksMHpqQW7Gq.isMyControlObject())
		{
			CQksMHpqQW7Gq.sq_IntVectClear();
			CQksMHpqQW7Gq.sq_IntVectPush(CQwRStZoseFbbo + 1);
			CQksMHpqQW7Gq.sq_AddSetStatePacket(STATE_REVOLVINGSWORD, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	}
	return true;
}

function onProcCon_RevolvingSword(CQzKA3hMWTX6n)
{
	if(!CQzKA3hMWTX6n) return;
	local CQOIcTND4Q = CQzKA3hMWTX6n.getSkillSubState();
	if(CQOIcTND4Q == 1)
	{
		sq_SetKeyxEnable(CQzKA3hMWTX6n, E_JUMP_COMMAND, true);
		if(sq_IsEnterCommand(CQzKA3hMWTX6n, E_JUMP_COMMAND))
		{
			CQzKA3hMWTX6n.sq_IntVectClear();
			CQzKA3hMWTX6n.sq_IntVectPush(CQOIcTND4Q + 1);
			CQzKA3hMWTX6n.sq_AddSetStatePacket(STATE_REVOLVINGSWORD, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	
}

