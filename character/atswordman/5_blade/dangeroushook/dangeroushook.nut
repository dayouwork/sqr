
function checkExecutableSkill_DangerousHook(CQ4EbU7PDw7)
{
	if (!CQ4EbU7PDw7) return false;
	local CQlwNaKr8Lazh = CQ4EbU7PDw7.sq_IsUseSkill(SKILL_DANGEROUSHOOK);
	
	if (CQlwNaKr8Lazh)
	{
		CQ4EbU7PDw7.getVar("deepDuskUse").setBool(0, false);
		CQ4EbU7PDw7.sq_IntVectClear();
		CQ4EbU7PDw7.sq_IntVectPush(0);
		CQ4EbU7PDw7.sq_AddSetStatePacket(STATE_DANGEROUSHOOK, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DangerousHook(CQIxyXmzEkhd)
{
	if (!CQIxyXmzEkhd) return false;
	return true;
}

function onSetState_DangerousHook(CQ7f99RZMpF2jt, CQe1PbVsxHY, CQXJ9pIQJhXP, CQxsPKq4RiQifl)
{
	if(!CQ7f99RZMpF2jt) return;
	local CQPrx7hJOF3 = CQ7f99RZMpF2jt.sq_GetVectorData(CQXJ9pIQJhXP, 0);
	CQ7f99RZMpF2jt.setSkillSubState(CQPrx7hJOF3);
	local CQ9YZcFp4fiz1 = sq_GetSkillLevel(CQ7f99RZMpF2jt, SKILL_DANGEROUSHOOK);

	CQ7f99RZMpF2jt.sq_StopMove();
	switch(CQPrx7hJOF3)
	{
	case 0:
		CQ7f99RZMpF2jt.sq_PlaySound("R_SW_DANGEROUSHOOK");
		CQ7f99RZMpF2jt.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DANGEROUSHOOKATTACK01_BODY);
		Body5Blade(CQ7f99RZMpF2jt, "DANGEROUSHOOKATTACK01_BODY");
		CQ7f99RZMpF2jt.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_DANGEROUSSLASHATTACK);
		CQ7f99RZMpF2jt.sq_SetCurrentAttackBonusRate(CQ7f99RZMpF2jt.sq_GetBonusRateWithPassive(SKILL_DANGEROUSHOOK, STATE_DANGEROUSHOOK, 0,1.0));
		CQ7f99RZMpF2jt.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, false);
		CQ7f99RZMpF2jt.getVar("licenseInfo").clear_vector();
		CQ7f99RZMpF2jt.getVar("licenseInfo").push_vector(CQ7f99RZMpF2jt.sq_GetBonusRateWithPassive(SKILL_SLICEIMPACT, STATE_SLICEIMPACT, 0,1.0));
		CQ7f99RZMpF2jt.getVar("licenseInfo").push_vector(CQ7f99RZMpF2jt.sq_GetBonusRateWithPassive(SKILL_SLICEIMPACT, STATE_SLICEIMPACT, 1,1.0));
		break;
	case 1:
		CQ7f99RZMpF2jt.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DANGEROUSHOOKATTACK02_BODY);
		Body5Blade(CQ7f99RZMpF2jt, "DANGEROUSHOOKATTACK02_BODY");
		if(!CQ7f99RZMpF2jt.isMyControlObject()) break;
		sq_SetMyShake(CQ7f99RZMpF2jt, 4, 150);
		
		CQ7f99RZMpF2jt.sq_StartWrite();
		CQ7f99RZMpF2jt.sq_WriteDword(SKILL_DANGEROUSHOOK);
		CQ7f99RZMpF2jt.sq_WriteDword(CQ7f99RZMpF2jt.sq_GetBonusRateWithPassive(SKILL_DANGEROUSHOOK, STATE_DANGEROUSHOOK, 1,1.0));	
		CQ7f99RZMpF2jt.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		break;
	}
	CQ7f99RZMpF2jt.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndState_DangerousHook(CQtRwutjny, CQB25Hz1CVO2)
{
	if(!CQtRwutjny) return;
	local CQv3a44FT9lLV6 = CQtRwutjny.getSkillSubState();
	if(!FORCEUSESKILLINFO_LICENSESTATE.rawin(CQB25Hz1CVO2))
		CQtRwutjny.getVar("licenseInfo").clear_vector();
	if(CQB25Hz1CVO2 != STATE_DANGEROUSHOOK)
	{
		CQtRwutjny.setShowEquipmentLayer(10, true);
	}
}

function onAttack_DangerousHook(CQDLjzGnorJ, CQROEtyf9XniN, CQitjD9Dwl, CQ1bH2ZyGwrz)
{
	if(!CQDLjzGnorJ || CQ1bH2ZyGwrz)	return false;
	CQDLjzGnorJ.getVar("licenseInfo").set_vector(CQDLjzGnorJ.getSkillSubState(), 0);
	return true;
}

function onEndCurrentAni_DangerousHook(CQUhUTaccL6fX4)
{
	if(!CQUhUTaccL6fX4) return;
	if(!CQUhUTaccL6fX4.isMyControlObject()) return;
	local CQH5MeUVskE = CQUhUTaccL6fX4.getSkillSubState();
	switch(CQH5MeUVskE)
	{
	case 1:
		CQUhUTaccL6fX4.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQUhUTaccL6fX4.sq_IntVectClear();
		CQUhUTaccL6fX4.sq_IntVectPush(CQH5MeUVskE + 1);
		CQUhUTaccL6fX4.sq_AddSetStatePacket(STATE_DANGEROUSHOOK, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_DangerousHook(CQjXuAfPgpg4A, CQEAfNCetH)
{
	if (!CQjXuAfPgpg4A) return false;
	local CQ4uShe7ZhcD = sq_GetSkillLevel(CQjXuAfPgpg4A, SKILL_DANGEROUSHOOK);
	local CQlUfQkZUiZ = CQjXuAfPgpg4A.getSkillSubState();
	switch(CQEAfNCetH)
	{
	case 401:	
		sq_CreateDrawOnlyObject(CQjXuAfPgpg4A, "character/swordman/effect/animation/atdangeroushook/attacksmokeback_01.ani", ENUM_DRAWLAYER_NORMAL, true);
		break;
	case 403:	
		break;
	}
	return true;
}

function onProcCon_DangerousHook(CQIkAI1sSNqeD)
{
	if(!CQIkAI1sSNqeD) return;
	onProcConLicense(CQIkAI1sSNqeD);
	
}


function ChangQingATSwordmanFun1DangerousHook(CQ76cVST7f, CQrCCRr4pyAg)
{
	local CQCSrUTJNVx5Oz = sq_GetCustomAttackInfo(CQ76cVST7f, 188);
	sq_SetCurrentAttackBonusRate(CQCSrUTJNVx5Oz, CQrCCRr4pyAg.readDword());
	sq_SetCurrentAttackInfo(CQ76cVST7f, CQCSrUTJNVx5Oz);
	setCurrentAnimationFromCutomIndex(CQ76cVST7f, 363);
	
}


function ChangQingATSwordmanFun3DangerousHook(CQci7aKmexL)
{
	if(CQci7aKmexL.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQci7aKmexL);
}

