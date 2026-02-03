
function sq_AddFunctionName(CQbTuUCtA)
{
	CQbTuUCtA.sq_AddFunctionName("proc", "proc_appendage_PenetrateHead")
	CQbTuUCtA.sq_AddFunctionName("onStart", "onStart_appendage_PenetrateHead")
	CQbTuUCtA.sq_AddFunctionName("onEnd", "onEnd_appendage_PenetrateHead")
}

function onStart_appendage_PenetrateHead(CQF7daex6ib)
{
	if(!CQF7daex6ib)	return;
	local CQgVAXk7 = CQF7daex6ib.getParent();
	
	return;
}

function proc_appendage_PenetrateHead(CQoDc91OBv)
{
	if(!CQoDc91OBv)	return;
	local CQ2oCbS = CQoDc91OBv.getParent();
	local CQmqcprTG = CQoDc91OBv.getSource();
	if(!CQ2oCbS || !CQmqcprTG)
	{
		CQoDc91OBv.setValid(false);
		return;
	}
	
	return;
}

function onEnd_appendage_PenetrateHead(CQJzXKTLdxR)
{
	if(!CQJzXKTLdxR)	return;
	
	local CQk9e73E = CQJzXKTLdxR.getParent();
	CQk9e73E = sq_GetCNRDObjectToActiveObject(CQk9e73E);
	if(!CQk9e73E) return;
	
	if(!CQk9e73E.isMovablePos(CQk9e73E.getXPos(), CQk9e73E.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQk9e73E,200);
	return;
}
