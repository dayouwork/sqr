
function sq_AddFunctionName(CQsAeAHUSa)
{
	CQsAeAHUSa.sq_AddFunctionName("drawAppend", "drawAppend_appendage_HolyFlash")
	CQsAeAHUSa.sq_AddFunctionName("proc", "proc_appendage_HolyFlash")
	CQsAeAHUSa.sq_AddFunctionName("onStart", "onStart_appendage_HolyFlash")
	CQsAeAHUSa.sq_AddFunctionName("onEnd", "onEnd_appendage_HolyFlash")
	CQsAeAHUSa.sq_AddFunctionName("isEnd", "isEnd_appendage_HolyFlash")
}

function proc_appendage_HolyFlash(CQ6u6MuglKMs)
{
	if(!CQ6u6MuglKMs)	return;
	local CQeUwhdFp = CQ6u6MuglKMs.getParent();
	if(!CQeUwhdFp)
	{
		CQ6u6MuglKMs.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_HolyFlash(CQXk5QCudp8)
{
	
}

function onStart_appendage_HolyFlash(CQx6aIsv)
{
	if(!CQx6aIsv)	return;
	local CQPCkVmNJg = CQx6aIsv.getParent();
	appendage_onStart_HolyFlash(CQx6aIsv);
	return;
}

function onEnd_appendage_HolyFlash(CQ9SJRRAviFd)
{
	if(!CQ9SJRRAviFd)	return;
	
	local CQtoUUVWO = CQ9SJRRAviFd.getParent();
	CQtoUUVWO = sq_GetCNRDObjectToActiveObject(CQtoUUVWO);
	if(!CQtoUUVWO) return;
	sq_SimpleMoveToNearMovablePos(CQtoUUVWO, 800);
	return;
}

function isEnd_appendage_HolyFlash(CQBq1ar94fC)
{
	if(!CQBq1ar94fC) return false;
	local CQvliXTX = CQBq1ar94fC.getTimer().Get();
	return false;
}

function drawAppend_appendage_HolyFlash(CQD8192IXV, CQRBubDzmxom, CQiFfpW5D, CQ1GSKzK8ZP, CQjEY7LQEl)
{
	if(!CQD8192IXV) return;
	local CQEwVcpkMaJK = CQD8192IXV.getParent();
	if(!CQEwVcpkMaJK)
	{
		CQD8192IXV.setValid(false);
		return;
	}
	
	return;
}
