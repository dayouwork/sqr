
function sq_AddFunctionName(CQgCOWpgxp)
{
	CQgCOWpgxp.sq_AddFunctionName("proc", "proc_appendage_DarkStar")
	CQgCOWpgxp.sq_AddFunctionName("onStart", "onStart_appendage_DarkStar")
	CQgCOWpgxp.sq_AddFunctionName("onEnd", "onEnd_appendage_DarkStar")
}

function proc_appendage_DarkStar(CQoSlDb)
{
	if(!CQoSlDb)	return;
	local CQ2iL29DM = CQoSlDb.getParent();
	if(!CQ2iL29DM)
	{
		CQoSlDb.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DarkStar(CQmmQkOvriw)
{
	if(!CQmmQkOvriw)	return;
	local CQJT4eQd = CQmmQkOvriw.getParent();
	
	return;
}

function onEnd_appendage_DarkStar(CQk7EAhVbf)
{
	if(!CQk7EAhVbf)	return;
	
	local CQaVhNN = CQk7EAhVbf.getParent();
	CQaVhNN = sq_GetCNRDObjectToActiveObject(CQaVhNN);
	if(!CQaVhNN) return;
	
	if(!CQaVhNN.isMovablePos(CQaVhNN.getXPos(), CQaVhNN.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQaVhNN,200);
	return;
}
