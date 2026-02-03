
function sq_AddFunctionName(CQgHmkw)
{
	CQgHmkw.sq_AddFunctionName("proc", "proc_appendage_Darkness")
	CQgHmkw.sq_AddFunctionName("onStart", "onStart_appendage_Darkness")
	CQgHmkw.sq_AddFunctionName("onEnd", "onEnd_appendage_Darkness")
}

function proc_appendage_Darkness(CQSgfCS)
{
	if(!CQSgfCS)	return;
	local CQf3SfrZQ = CQSgfCS.getParent();
	if(!CQf3SfrZQ)
	{
		CQSgfCS.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Darkness(CQuLcnTaM8Q)
{
	if(!CQuLcnTaM8Q)	return;
	local CQMOAE2T = CQuLcnTaM8Q.getParent();
	
	return;
}

function onEnd_appendage_Darkness(CQntcZD4sL)
{
	if(!CQntcZD4sL)	return;
	
	local CQGbC8Y = CQntcZD4sL.getParent();
	CQGbC8Y = sq_GetCNRDObjectToActiveObject(CQGbC8Y);
	if(!CQGbC8Y) return;
	
	if(!CQGbC8Y.isMovablePos(CQGbC8Y.getXPos(), CQGbC8Y.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQGbC8Y,200);
	return;
}
