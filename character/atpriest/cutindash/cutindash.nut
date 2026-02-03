
function checkExecutableSkill_CutInDash(CQrmorWzIlfm)
{
	if (!CQrmorWzIlfm) return false;
	local CQCTgAlZ3 = CQrmorWzIlfm.sq_IsUseSkill(SKILL_CUTINDASH);
	
	if (CQCTgAlZ3)
	{
		CQrmorWzIlfm.sq_IntVectClear();
		CQrmorWzIlfm.sq_IntVectPush(0);
		CQrmorWzIlfm.sq_AddSetStatePacket(STATE_CUTINDASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_CutInDash(CQd7DM3s)
{
	if (!CQd7DM3s) return false;
	if(sq_getGrowType(CQd7DM3s) == 3)	
		return false;
	return true;
}

function onSetState_CutInDash(CQyBRjFQXm, CQNFDQt5kpUK, CQbpvO9JD, CQFQBVZq8nW)
{
	if(!CQyBRjFQXm) return;
	local CQgzWREj = CQyBRjFQXm.sq_GetVectorData(CQbpvO9JD, 0);
	CQyBRjFQXm.setSkillSubState(CQgzWREj);
	local CQo98mn1NN = sq_GetSkillLevel(CQyBRjFQXm, SKILL_CUTINDASH);
	CQyBRjFQXm.getVar("CutInDashCount").setInt(0, CQyBRjFQXm.getVar("CutInDashCount").getInt(0) - 1);			
	switch(CQgzWREj)
	{
	case 0:	
		CQyBRjFQXm.sq_StopMove();
		local CQ2NOadoxYhc = sq_GetLevelData(CQyBRjFQXm, SKILL_CUTINDASH, 0, CQo98mn1NN);	
		local CQmG8XXnJ = sq_getGrowType(CQyBRjFQXm) == 4 ? sq_GetLevelData(CQyBRjFQXm, SKILL_CUTINDASH, 1, CQo98mn1NN):0;
		
		CQyBRjFQXm.getVar("CutInDashCount").setInt(0, CQ2NOadoxYhc + CQmG8XXnJ - 1);			
		CQyBRjFQXm.getVar("CutInDashCount").setInt(1, -1);			
		
		if(IsOnDepravitySevenSins(CQyBRjFQXm))
			CQyBRjFQXm.setCurrentAnimation(CQyBRjFQXm.getVar().GetAnimationMap("atcutindash_front_dash_demonization", "character/priest/atanimation/atcutindash_front_dash_demonization.ani"))
		else
			CQyBRjFQXm.sq_SetCurrentAnimation(ANI_ATPRIEST_ATCUTINDASH_FRONT_REDASH_BODY);
		
		if(IsOnHolyFlame(CQyBRjFQXm))
			CQyBRjFQXm.sq_AddStateLayerAnimation(4,CQyBRjFQXm.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/atcutindash_front_redash_body.ani"), 0, 0);
		
		CQyBRjFQXm.getVar("CutInDashPos").clear_vector();
		CQyBRjFQXm.getVar("CutInDashPos").push_vector(CQyBRjFQXm.getXPos());
		CQyBRjFQXm.getVar("CutInDashPos").push_vector(sq_GetDistancePos(CQyBRjFQXm.getXPos(), CQyBRjFQXm.getDirection(), 200));
		break;
	case 1:	
		if(IsOnDepravitySevenSins(CQyBRjFQXm))
			CQyBRjFQXm.setCurrentAnimation(CQyBRjFQXm.getVar().GetAnimationMap("atcutindash_front_dash_demonization2", "character/priest/atanimation/atcutindash_front_dash_demonization.ani"))
		else
			CQyBRjFQXm.sq_SetCurrentAnimation(ANI_ATPRIEST_ATCUTINDASH_FRONT_DASH_BODY);
		
		if(IsOnHolyFlame(CQyBRjFQXm))
			CQyBRjFQXm.sq_AddStateLayerAnimation(4,CQyBRjFQXm.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/atcutindash_front_dash_body.ani"), 0, 0);
		
		CQyBRjFQXm.getVar("CutInDashPos").clear_vector();
		CQyBRjFQXm.getVar("CutInDashPos").push_vector(CQyBRjFQXm.getXPos());
		CQyBRjFQXm.getVar("CutInDashPos").push_vector(sq_GetDistancePos(CQyBRjFQXm.getXPos(), CQyBRjFQXm.getDirection(), 200));
		break;
	case 2:	
		if(IsOnDepravitySevenSins(CQyBRjFQXm))
			CQyBRjFQXm.setCurrentAnimation(CQyBRjFQXm.getVar().GetAnimationMap("atcutindash_back_dash_demonization", "character/priest/atanimation/atcutindash_back_dash_demonization.ani"))
		else
			CQyBRjFQXm.sq_SetCurrentAnimation(ANI_ATPRIEST_ATCUTINDASH_BACK_DASH_BODY);
		
		if(IsOnHolyFlame(CQyBRjFQXm))
			CQyBRjFQXm.sq_AddStateLayerAnimation(4,CQyBRjFQXm.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/atcutindash_back_dash_body.ani"), 0, 0);
		
		CQyBRjFQXm.getVar("CutInDashPos").clear_vector();
		CQyBRjFQXm.getVar("CutInDashPos").push_vector(CQyBRjFQXm.getXPos());
		CQyBRjFQXm.getVar("CutInDashPos").push_vector(sq_GetDistancePos(CQyBRjFQXm.getXPos(), CQyBRjFQXm.getDirection(), -200));
		break;
	case 3:	
		if(IsOnDepravitySevenSins(CQyBRjFQXm))
			CQyBRjFQXm.setCurrentAnimation(CQyBRjFQXm.getVar().GetAnimationMap("atcutindash_att_demonization_front", "character/priest/atanimation/atcutindash_att_demonization_front.ani"));
		else
			CQyBRjFQXm.sq_SetCurrentAnimation(ANI_ATPRIEST_ATCUTINDASH_ATT_BODY);
		
		if(IsOnHolyFlame(CQyBRjFQXm))
			CQyBRjFQXm.sq_AddStateLayerAnimation(4,CQyBRjFQXm.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/atcutindash_att_body.ani"), 0, 0);
		
		CQyBRjFQXm.sq_SetCurrentAttackInfo(ATK_ATPRIEST_CUTINDASH_ATTACK);
		local CQJEOdwfRVc = CQyBRjFQXm.sq_GetBonusRateWithPassive(SKILL_CUTINDASH, STATE_CUTINDASH, 2,1.0);
		CQyBRjFQXm.sq_SetCurrentAttackBonusRate(CQJEOdwfRVc);
		break;
	}
	CQyBRjFQXm.sq_SetApplyConversionSkill();	
	CQyBRjFQXm.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.2, 1.2);
}

function onEndCurrentAni_CutInDash(CQkwlbjD)
{
	if(!CQkwlbjD) return;
	if(!CQkwlbjD.isMyControlObject()) return;
	CQkwlbjD.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onProc_CutInDash(CQaxLpMy4O)
{
	if(!CQaxLpMy4O) return;
	local CQ5cQLAYn62o = CQaxLpMy4O.getSkillSubState();
	switch(CQ5cQLAYn62o)
	{
	case 0:
	case 1:
	case 2:
		local CQwf47rVA = sq_GetCurrentAnimation(CQaxLpMy4O);
		local CQZ1EWTPTa9 = CQwf47rVA.getDelaySum(false);
		local CQzKhSJr = CQaxLpMy4O.sq_GetStateTimer();
		local CQOIp1i79m = sq_GetUniformVelocity(CQaxLpMy4O.getVar("CutInDashPos").get_vector(0), 
		CQaxLpMy4O.getVar("CutInDashPos").get_vector(1), CQzKhSJr, CQZ1EWTPTa9);
		if(CQaxLpMy4O.isMovablePos(CQOIp1i79m, CQaxLpMy4O.getYPos()))
			sq_setCurrentAxisPos(CQaxLpMy4O, 0, CQOIp1i79m);
		break;
	}
}

function onChangeSkillEffect_CutInDash(CQ8WhkYZwpHX, CQWvGw7eG, CQSgbPKTcnV)
{
	if(!CQ8WhkYZwpHX) return;
	if(CQWvGw7eG != SKILL_CUTINDASH) return;
	local CQf3NNo4sD = CQSgbPKTcnV.readDword();
	local CQuLygRa2N5r = CQSgbPKTcnV.readDword();

	local CQMOdqVmt = sq_GetObject(CQ8WhkYZwpHX, 61440, CQf3NNo4sD);
	CQMOdqVmt = sq_GetCNRDObjectToCollisionObject(CQMOdqVmt);
	if(!CQMOdqVmt) return;
	CQMOdqVmt.getVar("skill").push_vector(CQWvGw7eG);

	local CQntAIOhZAR = sq_GetCurrentAttackInfo(CQMOdqVmt);
	sq_SetCurrentAttackBonusRate(CQntAIOhZAR, CQuLygRa2N5r);
	sq_SetCurrentAttackInfo(CQMOdqVmt, CQntAIOhZAR);
	
	sq_SetVelocity(CQMOdqVmt, 0, CQ8WhkYZwpHX.getDirection() == 1 ? 1000.0:-1000.0);
	sq_SetVelocity(CQMOdqVmt, 2, -400.0);
	CQMOdqVmt.setCustomRotate(true, sq_ToRadian(-30.0));
}

function onKeyFrameFlag_CutInDash(CQGb9CQH, CQhhPfhoSx)
{
	if (!CQGb9CQH) return false;
	local CQp4xnNb7ILG = sq_GetSkillLevel(CQGb9CQH, SKILL_CUTINDASH);
	switch(CQhhPfhoSx)
	{
	case 402:
		if(CQGb9CQH.isMyControlObject())
			sq_SetMyShake(CQGb9CQH, 2, 180);
		return true;
	}
	return true;
}

function onProcCon_CutInDash(CQ3ZXEtMp)
{
	if(!CQ3ZXEtMp) return;
	local CQqPeZzDNlM = CQ3ZXEtMp.getSkillSubState();
	if(CQqPeZzDNlM == 3) return;	
	
	sq_SetKeyxEnable(CQ3ZXEtMp, E_ATTACK_COMMAND, true);
	if(sq_IsEnterCommand(CQ3ZXEtMp, E_ATTACK_COMMAND))
	{
		CQ3ZXEtMp.sq_IntVectClear();
		CQ3ZXEtMp.sq_IntVectPush(3);
		CQ3ZXEtMp.sq_AddSetStatePacket(STATE_CUTINDASH, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	sq_SetKeyxEnable(CQ3ZXEtMp, E_SKILL_COMMAND, true);
	
	if(CQ3ZXEtMp.getVar("CutInDashCount").getInt(0) == 0) return;		
	CQ3ZXEtMp.setSkillCommandEnable(SKILL_CUTINDASH, true);		
	local CQKu584t = CQ3ZXEtMp.sq_IsEnterSkill(SKILL_CUTINDASH);
	if(CQKu584t != -1 || sq_IsEnterCommand(CQ3ZXEtMp, E_SKILL_COMMAND))
		CQ3ZXEtMp.getVar("CutInDashCount").setInt(1, CQ3ZXEtMp.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQ3ZXEtMp.getDirection()) ? 2:1);				
		
	local CQkiavGdH3 = CQ3ZXEtMp.sq_GetCurrentFrameIndex(sq_GetCurrentAnimation(CQ3ZXEtMp));
	if(CQkiavGdH3 >= (CQqPeZzDNlM == 1 ? 4:5))
	{
		if(CQ3ZXEtMp.getVar("CutInDashCount").getInt(1) < 0 || 
		CQ3ZXEtMp.getVar("CutInDashCount").getInt(0) < 1)				
			return;
		CQ3ZXEtMp.sq_IntVectClear();
		CQ3ZXEtMp.sq_IntVectPush(CQ3ZXEtMp.getVar("CutInDashCount").getInt(1));
		CQ3ZXEtMp.sq_AddSetStatePacket(STATE_CUTINDASH, STATE_PRIORITY_IGNORE_FORCE, true);
	}
}



