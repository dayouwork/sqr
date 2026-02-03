
function sq_AddFunctionName(CQ6EPii8lo)
{
	CQ6EPii8lo.sq_AddFunctionName("proc", "proc_appendage_DemonicInferno")
	CQ6EPii8lo.sq_AddFunctionName("onStart", "onStart_appendage_DemonicInferno")
	CQ6EPii8lo.sq_AddFunctionName("onEnd", "onEnd_appendage_DemonicInferno")
}

function proc_appendage_DemonicInferno(CQewxHf)
{
	if(!CQewxHf)	return;
	local CQXxP5Csd = CQewxHf.getParent();
	if(!CQXxP5Csd)
	{
		CQewxHf.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DemonicInferno(CQxdxxsleuH)
{
	if(!CQxdxxsleuH)	return;
	local CQPMZtm5 = CQxdxxsleuH.getParent();
	
	return;
}

function onEnd_appendage_DemonicInferno(CQ9HwFgJvY)
{
	if(!CQ9HwFgJvY)	return;
	
	local CQtJ52B = CQ9HwFgJvY.getParent();
	CQtJ52B = sq_GetCNRDObjectToActiveObject(CQtJ52B);
	if(!CQtJ52B) return;
	
	if(!CQtJ52B.isMovablePos(CQtJ52B.getXPos(), CQtJ52B.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQtJ52B,200);
	return;
}
