
function checkExecutableSkill_VirtuousFury(CQFQW3wSNkoF)
{
	if (!CQFQW3wSNkoF) return false;
	local CQgz8Tjte = CQFQW3wSNkoF.sq_IsUseSkill(SKILL_VIRTUOUSFURY);
	
	if (CQgz8Tjte)
	{
		CQFQW3wSNkoF.sq_IntVectClear();
		CQFQW3wSNkoF.sq_IntVectPush(IsOnHolyFlame(CQFQW3wSNkoF) ? 1:0);
		CQFQW3wSNkoF.sq_AddSetStatePacket(STATE_VIRTUOUSFURY, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_VirtuousFury(CQo9Or19JHA)
{
	if (!CQo9Or19JHA) return false;
	return true;
}

function onEndState_VirtuousFury(CQ2NlASC, CQmGIMcOIi)
{
	if(!CQ2NlASC) return;
	if(CQmGIMcOIi != STATE_VIRTUOUSFURY)
		HolyFlameEnergyUse(CQ2NlASC);
	if(!CQ2NlASC.isMyControlObject()) return;
	local CQJElj6z3Nm6 = CQ2NlASC.getVar("MflashScreen").getObject(0);
	if(!CQJElj6z3Nm6) return;
	local CQkwLQJ6y = sq_GetCNRDObjectToFlashScreen(CQJElj6z3Nm6);
	CQkwLQJ6y.fadeOut();
}

function onAttack_VirtuousFury(CQarqOiLXtt, CQ5Y3BYw, CQwRpR7kDx, CQZ2hms38rjb)
{
	if(!CQarqOiLXtt || CQZ2hms38rjb)	return false;
	if(!IsOnHolyFlame(CQarqOiLXtt)) 	return false;
	local CQzKpsmEQ = CQarqOiLXtt.getSkillSubState();
	local CQOIgXgUMlY = CQarqOiLXtt.sq_GetBonusRateWithPassive(SKILL_VIRTUOUSFURY, STATE_VIRTUOUSFURY, 0,1.0);
	Attack_HolyFlameAdd(CQarqOiLXtt, CQ5Y3BYw, CQwRpR7kDx, CQZ2hms38rjb, CQOIgXgUMlY);		
	return true;
}

function onEndCurrentAni_VirtuousFury(CQ8WFdB2)
{
	if(!CQ8WFdB2) return;
	if(!CQ8WFdB2.isMyControlObject()) return;
	CQ8WFdB2.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_VirtuousFury(CQYvbbOGKKwM, CQSgNpQuR, CQf3yL3RWpi)
{
	if(!CQYvbbOGKKwM) return;
	if(CQSgNpQuR != SKILL_VIRTUOUSFURY) return;
	local CQuL97FN = CQf3yL3RWpi.readDword();
	local CQMOPYtAng = CQf3yL3RWpi.readDword();

	
}

function onKeyFrameFlag_VirtuousFury(CQnt9izYAulT, CQGbPH49T)
{
	if (!CQnt9izYAulT) return false;
	local CQhhz5GCofn = sq_GetSkillLevel(CQnt9izYAulT, SKILL_VIRTUOUSFURY);
	local CQp5Zxnr = CQnt9izYAulT.getSkillSubState();
	switch(CQGbPH49T)
	{
	case 403:	
		CQnt9izYAulT.resetHitObjectList();
		return true;
	case 404:	
		CQnt9izYAulT.resetHitObjectList();
		return true;
	case 407:	
		CQnt9izYAulT.resetHitObjectList();
		return true;
	case 413:	
		CQnt9izYAulT.resetHitObjectList();
		return true;
	case 417:	
		CQnt9izYAulT.resetHitObjectList();
		return true;
	case 419:	
		CQnt9izYAulT.resetHitObjectList();
		return true;
	case 424:	
		
		return true;
	case 425:	
		CQnt9izYAulT.sq_PlaySound("R_PW_VIRTUOUS_FURY");
		CQnt9izYAulT.sq_SetCurrentAttackInfo(IsOnHolyFlame(CQnt9izYAulT) ? ATK_VIRTUOUSFURY_LAST_HOLYFLAME:ATK_VIRTUOUSFURY_LAST_NORMAL);
		local CQ2XwtdzwV = CQnt9izYAulT.sq_GetBonusRateWithPassive(SKILL_VIRTUOUSFURY, STATE_VIRTUOUSFURY, 1,1.0);
		CQnt9izYAulT.sq_SetCurrentAttackBonusRate(CQ2XwtdzwV);
		return true;
	case 426:	
		if(CQp5Zxnr == 0)
		{
			if(!CQnt9izYAulT.isMyControlObject()) return true;
			sq_flashScreen(CQnt9izYAulT,0, 60, 300, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQnt9izYAulT, 5, 360);
		}
		else
		{
			if(!CQnt9izYAulT.isMyControlObject()) return true;
			sq_flashScreen(CQnt9izYAulT,0, 80, 160, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
			sq_SetMyShake(CQnt9izYAulT, 5, 360);
		}
		return true;
	case 428:	
		
		return true;
	case 430:	
		
		return true;
	}
	return true;
}

function onProcCon_VirtuousFury(CQmC5FX6Hx6)
{
	if(!CQmC5FX6Hx6) return;
	
	sq_SetKeyxEnable(CQmC5FX6Hx6, E_JUMP_COMMAND, true);
	if(sq_IsEnterCommand(CQmC5FX6Hx6, E_JUMP_COMMAND))
		CQmC5FX6Hx6.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
	if(CQmC5FX6Hx6.getZPos() == 0)
		onForceUse_HolyFlame(CQmC5FX6Hx6);
}

