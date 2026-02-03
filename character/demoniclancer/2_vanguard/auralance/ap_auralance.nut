
function sq_AddFunctionName(CQ1IjL7iJ)
{
	CQ1IjL7iJ.sq_AddFunctionName("proc", "proc_appendage_AuraLance")
	CQ1IjL7iJ.sq_AddFunctionName("onStart", "onStart_appendage_AuraLance")
	CQ1IjL7iJ.sq_AddFunctionName("onEnd", "onEnd_appendage_AuraLance")
}

function proc_appendage_AuraLance(CQUWH8KbRSm)
{
	if(!CQUWH8KbRSm)	return;
	local CQHvUvmf = CQUWH8KbRSm.getParent();
	if(!CQHvUvmf)
	{
		CQUWH8KbRSm.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_AuraLance(CQjhMigS3Y)
{
	if(!CQjhMigS3Y)	return;
	local CQE4uJB = CQjhMigS3Y.getParent();
	
	return;
}

function onEnd_appendage_AuraLance(CQ3Zf5Oc)
{
	if(!CQ3Zf5Oc)	return;
	
	local CQqPSxQCkw = CQ3Zf5Oc.getParent();
	CQqPSxQCkw = sq_GetCNRDObjectToActiveObject(CQqPSxQCkw);
	if(!CQqPSxQCkw) return;
	
	if(!CQqPSxQCkw.isMovablePos(CQqPSxQCkw.getXPos(), CQqPSxQCkw.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQqPSxQCkw,200);
	return;
}
