
function sq_AddFunctionName(CQEN3tHnW)
{
	CQEN3tHnW.sq_AddFunctionName("proc", "proc_appendage_FirstPrana")
	CQEN3tHnW.sq_AddFunctionName("onStart", "onStart_appendage_FirstPrana")
	CQEN3tHnW.sq_AddFunctionName("onEnd", "onEnd_appendage_FirstPrana")
	CQEN3tHnW.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_FirstPrana")
}

function onAttackParent_appendage_FirstPrana(CQ4GpDuf3Pb, CQQEh2cD, CQLwGT6yXe, CQlxgeJckL57, CQIdFAUVi)
{
	if(!CQ4GpDuf3Pb) return;
	local CQ7MbMfP8QR = CQ4GpDuf3Pb.getParent();
	CQ7MbMfP8QR = sq_GetCNRDObjectToSQRCharacter(CQ7MbMfP8QR);
	if(!CQ7MbMfP8QR)
	{
		CQ4GpDuf3Pb.setValid(false);
		return;
	}
	
	local CQcHNhCcQJ = sq_GetSkillLevel(CQ7MbMfP8QR, SKILL_FIRSTPRANA);
	
}

function proc_appendage_FirstPrana(CQAayQI7G3xW)
{
	if(!CQAayQI7G3xW)	return;
	local CQdI9IqZc = CQAayQI7G3xW.getParent();
	if(!CQdI9IqZc)
	{
		CQAayQI7G3xW.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_FirstPrana(CQyWPVgesGm)
{
	if(!CQyWPVgesGm)	return;
	local CQNvxRBT = CQyWPVgesGm.getParent();
	appendage_onStart_FirstPrana(CQyWPVgesGm);
	return;
}

function onEnd_appendage_FirstPrana(CQbgPUW4tb)
{
	if(!CQbgPUW4tb)	return;
	
	local CQF3zalaLS81 = CQbgPUW4tb.getParent();
	CQF3zalaLS81 = sq_GetCNRDObjectToActiveObject(CQF3zalaLS81);
	if(!CQF3zalaLS81) return;
	
	if(!CQF3zalaLS81.isMovablePos(CQF3zalaLS81.getXPos(), CQF3zalaLS81.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQF3zalaLS81,200);
	return;
}
