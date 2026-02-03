
function checkExecutableSkill_Decollation(CQtf81v1cQf)
{
	if (!CQtf81v1cQf) return false;
	local CQB1IkVD = CQtf81v1cQf.sq_IsUseSkill(SKILL_DECOLLATION);
	
	if (CQB1IkVD)
	{
		if(sq_GetIntData(CQtf81v1cQf, SKILL_DECOLLATION, 0) != 0)
			CQtf81v1cQf.endSkillCoolTime(SKILL_HOLYFLAME);
		CQtf81v1cQf.sq_IntVectClear();
		CQtf81v1cQf.sq_IntVectPush(IsOnHolyFlame(CQtf81v1cQf) ? 0:1);
		CQtf81v1cQf.sq_AddSetStatePacket(STATE_DECOLLATION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Decollation(CQR3leIygjzc)
{
	if (!CQR3leIygjzc) return false;
	return true;
}

function onEndState_Decollation(CQuLLPqf, CQMOQNgBZG)
{
	if(!CQuLLPqf) return;
	if(CQMOQNgBZG != STATE_DECOLLATION)
		HolyFlameEnergyUse(CQuLLPqf);
	
	local CQntLhNtUgN6 = CQuLLPqf.getVar("MflashScreen").getObject(0);
	if(!CQntLhNtUgN6 || !CQuLLPqf.isMyControlObject()) return;
	local CQGbqqPcS = sq_GetCNRDObjectToFlashScreen(CQntLhNtUgN6);
	CQGbqqPcS.fadeOut();
}

function onAttack_Decollation(CQhh3Iz87B7, CQp4pC4O, CQ3ZhfGeBt, CQqPGUylwCFb)
{
	if(!CQhh3Iz87B7 || CQqPGUylwCFb)	return false;
	if(!IsOnHolyFlame(CQhh3Iz87B7)) 	return false;
	local CQKybExLH = CQhh3Iz87B7.getSkillSubState();
	local CQTnFZ5afeX = CQhh3Iz87B7.sq_GetBonusRateWithPassive(SKILL_DECOLLATION, STATE_DECOLLATION, 0, sq_GetIntData(CQhh3Iz87B7, SKILL_DECOLLATION, 1)*0.01);
	Attack_HolyFlameAdd(CQhh3Iz87B7, CQp4pC4O, CQ3ZhfGeBt, CQqPGUylwCFb, CQTnFZ5afeX);		
	return true;
}

function onEndCurrentAni_Decollation(CQsjb9Eq)
{
	if(!CQsjb9Eq) return;
	if(!CQsjb9Eq.isMyControlObject()) return;
	CQsjb9Eq.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_Decollation(CQ65Nvn43T, CQeXyofHbQia, CQXS9JCoX)
{
	if(!CQ65Nvn43T) return;
	if(CQeXyofHbQia != SKILL_DECOLLATION) return;
	local CQxiP6shkjO = CQXS9JCoX.readDword();
	
}

function onKeyFrameFlag_Decollation(CQPmxcmM, CQ9TXy1D8G)
{
	if (!CQPmxcmM) return false;
	local CQtlzGSbqRnB = sq_GetSkillLevel(CQPmxcmM, SKILL_DECOLLATION);
	switch(CQ9TXy1D8G)
	{
	case 407:	
		if(CQPmxcmM.isMyControlObject())
			sq_SetMyShake(CQPmxcmM, 2, 160);
		sq_flashScreen(CQPmxcmM, 0, 100, 0, 180, sq_RGB(255,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_NORMAL);
		return true;
	case 416:	
		CQPmxcmM.sq_SetCurrentAttackInfo(ATK_DECOLLATION);
		local CQD8Z4rdN = CQPmxcmM.sq_GetBonusRateWithPassive(SKILL_DECOLLATION, STATE_DECOLLATION, 0,1.0);
		CQPmxcmM.sq_SetCurrentAttackBonusRate(CQD8Z4rdN);
		
		if(CQPmxcmM.isMyControlObject())
			sq_SetMyShake(CQPmxcmM, 5, 320);
		local CQRBwlTS = CQPmxcmM.getVar("MflashScreen").getObject(0);
		if(!CQRBwlTS || !CQPmxcmM.isMyControlObject()) return;
		local CQiF5W2tad = sq_GetCNRDObjectToFlashScreen(CQRBwlTS);
		CQiF5W2tad.fadeOut();
		return true;
	case 417:	
		
		return true;
	case 420:	
		
		return true;
	}
	return true;
}

function onProcCon_Decollation(CQ1paDDxRWEy)
{
	if(!CQ1paDDxRWEy) return;
	onForceUse_HolyFlame(CQ1paDDxRWEy);
}
