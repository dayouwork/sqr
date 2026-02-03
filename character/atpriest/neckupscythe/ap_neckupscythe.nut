
function sq_AddFunctionName(CQ19IazH)
{
	CQ19IazH.sq_AddFunctionName("drawAppend", "drawAppend_appendage_NeckUpScythe")
	CQ19IazH.sq_AddFunctionName("proc", "proc_appendage_NeckUpScythe")
	CQ19IazH.sq_AddFunctionName("onStart", "onStart_appendage_NeckUpScythe")
	CQ19IazH.sq_AddFunctionName("onEnd", "onEnd_appendage_NeckUpScythe")
	CQ19IazH.sq_AddFunctionName("isEnd", "isEnd_appendage_NeckUpScythe")
}

function proc_appendage_NeckUpScythe(CQUNlZ4oZL)
{
	if(!CQUNlZ4oZL)	return;
	local CQHGL9GhjkGX = CQUNlZ4oZL.getParent();
	if(!CQHGL9GhjkGX)
	{
		CQUNlZ4oZL.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_NeckUpScythe(CQjEqvbMu)
{
	
}

function onStart_appendage_NeckUpScythe(CQEw3o9D72V)
{
	if(!CQEw3o9D72V)	return;
	local CQ4xpKZb = CQEw3o9D72V.getParent();
	appendage_onStart_NeckUpScythe(CQEw3o9D72V);
	return;
}

function onEnd_appendage_NeckUpScythe(CQQch6EfFi)
{
	if(!CQQch6EfFi)	return;
	
	local CQIfocnVx = CQQch6EfFi.getParent();
	CQIfocnVx = sq_GetCNRDObjectToActiveObject(CQIfocnVx);
	if(!CQIfocnVx) return;
	sq_SimpleMoveToNearMovablePos(CQIfocnVx, 800);
	return;
}

function isEnd_appendage_NeckUpScythe(CQ71gudtavR)
{
	if(!CQ71gudtavR) return false;
	local CQrJFGPc = CQ71gudtavR.getTimer().Get();
	return false;
}

function drawAppend_appendage_NeckUpScythe(CQCsb4eCrV, CQcrNzkOKcKp, CQAvtW1eb, CQdg9DS6PXM, CQy3P1rL)
{
	if(!CQCsb4eCrV) return;
	local CQNL9k6ais = CQCsb4eCrV.getParent();
	if(!CQNL9k6ais)
	{
		CQCsb4eCrV.setValid(false);
		return;
	}
	
	return;
}
