
function sq_AddFunctionName(CQptbEYE4VI)
{
	CQptbEYE4VI.sq_AddFunctionName("proc", "proc_appendage_ZealOfFaithMonitor")
}

function proc_appendage_ZealOfFaithMonitor(CQ3bNZCm)
{
	if(!CQ3bNZCm)	return;
	local CQqhy9s2CO = CQ3bNZCm.getParent();
	CQqhy9s2CO = sq_GetCNRDObjectToSQRCharacter(CQqhy9s2CO);
	local CQK4dvmGT6bo = CQ3bNZCm.getSource();
	CQK4dvmGT6bo = sq_GetCNRDObjectToSQRCharacter(CQK4dvmGT6bo);
	if(!CQK4dvmGT6bo || !CQqhy9s2CO)
	{
		CQ3bNZCm.setValid(false);
		return;
	}

	local CQTZPoRUi = CQ3bNZCm.getVar("info").get_vector(0);
	local CQsPxKVR8se = CQ3bNZCm.getVar("info").get_vector(1);
	local CQ6yP6IN = CQ3bNZCm.getVar("info").get_vector(2);
	local CQenxcTuMk = CQ3bNZCm.getVar("info").get_vector(3);
	local CQXjXu2YcpRZ = CQ3bNZCm.getVar("info").get_vector(4);
	local CQx5wGF9s = sq_GetDistanceObject(CQK4dvmGT6bo, CQqhy9s2CO, false);
	
	local CQPX54tAgnz = "character/atpriest/appendage/ap_zealoffaith.nut";
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQqhy9s2CO, CQPX54tAgnz))
	{
		if(CQx5wGF9s > CQXjXu2YcpRZ)
			CNSquirrelAppendage.sq_RemoveAppendage(CQqhy9s2CO, CQPX54tAgnz);
	}
	else
	{
		if(CQx5wGF9s > CQXjXu2YcpRZ) return;
		local CQ9CalzW = CNSquirrelAppendage.sq_AppendAppendage(CQqhy9s2CO, CQK4dvmGT6bo, SKILL_ZEALOFFAITH, false, CQPX54tAgnz, false);
		CQ9CalzW.setAppendCauseSkill(BUFF_CAUSE_SKILL, ENUM_CHARACTERJOB_ATPRIEST, SKILL_ZEALOFFAITH, sq_GetSkillLevel(CQK4dvmGT6bo, SKILL_ZEALOFFAITH));
		CQ9CalzW.setEnableIsBuff(true);
		CNSquirrelAppendage.sq_Append(CQ9CalzW, CQqhy9s2CO, CQK4dvmGT6bo, true);
		
		local CQtSkW4zZN = CQ9CalzW.sq_getChangeStatus("ZealOfFaith");
		if(!CQtSkW4zZN)
		{
			CQtSkW4zZN = CQ9CalzW.sq_AddChangeStatus("ZealOfFaith",CQqhy9s2CO, CQK4dvmGT6bo, 0, 0, false, CQTZPoRUi );
			CQtSkW4zZN = CQ9CalzW.sq_AddChangeStatus("ZealOfFaith",CQqhy9s2CO, CQK4dvmGT6bo, 0, 1, false, CQTZPoRUi );
			CQtSkW4zZN = CQ9CalzW.sq_AddChangeStatus("ZealOfFaith",CQqhy9s2CO, CQK4dvmGT6bo, 0, 2, false, CQsPxKVR8se );
			CQtSkW4zZN = CQ9CalzW.sq_AddChangeStatus("ZealOfFaith",CQqhy9s2CO, CQK4dvmGT6bo, 0, 3, false, CQsPxKVR8se );
			CQtSkW4zZN = CQ9CalzW.sq_AddChangeStatus("ZealOfFaith",CQqhy9s2CO, CQK4dvmGT6bo, 0, 10, false, CQ6yP6IN );
			CQtSkW4zZN = CQ9CalzW.sq_AddChangeStatus("ZealOfFaith",CQqhy9s2CO, CQK4dvmGT6bo, 0, 11, false, CQenxcTuMk );
		}
		else
		{
			CQtSkW4zZN.clearParameter();
			CQtSkW4zZN.addParameter(0, false, CQTZPoRUi.tofloat());
			CQtSkW4zZN.addParameter(1, false, CQTZPoRUi.tofloat());
			CQtSkW4zZN.addParameter(2, false, CQsPxKVR8se.tofloat());
			CQtSkW4zZN.addParameter(3, false, CQsPxKVR8se.tofloat());
			CQtSkW4zZN.addParameter(10, false, CQ6yP6IN.tofloat());
			CQtSkW4zZN.addParameter(11, false, CQenxcTuMk.tofloat());
		}
	}
	return;
}
