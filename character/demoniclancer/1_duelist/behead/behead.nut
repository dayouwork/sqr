
function checkExecutableSkill_BeHead(CQ9zzVFXo)
{
	if (!CQ9zzVFXo) return false;
	local CQXUZ3MnJsb = CQ9zzVFXo.sq_IsUseSkill(SKILL_BEHEAD);
	
	if (CQXUZ3MnJsb)
	{
		CQ9zzVFXo.sq_AddSetStatePacket(STATE_BEHEAD, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_BeHead(CQAb7r5bVi)
{
	if (!CQAb7r5bVi) return false;
	return true;
}

function onSetState_BeHead(CQLWjClu, CQlvHdK, CQIgUnodH, CQ73MpvAYiv)
{
	if(!CQLWjClu) return;
	local CQrLuL8W = sq_GetSkillLevel(CQLWjClu, SKILL_BEHEAD);
	
	CQLWjClu.sq_StopMove();
	CQLWjClu.sq_SetCurrentAnimation(ANI_9_BEHEAD_BODY);
	CQLWjClu.sq_SetCurrentAttackInfo(ATK_9_BEHEAD);
	CQLWjClu.sq_SetCurrentAttackBonusRate(CQLWjClu.sq_GetBonusRateWithPassive(SKILL_BEHEAD, STATE_BEHEAD, 0,1.0));
	
	CQLWjClu.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_BeHead(CQCOf8Lxhf)
{
	if(!CQCOf8Lxhf) return;
	if(!CQCOf8Lxhf.isMyControlObject()) return;
	CQCOf8Lxhf.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_BeHead(CQctSYp, CQAbcigIX)
{
	if (!CQctSYp) return false;
	local CQdjAJBwmxf = sq_GetSkillLevel(CQctSYp, SKILL_BEHEAD);
	switch(CQAbcigIX)
	{
	case 407:
		if(CQctSYp.isMyControlObject()) sq_SetMyShake(CQctSYp, 5, 300);
		return true;
	case 405:
		CQctSYp.sq_PlaySound("DL_BEHEAD");
		return true;
	}
	return true;
}

function onProcCon_BeHead(CQy5c5O6)
{
	if(!CQy5c5O6) return;
	
	ForceUse_ImpactSmash(CQy5c5O6, SKILL_DEMONICLANCERSMASH, [10, 12], STATE_DEMONICLANCERSMASH);
	
}
