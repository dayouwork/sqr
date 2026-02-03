
function sq_AddFunctionName(CQ6lqQWhOJY)
{
	CQ6lqQWhOJY.sq_AddFunctionName("proc", "proc_appendage_UsirIcon")
	CQ6lqQWhOJY.sq_AddFunctionName("onStart", "onStart_appendage_UsirIcon")
	CQ6lqQWhOJY.sq_AddFunctionName("onEnd", "onEnd_appendage_UsirIcon")
	CQ6lqQWhOJY.sq_AddFunctionName("getImmuneTypeDamageRate", "getImmuneTypeDamageRate_appendage_UsirIcon")
}

function getImmuneTypeDamageRate_appendage_UsirIcon(CQe82Ol14hXgK, CQXBoB3oum, CQxFgRFbCG3C)
{
	if (!CQe82Ol14hXgK)
		return CQXBoB3oum;
	local CQPGFmtfTRiDFq = CQe82Ol14hXgK.getParent();
	CQPGFmtfTRiDFq = sq_GetCNRDObjectToActiveObject(CQPGFmtfTRiDFq);
	if (!CQPGFmtfTRiDFq) 
	{
		CQe82Ol14hXgK.setValid(false);
		return CQXBoB3oum;
	}
	local CQ9EbszDDyd = CQe82Ol14hXgK.getVar("info").get_vector(0);
	
	return CQXBoB3oum + CQ9EbszDDyd;
}

function proc_appendage_UsirIcon(CQteDXZt8DOeG)
{
	if(!CQteDXZt8DOeG)	return;
	local CQBcvdEcEd = CQteDXZt8DOeG.getParent();
	local CQYfBbnVMWJ = CQteDXZt8DOeG.getSource();
	if(!CQYfBbnVMWJ || !CQBcvdEcEd) {
		CQteDXZt8DOeG.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_UsirIcon(CQS1tpdOcXn5A)
{
	if(!CQS1tpdOcXn5A)	return;
	local CQMJ9LXeK8 = CQS1tpdOcXn5A.getParent();
	
	return;
}

function onEnd_appendage_UsirIcon(CQ8gJdizUUqE)
{
	if(!CQ8gJdizUUqE)	return;
	
	local CQaNdXPLmb = CQ8gJdizUUqE.getParent();
	CQaNdXPLmb = sq_GetCNRDObjectToActiveObject(CQaNdXPLmb);
	if(!CQaNdXPLmb) return;
	
	if(!CQaNdXPLmb.isMovablePos(CQaNdXPLmb.getXPos(), CQaNdXPLmb.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQaNdXPLmb,200);
	return;
}
