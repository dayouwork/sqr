
function sq_AddFunctionName(CQTmJkIbQ)
{
	CQTmJkIbQ.sq_AddFunctionName("proc", "proc_appendage_MiracleChineTar")
	CQTmJkIbQ.sq_AddFunctionName("onStart", "onStart_appendage_MiracleChineTar")
	CQTmJkIbQ.sq_AddFunctionName("onEnd", "onEnd_appendage_MiracleChineTar")
}

function proc_appendage_MiracleChineTar(CQsTmeqdMjm)
{
	if(!CQsTmeqdMjm)	return;
	local CQ671AhV = CQsTmeqdMjm.getParent();
	local CQeVUNFts1 = CQsTmeqdMjm.getSource();
	if(!CQ671AhV || !CQeVUNFts1)
	{
		CQsTmeqdMjm.setValid(false);
		return;
	}
	if(CQeVUNFts1.getState() != STATE_MIRACLECHINE)
		CQsTmeqdMjm.setValid(false);
	return;
}

function onEnd_appendage_MiracleChineTar(CQXD1htcgg8Y)
{
	if(!CQXD1htcgg8Y)	return;
	CQXD1htcgg8Y.sq_DeleteAppendages();
	return;
}


function onStart_appendage_MiracleChineTar(CQxoiqz7t)
{
	if(!CQxoiqz7t)	return;
	local CQPqfI4O5Bj = CQxoiqz7t.getParent();
	
	return;
}
