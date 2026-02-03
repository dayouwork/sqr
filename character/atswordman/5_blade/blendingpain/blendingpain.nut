

function checkExecutableSkill_BlendingPain(CQ49qawfPX)
{
	if (!CQ49qawfPX) return false;
	local CQQN3XjD58aY = CQ49qawfPX.sq_IsUseSkill(SKILL_BLENDINGPAIN);
	
	if (CQQN3XjD58aY)
	{
		CQ49qawfPX.getVar("deepDuskUse").setBool(0, false);
		CQ49qawfPX.sq_IntVectClear();
		CQ49qawfPX.sq_IntVectPush(0);
		CQ49qawfPX.sq_AddSetStatePacket(STATE_BLENDINGPAIN, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BlendingPain(CQLGpdGtUehgIm)
{
	if (!CQLGpdGtUehgIm) return false;
	return true;
}

function onSetState_BlendingPain(CQlEhbycVLF, CQIwFpxVTkY7O, CQCxgL5OFQXB, CQcdF7He9JQHPI)
{
	if(!CQlEhbycVLF) return;
	local CQAMbYu7wh3 = CQlEhbycVLF.sq_GetVectorData(CQCxgL5OFQXB, 0);
	CQlEhbycVLF.setSkillSubState(CQAMbYu7wh3);
	local CQdHNidL1iiWy = sq_GetSkillLevel(CQlEhbycVLF, SKILL_BLENDINGPAIN);

	CQlEhbycVLF.sq_StopMove();
	switch(CQAMbYu7wh3)
	{
	case 0:
		CQlEhbycVLF.sq_PlaySound("RG_SW_BLENDING_PAIN_01");
		CQlEhbycVLF.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLENDINGPAINATTACK01_BODY);
		Body5Blade(CQlEhbycVLF, "BLENDINGPAINATTACK01_BODY");
		CQlEhbycVLF.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_BLENDINGPAIN1);
		CQlEhbycVLF.sq_SetCurrentAttackBonusRate(CQlEhbycVLF.sq_GetBonusRateWithPassive(SKILL_BLENDINGPAIN, STATE_BLENDINGPAIN, 0,1.0));
		CQlEhbycVLF.getVar("licenseInfo").clear_vector();
		CQlEhbycVLF.getVar("licenseInfo").push_vector(CQlEhbycVLF.sq_GetBonusRateWithPassive(SKILL_BLENDINGPAIN, STATE_BLENDINGPAIN, 0,1.0));
		CQlEhbycVLF.getVar("licenseInfo").push_vector(CQlEhbycVLF.sq_GetBonusRateWithPassive(SKILL_BLENDINGPAIN, STATE_BLENDINGPAIN, 1,1.0));
		CQlEhbycVLF.getVar("licenseInfo").push_vector(CQlEhbycVLF.sq_GetBonusRateWithPassive(SKILL_BLENDINGPAIN, STATE_BLENDINGPAIN, 2,1.0)*CQlEhbycVLF.sq_GetIntData(SKILL_BLENDINGPAIN, 1));
		break;
	case 1:
		CQlEhbycVLF.sq_PlaySound("BLENDING_PAIN_DOWNCUT_BLADE");
		CQlEhbycVLF.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLENDINGPAINATTACK02_BODY);
		Body5Blade(CQlEhbycVLF, "BLENDINGPAINATTACK02_BODY");
		CQlEhbycVLF.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_BLENDINGPAIN2);
		CQlEhbycVLF.sq_SetCurrentAttackBonusRate(CQlEhbycVLF.sq_GetBonusRateWithPassive(SKILL_BLENDINGPAIN, STATE_BLENDINGPAIN, 1,1.0));
		if(CQlEhbycVLF.isMyControlObject())
			sq_SetMyShake(CQlEhbycVLF, 2, 300);
		break;
	case 2:	
		CQlEhbycVLF.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLENDINGPAINATTACK02READY_BODY);
		break;
	}
	CQlEhbycVLF.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_BlendingPain(CQyatHCwYG)
{
	if(!CQyatHCwYG) return;
	if(!CQyatHCwYG.isMyControlObject()) return;
	local CQNe95sTIROk = CQyatHCwYG.getSkillSubState();
	switch(CQNe95sTIROk)
	{
	case 1:
	case 2:
		CQyatHCwYG.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQyatHCwYG.sq_IntVectClear();
		CQyatHCwYG.sq_IntVectPush(CQNe95sTIROk + 1);
		CQyatHCwYG.sq_AddSetStatePacket(STATE_BLENDINGPAIN, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_BlendingPain(CQbcPzm4hyT7ee, CQFfxtREyVJ)
{
	if (!CQbcPzm4hyT7ee) return false;
	local CQg1PFVmXdnHr = sq_GetSkillLevel(CQbcPzm4hyT7ee, SKILL_BLENDINGPAIN);
	local CQoKz2rhmW = CQbcPzm4hyT7ee.getSkillSubState();
	switch(CQFfxtREyVJ)
	{
	case 401:	
		CQbcPzm4hyT7ee.getVar("licenseInfo").set_vector(2, 0);
		if(CQbcPzm4hyT7ee.isMyControlObject())
		{
			CQbcPzm4hyT7ee.sq_StartWrite();
			CQbcPzm4hyT7ee.sq_WriteDword(SKILL_BLENDINGPAIN);
			CQbcPzm4hyT7ee.sq_WriteDword(CQbcPzm4hyT7ee.sq_GetBonusRateWithPassive(SKILL_BLENDINGPAIN, STATE_BLENDINGPAIN, 2,1.0));	
			CQbcPzm4hyT7ee.sq_WriteDword(CQbcPzm4hyT7ee.sq_GetIntData(SKILL_BLENDINGPAIN, 1));										
			CQbcPzm4hyT7ee.sq_WriteDword(CQbcPzm4hyT7ee.sq_GetIntData(SKILL_BLENDINGPAIN, 0));										
			CQbcPzm4hyT7ee.sq_SendCreatePassiveObjectPacket(24381, 0, 210, 1, 0);
		}
		break;
	case 402:
		if(CQbcPzm4hyT7ee.isMyControlObject())	sq_SetMyShake(CQbcPzm4hyT7ee, 4, 150);
		break;
	}
	return true;
}

function onEndState_BlendingPain(CQ2IZTTGSXrt, CQmWwr2il86nqQ)
{
	if(!CQ2IZTTGSXrt) return;
	
	if(!FORCEUSESKILLINFO_LICENSESTATE.rawin(CQmWwr2il86nqQ))
		CQ2IZTTGSXrt.getVar("licenseInfo").clear_vector();
}

function onAttack_BlendingPain(CQJv5CDbpeE, CQkbafWNNLg8l, CQahjUzSek, CQ54HELtJQc1)
{
	if(!CQJv5CDbpeE || CQ54HELtJQc1)	return false;
	CQJv5CDbpeE.getVar("licenseInfo").set_vector(CQJv5CDbpeE.getSkillSubState(), 0);
	return true;
}

function onProcCon_BlendingPain(CQwZjZpdRJZLjm)
{
	if(!CQwZjZpdRJZLjm) return;
	local CQZPH8bCOhq = CQwZjZpdRJZLjm.getSkillSubState();
	onProcConLicense(CQwZjZpdRJZLjm);
}



function ChangQingATSwordmanFun1BlendingPain(CQzynv9W4i1uk, CQWnMoZxuG)
{
	local CQVjuJE6CR9z6O = sq_GetCustomAttackInfo(CQzynv9W4i1uk, 192);
	sq_SetCurrentAttackBonusRate(CQVjuJE6CR9z6O, CQWnMoZxuG.readDword());
	sq_SetCurrentAttackInfo(CQzynv9W4i1uk, CQVjuJE6CR9z6O);
	local CQY5f6hITyI = CQWnMoZxuG.readDword();
	local CQSXScNwDVk17 = 450.0/CQY5f6hITyI.tofloat();
	setCurrentAnimationFromCutomIndex(CQzynv9W4i1uk, 366);
	changQingATSwordmanMyAnimationS(CQzynv9W4i1uk, CQWnMoZxuG.readDword()*0.01);
	CQzynv9W4i1uk.setTimeEvent(0, CQSXScNwDVk17.tointeger(), CQY5f6hITyI, CQY5f6hITyI, true);
}


function ChangQingATSwordmanFun4BlendingPain(CQfScyAk8d, CQuiAGeKQWbP, CQNmc3kEMXVu3)
{
	CQfScyAk8d.resetHitObjectList();
	return false;	
}


function ChangQingATSwordmanFun3BlendingPain(CQbTCl1Ucl)
{
	if(CQbTCl1Ucl.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQbTCl1Ucl);
}
