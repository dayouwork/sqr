
function sq_AddFunctionName(CQ5ZTnEeOL)
{
	CQ5ZTnEeOL.sq_AddFunctionName("drawAppend", "drawAppend_appendage_HuntersMoveset")
	CQ5ZTnEeOL.sq_AddFunctionName("proc", "proc_appendage_HuntersMoveset")
	CQ5ZTnEeOL.sq_AddFunctionName("onStart", "onStart_appendage_HuntersMoveset")
	CQ5ZTnEeOL.sq_AddFunctionName("onEnd", "onEnd_appendage_HuntersMoveset")
	CQ5ZTnEeOL.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_HuntersMoveset")
}

function onVaildTimeEnd_appendage_HuntersMoveset(CQwPKpn)
{
	if(!CQwPKpn) return;

	local CQZyqLMLy = CQwPKpn.getParent();
	local CQzn38AaX2C = CQwPKpn.getSource();

	if(!CQzn38AaX2C || !CQZyqLMLy) {
		CQwPKpn.setValid(false);
		return;
	}

}

function proc_appendage_HuntersMoveset(CQOkoYeT)
{
	if(!CQOkoYeT)	return;
	local CQV62ik3Di = CQOkoYeT.getParent();
	if(!CQV62ik3Di)
	{
		CQOkoYeT.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_HuntersMoveset(CQYCoH1Hz)
{
	if(!CQYCoH1Hz)	return;
	local CQSSg5SmEvf = CQYCoH1Hz.getParent();
	appendage_onStart_HuntersMoveset(CQYCoH1Hz);
	return;
}

function onEnd_appendage_HuntersMoveset(CQfiFxch)
{
	if(!CQfiFxch)	return;
	
	local CQumvt6MrV = CQfiFxch.getParent();
	CQumvt6MrV = sq_GetCNRDObjectToActiveObject(CQumvt6MrV);
	if(!CQumvt6MrV) return;
	
	if(!CQumvt6MrV.isMovablePos(CQumvt6MrV.getXPos(), CQumvt6MrV.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQumvt6MrV,200);
	return;
}

function drawAppend_appendage_HuntersMoveset(CQMTBFJ, CQn7t3ibg, CQGV9TvNPXN, CQhDtr8S, CQpo8AItns)
{
	if(!CQMTBFJ) return;
	local CQ3pOMq = CQMTBFJ.getParent();
	if(!CQ3pOMq)
	{
		CQMTBFJ.setValid(false);
		return;
	}
	
	return;
}
