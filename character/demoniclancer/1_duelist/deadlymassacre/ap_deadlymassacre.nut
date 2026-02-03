
function sq_AddFunctionName(CQZQczBCPVH)
{
	CQZQczBCPVH.sq_AddFunctionName("proc", "proc_appendage_DeadlyMassacre")
	CQZQczBCPVH.sq_AddFunctionName("onStart", "onStart_appendage_DeadlyMassacre")
	CQZQczBCPVH.sq_AddFunctionName("onEnd", "onEnd_appendage_DeadlyMassacre")
}

function onStart_appendage_DeadlyMassacre(CQzzAWOW)
{
	if(!CQzzAWOW)	return;
	local CQO9cDlxir = CQzzAWOW.getParent();
	
	return;
}

function proc_appendage_DeadlyMassacre(CQ8NC23)
{
	if(!CQ8NC23)	return;
	local CQWGekGIl = CQ8NC23.getParent();
	local CQVE6eywGwp = CQ8NC23.getSource();
	CQVE6eywGwp = sq_GetCNRDObjectToSQRCharacter(CQVE6eywGwp);
	if(!CQWGekGIl || !CQVE6eywGwp)
	{
		CQ8NC23.setValid(false);
		return;
	}
	
	if(CQVE6eywGwp.getState() != STATE_DEADLYMASSACRE || CQVE6eywGwp.getVar("DeadlyMassacre").getBool(0)) CQ8NC23.setValid(false);
	
	return;
}

function onEnd_appendage_DeadlyMassacre(CQYwsPxT)
{
	if(!CQYwsPxT)	return;
	
	local CQSxTN5Kej = CQYwsPxT.getParent();
	CQSxTN5Kej = sq_GetCNRDObjectToActiveObject(CQSxTN5Kej);
	if(!CQSxTN5Kej) return;
	
	if(!CQSxTN5Kej.isMovablePos(CQSxTN5Kej.getXPos(), CQSxTN5Kej.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQSxTN5Kej,200);
	return;
}
