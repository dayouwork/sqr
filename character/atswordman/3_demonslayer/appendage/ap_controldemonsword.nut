
function sq_AddFunctionName(CQ4Ndc5md9JV)
{
	CQ4Ndc5md9JV.sq_AddFunctionName("proc", "proc_appendage_ControlDemonSword")
	CQ4Ndc5md9JV.sq_AddFunctionName("onStart", "onStart_appendage_ControlDemonSword")
	CQ4Ndc5md9JV.sq_AddFunctionName("onEnd", "onEnd_appendage_ControlDemonSword")
	CQ4Ndc5md9JV.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ControlDemonSword")
}

function onVaildTimeEnd_appendage_ControlDemonSword(CQQGyuHhscnGZd)
{
	if(!CQQGyuHhscnGZd) return;

	local CQLEdHu12PB = CQQGyuHhscnGZd.getParent();
	local CQlwA4cov7WrP = CQQGyuHhscnGZd.getSource();

	if(!CQlwA4cov7WrP || !CQLEdHu12PB) {
		CQQGyuHhscnGZd.setValid(false);
		return;
	}

}

function proc_appendage_ControlDemonSword(CQIxczCbZw)
{
	if(!CQIxczCbZw)	return;
	local CQ7fXWsMjsEj = CQIxczCbZw.getParent();
	local CQr1eDmDu5g6a9 = CQIxczCbZw.getSource();
	if(!CQr1eDmDu5g6a9 || !CQ7fXWsMjsEj) {
		CQIxczCbZw.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ControlDemonSword(CQCJ62Rt7qS)
{
	if(!CQCJ62Rt7qS)	return;
	local CQcsskVdqHcGs = CQCJ62Rt7qS.getParent();
	
	return;
}

function onEnd_appendage_ControlDemonSword(CQAI5eIVD2)
{
	if(!CQAI5eIVD2)	return;
	
	local CQNWaATOzUqr = CQAI5eIVD2.getParent();
	CQNWaATOzUqr = sq_GetCNRDObjectToActiveObject(CQNWaATOzUqr);
	if(!CQNWaATOzUqr) return;
	
	if(!CQNWaATOzUqr.isMovablePos(CQNWaATOzUqr.getXPos(), CQNWaATOzUqr.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQNWaATOzUqr,200);
	return;
}
