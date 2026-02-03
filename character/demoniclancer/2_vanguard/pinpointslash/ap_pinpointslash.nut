
function sq_AddFunctionName(CQ2rhOfaeO)
{
	CQ2rhOfaeO.sq_AddFunctionName("drawAppend", "drawAppend_appendage_PinPointSlash")
	CQ2rhOfaeO.sq_AddFunctionName("proc", "proc_appendage_PinPointSlash")
	CQ2rhOfaeO.sq_AddFunctionName("onStart", "onStart_appendage_PinPointSlash")
	CQ2rhOfaeO.sq_AddFunctionName("onEnd", "onEnd_appendage_PinPointSlash")
	CQ2rhOfaeO.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_PinPointSlash")
}

function onVaildTimeEnd_appendage_PinPointSlash(CQmYFVC)
{
	if(!CQmYFVC) return;

	local CQJRbRsjf = CQmYFVC.getParent();
	local CQk2NmmHIK8 = CQmYFVC.getSource();

	if(!CQk2NmmHIK8 || !CQJRbRsjf) {
		CQmYFVC.setValid(false);
		return;
	}

}

function proc_appendage_PinPointSlash(CQaKyaRo)
{
	if(!CQaKyaRo)	return;
	local CQ5O9XSnbm = CQaKyaRo.getParent();
	if(!CQ5O9XSnbm)
	{
		CQaKyaRo.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_PinPointSlash(CQwttdr)
{
	if(!CQwttdr)	return;
	local CQZy9bTDk = CQwttdr.getParent();
	
	return;
}

function onEnd_appendage_PinPointSlash(CQznPp2yinC)
{
	if(!CQznPp2yinC)	return;
	
	local CQOjxLDf = CQznPp2yinC.getParent();
	CQOjxLDf = sq_GetCNRDObjectToActiveObject(CQOjxLDf);
	if(!CQOjxLDf) return;
	
	if(!CQOjxLDf.isMovablePos(CQOjxLDf.getXPos(), CQOjxLDf.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQOjxLDf,200);
	return;
}

function drawAppend_appendage_PinPointSlash(CQ85Z7tVQf, CQWXwY8, CQVA5uLcc, CQYuaHp7a8P, CQSU55bO)
{
	if(!CQ85Z7tVQf) return;
	local CQfkEz9eWO = CQ85Z7tVQf.getParent();
	if(!CQfkEz9eWO)
	{
		CQ85Z7tVQf.setValid(false);
		return;
	}
	
	return;
}
