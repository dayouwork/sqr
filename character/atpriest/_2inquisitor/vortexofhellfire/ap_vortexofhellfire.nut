
function sq_AddFunctionName(CQZVUjkj)
{
	CQZVUjkj.sq_AddFunctionName("drawAppend", "drawAppend_appendage_VortexOfHellFire")
	CQZVUjkj.sq_AddFunctionName("proc", "proc_appendage_VortexOfHellFire")
	CQZVUjkj.sq_AddFunctionName("onStart", "onStart_appendage_VortexOfHellFire")
	CQZVUjkj.sq_AddFunctionName("onEnd", "onEnd_appendage_VortexOfHellFire")
	CQZVUjkj.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_VortexOfHellFire")
}

function onVaildTimeEnd_appendage_VortexOfHellFire(CQzDMQ11Sp)
{
	if(!CQzDMQ11Sp) return;

	local CQOouODF71uo = CQzDMQ11Sp.getParent();
	local CQVqfVWnp = CQzDMQ11Sp.getSource();

	if(!CQVqfVWnp || !CQOouODF71uo) {
		CQzDMQ11Sp.setValid(false);
		return;
	}

}

function proc_appendage_VortexOfHellFire(CQYlSR7R)
{
	if(!CQYlSR7R)	return;
	local CQS8fmKBxN = CQYlSR7R.getParent();
	if(!CQS8fmKBxN)
	{
		CQYlSR7R.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_VortexOfHellFire(CQfNAaoyJYH3)
{
	
}

function onStart_appendage_VortexOfHellFire(CQuGcXvYR)
{
	if(!CQuGcXvYR)	return;
	local CQMECd88rCV = CQuGcXvYR.getParent();
	appendage_onStart_VortexOfHellFire(CQuGcXvYR);
	return;
}

function onEnd_appendage_VortexOfHellFire(CQnwrbLP)
{
	if(!CQnwrbLP)	return;
	
	local CQGx6pqrbr = CQnwrbLP.getParent();
	CQGx6pqrbr = sq_GetCNRDObjectToActiveObject(CQGx6pqrbr);
	if(!CQGx6pqrbr) return;
	
	if(!CQGx6pqrbr.isMovablePos(CQGx6pqrbr.getXPos(), CQGx6pqrbr.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQGx6pqrbr,200);
	return;
}

function drawAppend_appendage_VortexOfHellFire(CQhdsLglPZpc, CQpfT7NZk, CQ31sYPsiaA, CQqJTuwl, CQKsJHj4Qj)
{
	if(!CQhdsLglPZpc) return;
	local CQTrm5GJGomF = CQhdsLglPZpc.getParent();
	if(!CQTrm5GJGomF)
	{
		CQhdsLglPZpc.setValid(false);
		return;
	}
	
	return;
}
