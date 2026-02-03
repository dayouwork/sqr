
function sq_AddFunctionName(CQcBgDCcZCs)
{
	CQcBgDCcZCs.sq_AddFunctionName("drawAppend", "drawAppend_appendage_HelixSpear")
	CQcBgDCcZCs.sq_AddFunctionName("proc", "proc_appendage_HelixSpear")
	CQcBgDCcZCs.sq_AddFunctionName("onStart", "onStart_appendage_HelixSpear")
	CQcBgDCcZCs.sq_AddFunctionName("onEnd", "onEnd_appendage_HelixSpear")
	CQcBgDCcZCs.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_HelixSpear")
}

function onVaildTimeEnd_appendage_HelixSpear(CQAFF2e)
{
	if(!CQAFF2e) return;

	local CQdpbkkZS = CQAFF2e.getParent();
	local CQyQBe1e64Y = CQAFF2e.getSource();

	if(!CQyQBe1e64Y || !CQdpbkkZS) {
		CQAFF2e.setValid(false);
		return;
	}

}

function proc_appendage_HelixSpear(CQI1sNLwJRJ)
{
	if(!CQI1sNLwJRJ)	return;
	local CQjDMW1LJ = CQI1sNLwJRJ.getParent();
	if(!CQjDMW1LJ)
	{
		CQI1sNLwJRJ.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_HelixSpear(CQFdPhT)
{
	if(!CQFdPhT)	return;
	local CQgM9QJqH = CQFdPhT.getParent();
	
	return;
}

function onEnd_appendage_HelixSpear(CQoHOIi3fod)
{
	if(!CQoHOIi3fod)	return;
	
	local CQ2azVvH = CQoHOIi3fod.getParent();
	CQ2azVvH = sq_GetCNRDObjectToActiveObject(CQ2azVvH);
	if(!CQ2azVvH) return;
	
	if(!CQ2azVvH.isMovablePos(CQ2azVvH.getXPos(), CQ2azVvH.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ2azVvH,200);
	return;
}

function drawAppend_appendage_HelixSpear(CQmeZf8o3v, CQJcwUL, CQkf5apMX, CQa2EZgDkcN, CQZKj9Bb)
{
	if(!CQmeZf8o3v) return;
	local CQzIEbO = CQmeZf8o3v.getParent();
	if(!CQzIEbO)
	{
		CQmeZf8o3v.setValid(false);
		return;
	}
	
	return;
}
