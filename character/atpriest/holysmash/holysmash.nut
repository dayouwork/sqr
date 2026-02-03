
function checkExecutableSkill_HolySmash(CQ3nk4x1csTd)
{
	if (!CQ3nk4x1csTd) return false;
	local CQqjJz5F = CQ3nk4x1csTd.sq_IsUseSkill(SKILL_HOLYSMASH);
	
	if (CQqjJz5F)
	{
		CQ3nk4x1csTd.sq_AddSetStatePacket(STATE_HOLYSMASH, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_HolySmash(CQs5mWHy1knL)
{
	if (!CQs5mWHy1knL) return false;
	if(IsOnDepravitySevenSins(CQs5mWHy1knL))
		return false;
	return true;
}

function onSetState_HolySmash(CQ661DufW, CQeCi2cBL2r, CQXSRk6P, CQxiDescAo)
{
    if(!CQ661DufW) return;
    local CQPmRPm86Mgd = sq_GetSkillLevel(CQ661DufW, SKILL_HOLYSMASH);
    
	CQ661DufW.sq_StopMove();
    CQ661DufW.sq_PlaySound("R_PW_HOLYSMASH");

    CQ661DufW.sq_SetCurrentAnimation(ANI_ATPRIEST_HOLYSMASH_BODY);
    CQ661DufW.sq_SetCurrentAttackInfo(ATK_ATPRIEST_HOLYSMASH);
    if(IsOnHolyFlame(CQ661DufW))
			CQ661DufW.sq_AddStateLayerAnimation(4,CQ661DufW.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/holysmash_body.ani"), 0, 0);
	
	local CQ9TSNRXo = CQ661DufW.sq_GetPowerWithPassive(SKILL_HOLYSMASH, STATE_HOLYSMASH, 1, -1,1.0)
	CQ661DufW.sq_SetCurrentAttackPower(CQ9TSNRXo);
	
	CQ661DufW.sq_SetApplyConversionSkill();	
    CQ661DufW.sq_SetStaticSpeedInfo(2, 2, 1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_HolySmash(CQt7YhVeByx)
{
	if(!CQt7YhVeByx) return;
	if(!CQt7YhVeByx.isMyControlObject()) return;
	CQt7YhVeByx.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}
