
function sq_AddFunctionName(CQn13VFbL2YH)
{
	CQn13VFbL2YH.sq_AddFunctionName("drawAppend", "drawAppend_appendage_SaintFlash")
	CQn13VFbL2YH.sq_AddFunctionName("proc", "proc_appendage_SaintFlash")
	CQn13VFbL2YH.sq_AddFunctionName("onStart", "onStart_appendage_SaintFlash")
	CQn13VFbL2YH.sq_AddFunctionName("onEnd", "onEnd_appendage_SaintFlash")
	CQn13VFbL2YH.sq_AddFunctionName("isEnd", "isEnd_appendage_SaintFlash")
}

function appendage_onStart_SaintFlash(CQGKoRtfn)
{
	
}

function onStart_appendage_SaintFlash(CQhIgmzBAoQ)
{
	if(!CQhIgmzBAoQ)	return;
	local CQpWFaLt = CQhIgmzBAoQ.getParent();
	appendage_onStart_SaintFlash(CQhIgmzBAoQ);
	return;
}

function proc_appendage_SaintFlash(CQ3vbXpcov)
{
	if(!CQ3vbXpcov)	return;
	local CQqbNdb8Bydz = CQ3vbXpcov.getParent();
	local CQKhvbdOw = CQ3vbXpcov.getSource()
	if(!CQqbNdb8Bydz || !CQKhvbdOw)
	{
		CQ3vbXpcov.setValid(false);
		return;
	}
	if(!CQqbNdb8Bydz.isMovablePos(CQqbNdb8Bydz.getXPos(), CQqbNdb8Bydz.getYPos()))
	{
		CQ3vbXpcov.setValid(false);
		sq_SimpleMoveToNearMovablePos(CQqbNdb8Bydz, 800);
	}
	return;
}

function onEnd_appendage_SaintFlash(CQT4BpXeHcT)
{
	if(!CQT4BpXeHcT)	return;
	local CQsZt3al = CQT4BpXeHcT.getParent();
	CQsZt3al = sq_GetCNRDObjectToActiveObject(CQsZt3al);
	if(!CQsZt3al) return;
	if(!CQsZt3al.isMovablePos(CQsZt3al.getXPos(), CQsZt3al.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQsZt3al, 800);
	
	return;
}


function isEnd_appendage_SaintFlash(CQ6P9ljLsX)
{
	if(!CQ6P9ljLsX) return false;
	local CQeyPWMa2zBi = CQ6P9ljLsX.getTimer().Get();
	return false;
}

function drawAppend_appendage_SaintFlash(CQXnzSAqv, CQxjZ1e3Z46, CQP5wkkH, CQ9XZw1oSE, CQvAQPuh7)
{
	if(!CQXnzSAqv) return;
	local CQDi4NYMqnx = CQXnzSAqv.getParent();
	if(!CQDi4NYMqnx)
	{
		CQXnzSAqv.setValid(false);
		return;
	}
	
	return;
}
