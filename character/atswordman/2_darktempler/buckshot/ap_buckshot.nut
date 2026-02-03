
function sq_AddFunctionName(CQgdJgVNnPcRYd)
{
	CQgdJgVNnPcRYd.sq_AddFunctionName("proc", "proc_appendage_BuckShot")
	CQgdJgVNnPcRYd.sq_AddFunctionName("onStart", "onStart_appendage_BuckShot")
	CQgdJgVNnPcRYd.sq_AddFunctionName("onEnd", "onEnd_appendage_BuckShot")
	CQgdJgVNnPcRYd.sq_AddFunctionName("drawAppend", "drawAppend_appendage_BuckShot")
}

function proc_appendage_BuckShot(CQoMjqISACZ)
{
	if(!CQoMjqISACZ)	return;
	local CQJHHITWTz = CQoMjqISACZ.getParent();
	local CQkaUC29oI2S = CQoMjqISACZ.getSource();
	if(!CQkaUC29oI2S || !CQJHHITWTz) {
		CQoMjqISACZ.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_BuckShot(CQae1fDCB5uogi)
{
	if(!CQae1fDCB5uogi)	return;
	local CQ5ciUWIwT9 = CQae1fDCB5uogi.getParent();
	
	return;
}

function onEnd_appendage_BuckShot(CQwRfElzGEIc3)
{
	if(!CQwRfElzGEIc3)	return;
	
	local CQZ2SZ36c3 = CQwRfElzGEIc3.getParent();
	CQZ2SZ36c3 = sq_GetCNRDObjectToActiveObject(CQZ2SZ36c3);
	if(!CQZ2SZ36c3) return;
	
	return;
}
