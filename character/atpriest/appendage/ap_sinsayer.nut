
function sq_AddFunctionName(CQp7Gske)
{
	CQp7Gske.sq_AddFunctionName("proc", "proc_appendage_SinSayer")
	CQp7Gske.sq_AddFunctionName("onStart", "onStart_appendage_SinSayer")
	CQp7Gske.sq_AddFunctionName("onEnd", "onEnd_appendage_SinSayer")
	CQp7Gske.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_SinSayer")
}

function onAttackParent_appendage_SinSayer(CQ3VnC17ro, CQqDMfSL3MrR, CQKounrab, CQTqdETTPup, CQslAZK3)
{
	if(!CQ3VnC17ro) return;
	local CQ68c8oEuc = CQ3VnC17ro.getParent();
	CQ68c8oEuc = sq_GetCNRDObjectToSQRCharacter(CQ68c8oEuc);
	if(!CQ68c8oEuc)
	{
		CQ3VnC17ro.setValid(false);
		return;
	}
	
	local CQeBAvvm7txw = sq_GetSkillLevel(CQ68c8oEuc, SKILL_SINSAYER);
	
	local CQXFci8gq = CQ68c8oEuc.sq_GetIntData(SKILL_SINSAYER, 0);;
	local CQxEXJLGFzm = sq_GetLevelData(CQ68c8oEuc, SKILL_SINSAYER, 5, CQeBAvvm7txw);
	
	local CQPwe6pi = "character/atpriest/appendage/ap_sinsayerbuff.nut";
	local CQ9x6xgbaZ = CNSquirrelAppendage.sq_IsAppendAppendage(CQ68c8oEuc, CQPwe6pi);
	if(CQ9x6xgbaZ)
		return;
	local CQtdsyBN1T8V = CNSquirrelAppendage.sq_AppendAppendage(CQ68c8oEuc, CQ68c8oEuc, SKILL_SINSAYER, false, CQPwe6pi , false);
	
	CQtdsyBN1T8V.sq_SetValidTime(CQXFci8gq);
	CQtdsyBN1T8V.setAppendCauseSkill(BUFF_CAUSE_SKILL, ENUM_CHARACTERJOB_ATPRIEST, SKILL_SINSAYER, CQeBAvvm7txw);
	CQtdsyBN1T8V.setEnableIsBuff(true);
	CNSquirrelAppendage.sq_Append(CQtdsyBN1T8V, CQ68c8oEuc, CQ68c8oEuc, true);

}

function proc_appendage_SinSayer(CQDMTGOSW)
{
	if(!CQDMTGOSW)	return;
	local CQRHa3Qt = CQDMTGOSW.getParent();
	if(!CQRHa3Qt)
	{
		CQDMTGOSW.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_SinSayer(CQiaklj9nj)
{
	if(!CQiaklj9nj)	return;
	local CQ1eJrMCAovv = CQiaklj9nj.getParent();
	
	return;
}

function onEnd_appendage_SinSayer(CQUrmSyO5)
{
	if(!CQUrmSyO5)	return;
	
	local CQHY21xzige = CQUrmSyO5.getParent();
	CQHY21xzige = sq_GetCNRDObjectToActiveObject(CQHY21xzige);
	if(!CQHY21xzige) return;
	
	return;
}
