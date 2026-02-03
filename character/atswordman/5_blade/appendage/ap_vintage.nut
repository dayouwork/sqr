
function sq_AddFunctionName(CQH5CRPwcc)
{
	CQH5CRPwcc.sq_AddFunctionName("proc", "proc_appendage_Vintage")
	CQH5CRPwcc.sq_AddFunctionName("onStart", "onStart_appendage_Vintage")
	CQH5CRPwcc.sq_AddFunctionName("onEnd", "onEnd_appendage_Vintage")
	CQH5CRPwcc.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Vintage")
}

function onVaildTimeEnd_appendage_Vintage(CQjXrUw6KOTL)
{
	if(!CQjXrUw6KOTL) return;

	local CQEA7ajKg6JAF6 = CQjXrUw6KOTL.getParent();
	local CQ4uIXMEtwn = CQjXrUw6KOTL.getSource();

	if(!CQ4uIXMEtwn || !CQEA7ajKg6JAF6) {
		CQjXrUw6KOTL.setValid(false);
		return;
	}

}

function proc_appendage_Vintage(CQQmT9Ak5sBqp)
{
	if(!CQQmT9Ak5sBqp)	return;
	local CQITKbx2n4 = CQQmT9Ak5sBqp.getParent();
	local CQ77Tp5pAq6fEY = CQQmT9Ak5sBqp.getSource();
	if(!CQ77Tp5pAq6fEY || !CQITKbx2n4) {
		CQQmT9Ak5sBqp.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Vintage(CQrVKKHUTHE)
{
	if(!CQrVKKHUTHE)	return;
	local CQCDq7uRo2gZw = CQrVKKHUTHE.getParent();
	
	return;
}

function onEnd_appendage_Vintage(CQco2YYF9n)
{
	if(!CQco2YYF9n)	return;
	
	local CQAqou7uwFci = CQco2YYF9n.getParent();
	CQAqou7uwFci = sq_GetCNRDObjectToActiveObject(CQAqou7uwFci);
	if(!CQAqou7uwFci) return;
	
	if(!CQAqou7uwFci.isMovablePos(CQAqou7uwFci.getXPos(), CQAqou7uwFci.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQAqou7uwFci,200);
	return;
}
