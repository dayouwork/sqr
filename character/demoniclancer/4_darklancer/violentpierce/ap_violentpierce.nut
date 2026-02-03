
function sq_AddFunctionName(CQgBtIMHjpJ)
{
	CQgBtIMHjpJ.sq_AddFunctionName("proc", "proc_appendage_ViolentPierce")
	CQgBtIMHjpJ.sq_AddFunctionName("onStart", "onStart_appendage_ViolentPierce")
	CQgBtIMHjpJ.sq_AddFunctionName("onEnd", "onEnd_appendage_ViolentPierce")
}

function proc_appendage_ViolentPierce(CQSclvToLxs)
{
	if(!CQSclvToLxs)	return;
	local CQffLo2g = CQSclvToLxs.getParent();
	local CQu1QJDMy6 = CQSclvToLxs.getSource();
	if(!CQffLo2g || !CQu1QJDMy6)
	{
		CQSclvToLxs.setValid(false);
		return;
	}
	if(CQu1QJDMy6.getState() == 20)
		CQSclvToLxs.setValid(false);
	return;
}


function onStart_appendage_ViolentPierce(CQMJ36Y)
{
	if(!CQMJ36Y)	return;
	local CQnIpc7bm = CQMJ36Y.getParent();
	
	return;
}

function onEnd_appendage_ViolentPierce(CQGW3yLdB3w)
{
	if(!CQGW3yLdB3w)	return;
	
	local CQhvpGpS = CQGW3yLdB3w.getParent();
	CQhvpGpS = sq_GetCNRDObjectToActiveObject(CQhvpGpS);
	if(!CQhvpGpS) return;
	
	if(!CQhvpGpS.isMovablePos(CQhvpGpS.getXPos(), CQhvpGpS.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQhvpGpS,200);
	return;
}
