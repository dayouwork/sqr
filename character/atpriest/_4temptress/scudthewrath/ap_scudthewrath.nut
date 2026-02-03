
function sq_AddFunctionName(CQMDzN6go)
{
	CQMDzN6go.sq_AddFunctionName("proc", "proc_appendage_ScudTheWrath")
	CQMDzN6go.sq_AddFunctionName("onStart", "onStart_appendage_ScudTheWrath")
	CQMDzN6go.sq_AddFunctionName("onEnd", "onEnd_appendage_ScudTheWrath")
}

function proc_appendage_ScudTheWrath(CQtd3EvM5)
{
	if(!CQtd3EvM5)	return;
	local CQBMoZVSiKJ = CQtd3EvM5.getParent();
	local CQvJg9It = CQtd3EvM5.getSource();
	if(!CQBMoZVSiKJ || !CQvJg9It)
	{
		CQtd3EvM5.setValid(false);
		return;
	}
	if(CQvJg9It.getState() != STATE_SCUDTHEWRATH)
		CQtd3EvM5.setValid(false);
	return;
}

function onStart_appendage_ScudTheWrath(CQSsFvqdl)
{
	if(!CQSsFvqdl)	return;
	local CQfrbogVGMr = CQSsFvqdl.getParent();
	appendage_onStart_ScudTheWrath(CQSsFvqdl);
	return;
}

function onEnd_appendage_ScudTheWrath(CQnWFKNO)
{
	if(!CQnWFKNO)	return;
	
	local CQGvv6PxsuEQ = CQnWFKNO.getParent();
	CQGvv6PxsuEQ = sq_GetCNRDObjectToActiveObject(CQGvv6PxsuEQ);
	if(!CQGvv6PxsuEQ) return;
	
	if(!CQGvv6PxsuEQ.isMovablePos(CQGvv6PxsuEQ.getXPos(), CQGvv6PxsuEQ.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQGvv6PxsuEQ,200);
	return;
}
