
function sq_AddFunctionName(CQOFfYyOmD)
{
	CQOFfYyOmD.sq_AddFunctionName("drawAppend", "drawAppend_appendage_Veteran")
	CQOFfYyOmD.sq_AddFunctionName("proc", "proc_appendage_Veteran")
	CQOFfYyOmD.sq_AddFunctionName("onStart", "onStart_appendage_Veteran")
	CQOFfYyOmD.sq_AddFunctionName("onEnd", "onEnd_appendage_Veteran")
	CQOFfYyOmD.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Veteran")
}

function onVaildTimeEnd_appendage_Veteran(CQVIOVxL)
{
	if(!CQVIOVxL) return;

	local CQhQkdJ = CQVIOVxL.getParent();
	local CQwt84j = CQVIOVxL.getSource();

	if(!CQwt84j || !CQhQkdJ) {
		CQVIOVxL.setValid(false);
		return;
	}

}

function proc_appendage_Veteran(CQ3CKAr)
{
	if(!CQ3CKAr)	return;
	local CQqSmNTHu = CQ3CKAr.getParent();
	if(!CQqSmNTHu)
	{
		CQ3CKAr.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Veteran(CQKi2h2oCFO)
{
	if(!CQKi2h2oCFO)	return;
	local CQTmoqig = CQKi2h2oCFO.getParent();
	
	return;
}

function onEnd_appendage_Veteran(CQsT2IYMDb)
{
	if(!CQsT2IYMDb)	return;
	
	local CQ67oV7 = CQsT2IYMDb.getParent();
	CQ67oV7 = sq_GetCNRDObjectToActiveObject(CQ67oV7);
	if(!CQ67oV7) return;
	
	if(!CQ67oV7.isMovablePos(CQ67oV7.getXPos(), CQ67oV7.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ67oV7,200);
	return;
}

function drawAppend_appendage_Veteran(CQeVRfKvE, CQXDDUodMcr, CQxFvavV, CQPpBZVtK7, CQ9Qt9O)
{
	if(!CQeVRfKvE) return;
	local CQtx8vQ7P = CQeVRfKvE.getParent();
	if(!CQtx8vQ7P)
	{
		CQeVRfKvE.setValid(false);
		return;
	}
	
	return;
}
