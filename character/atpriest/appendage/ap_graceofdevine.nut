function sq_AddFunctionName(CQwyUHXdIJ)
{
	CQwyUHXdIJ.sq_AddFunctionName("onStart", "onStart_appendage_GraceOfDevine")
	CQwyUHXdIJ.sq_AddFunctionName("proc", "proc_appendage_GraceOfDevine")
	CQwyUHXdIJ.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_GraceOfDevine")
}


function onStart_appendage_GraceOfDevine(CQZUM4aV3hPu)
{
	if(!CQZUM4aV3hPu) return;
	if(!CQZUM4aV3hPu.getParent())
	{
		CQZUM4aV3hPu.setValid(false);
		return;
	}
	local CQzkuzjWv = CQZUM4aV3hPu.getSource();
	local CQO6ftMxZGK = sq_GetCNRDObjectToSQRCharacter(CQzkuzjWv);
	if(!CQO6ftMxZGK) return;
	return;
	local CQ87SBA7 = sq_GetSkillLevel(CQO6ftMxZGK, 38);
	local CQYVYgeIuyNg = CQO6ftMxZGK.sq_GetIntData(SKILL_GRACEOFDEVINE, 2);
	local CQSDAqTw7 = CQO6ftMxZGK.sq_GetIntData(SKILL_GRACEOFDEVINE, 3);
	
	local CQfocs2Tqd7 = CQZUM4aV3hPu.sq_getChangeStatus("GraceOfDevine");
	if(!CQfocs2Tqd7)
	{
		CQfocs2Tqd7 = CQZUM4aV3hPu.sq_AddChangeStatus("GraceOfDevine",CQO6ftMxZGK, CQO6ftMxZGK, 0, 23, false, CQYVYgeIuyNg );
		CQfocs2Tqd7 = CQZUM4aV3hPu.sq_AddChangeStatus("GraceOfDevine",CQO6ftMxZGK, CQO6ftMxZGK, 0, 26, false, CQSDAqTw7);
	}
	else if(CQfocs2Tqd7)
	{
		CQfocs2Tqd7.clearParameter();
		CQfocs2Tqd7.addParameter(23, false, CQYVYgeIuyNg.tofloat());
		CQfocs2Tqd7.addParameter(26, false, CQSDAqTw7.tofloat());
	}
}

function proc_appendage_GraceOfDevine(CQuqCCiL)
{
	if(!CQuqCCiL) return;
	if(!CQuqCCiL.getParent())
	{
		CQuqCCiL.setValid(false);
		return;
	}
	local CQMlrdYExP = CQuqCCiL.getParent();
	local CQn86n7ma7Dw = sq_GetCNRDObjectToSQRCharacter(CQMlrdYExP);
	if(!CQn86n7ma7Dw) return;
	return;
	local CQGBsEK3R = sq_GetCurrentAttackInfo(CQn86n7ma7Dw);
	if(CQn86n7ma7Dw.getState() == 8 || CQn86n7ma7Dw.getState() == 7 || CQn86n7ma7Dw.getState() == 15)
		CQGBsEK3R.setElement(ENUM_ELEMENT_LIGHT);
	
	if(CQn86n7ma7Dw.getState() == STATE_DIE || CQn86n7ma7Dw.isDead() )
	{
		CQuqCCiL.setValid(false);
		return;
	}
	
}


function onAttackParent_appendage_GraceOfDevine(CQhFTLoGWLX, CQppK8vi, CQ3QTvVgbq,CQqxJiONPJuD, CQKdmJQu5)
{
	if(!CQhFTLoGWLX) return;
	if(!CQhFTLoGWLX.getParent())
	{
		CQhFTLoGWLX.setValid(false);
		return;
	}
	local CQkM25hviU = CQhFTLoGWLX.getParent();
	local CQaHoxN9VFTY = sq_GetCNRDObjectToSQRCharacter(CQkM25hviU);
	if(!CQaHoxN9VFTY) return;
	if(CQ3QTvVgbq.getTeam() == CQaHoxN9VFTY.getTeam()) return;
	
	local CQ5agyPAQ = sq_GetSkillLevel(CQaHoxN9VFTY, SKILL_GRACEOFDEVINE);
	local CQweDFzWGyb = sq_GetLevelData(CQaHoxN9VFTY,SKILL_GRACEOFDEVINE, 0, CQ5agyPAQ);
	local CQZcR34x = CQaHoxN9VFTY.sq_GetIntData(SKILL_GRACEOFDEVINE, 1);
	local CQzYDlGXs9 = CQaHoxN9VFTY.sq_GetIntData(SKILL_GRACEOFDEVINE, 0);
	
	local CQORvryI2W5G = false;
	
	if(CQ3QTvVgbq.getVar("GraceOfDevine").size_vector() == 0)
	{
		CQ3QTvVgbq.getVar("GraceOfDevine").clear_vector();
		CQ3QTvVgbq.getVar("GraceOfDevine").push_vector(CQzYDlGXs9);
		CQ3QTvVgbq.getVar("GraceOfDevine").push_vector(CQweDFzWGyb);
	}
	local CQV2VSxwv = CQ3QTvVgbq.getVar("GraceOfDevine").get_vector(0);
	if(CQV2VSxwv > 0)
	{
		CQORvryI2W5G = false;
	}
	
	local CQYKW165 = "character/atpriest/appendage/ap_graceofdevinetar.nut";
	local CQhFTLoGWLX = CNSquirrelAppendage.sq_AppendAppendage(CQ3QTvVgbq, CQaHoxN9VFTY, -1, CQORvryI2W5G, CQYKW165, false);
	if (CQhFTLoGWLX != null)
	{
		CQhFTLoGWLX.sq_SetValidTime(CQZcR34x);
		CQhFTLoGWLX.setAppendCauseSkill(BUFF_CAUSE_ACTIVE_STATUS, ENUM_CHARACTERJOB_ATPRIEST, SKILL_GRACEOFDEVINE, sq_GetSkillLevel(CQaHoxN9VFTY, SKILL_GRACEOFDEVINE));
		CNSquirrelAppendage.sq_Append(CQhFTLoGWLX, CQ3QTvVgbq, CQaHoxN9VFTY, true);
	}
	CQ3QTvVgbq.getVar("GraceOfDevine").set_vector(0,CQV2VSxwv - 1);
	
}

