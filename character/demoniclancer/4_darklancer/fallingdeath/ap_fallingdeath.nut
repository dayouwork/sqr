
function sq_AddFunctionName(CQnIy1oP)
{
	CQnIy1oP.sq_AddFunctionName("drawAppend", "drawAppend_appendage_FallingDeath")
	CQnIy1oP.sq_AddFunctionName("proc", "proc_appendage_FallingDeath")
	CQnIy1oP.sq_AddFunctionName("onStart", "onStart_appendage_FallingDeath")
	CQnIy1oP.sq_AddFunctionName("onEnd", "onEnd_appendage_FallingDeath")
	CQnIy1oP.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_FallingDeath")
}

function onVaildTimeEnd_appendage_FallingDeath(CQGWdkRrix)
{
	if(!CQGWdkRrix) return;

	local CQhvAwV = CQGWdkRrix.getParent();
	local CQph9PIZl = CQGWdkRrix.getSource();

	if(!CQph9PIZl || !CQhvAwV) {
		CQGWdkRrix.setValid(false);
		return;
	}

}

function proc_appendage_FallingDeath(CQ34PNqsGTj)
{
	if(!CQ34PNqsGTj)	return;
	local CQmZxgg = CQ34PNqsGTj.getParent();
	if(!CQmZxgg)
	{
		CQ34PNqsGTj.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_FallingDeath(CQaXXqB5e)
{
	if(!CQaXXqB5e)	return;
	local CQ5AeIWJ = CQaXXqB5e.getParent();
	
	return;
}

function onEnd_appendage_FallingDeath(CQwu5Clqvo)
{
	if(!CQwu5Clqvo)	return;
	
	local CQZUaf3 = CQwu5Clqvo.getParent();
	CQZUaf3 = sq_GetCNRDObjectToActiveObject(CQZUaf3);
	if(!CQZUaf3) return;
	
	if(!CQZUaf3.isMovablePos(CQZUaf3.getXPos(), CQZUaf3.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQZUaf3,200);
	return;
}

function drawAppend_appendage_FallingDeath(CQzkkUG1j, CQO6aEyouuf, CQ8CkZxn, CQWSH8ZfmY, CQViUvE)
{
	if(!CQzkkUG1j) return;
	local CQYm1onyz = CQzkkUG1j.getParent();
	if(!CQYm1onyz)
	{
		CQzkkUG1j.setValid(false);
		return;
	}
	
	return;
}
