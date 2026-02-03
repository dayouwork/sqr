
function sq_AddFunctionName(CQV9VCyoFkI)
{
	CQV9VCyoFkI.sq_AddFunctionName("drawAppend", "drawAppend_appendage_EarthwormHunt")
	CQV9VCyoFkI.sq_AddFunctionName("proc", "proc_appendage_EarthwormHunt")
	CQV9VCyoFkI.sq_AddFunctionName("onStart", "onStart_appendage_EarthwormHunt")
	CQV9VCyoFkI.sq_AddFunctionName("onEnd", "onEnd_appendage_EarthwormHunt")
	CQV9VCyoFkI.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_EarthwormHunt")
}

function onVaildTimeEnd_appendage_EarthwormHunt(CQYNWfxh)
{
	if(!CQYNWfxh) return;

	local CQSG8n51a2 = CQYNWfxh.getParent();
	local CQfEIEH = CQYNWfxh.getSource();

	if(!CQfEIEH || !CQSG8n51a2) {
		CQYNWfxh.setValid(false);
		return;
	}

}

function proc_appendage_EarthwormHunt(CQuwlZubW)
{
	if(!CQuwlZubW)	return;
	local CQMxL8cfLMe = CQuwlZubW.getParent();
	if(!CQMxL8cfLMe)
	{
		CQuwlZubW.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_EarthwormHunt(CQndQvXS)
{
	if(!CQndQvXS)	return;
	local CQGMLoatPy = CQndQvXS.getParent();
	
	return;
}

function onEnd_appendage_EarthwormHunt(CQhJqJU)
{
	if(!CQhJqJU)	return;
	
	local CQps36RCU = CQhJqJU.getParent();
	CQps36RCU = sq_GetCNRDObjectToActiveObject(CQps36RCU);
	if(!CQps36RCU) return;
	
	if(!CQps36RCU.isMovablePos(CQps36RCU.getXPos(), CQps36RCU.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQps36RCU,200);
	return;
}

function drawAppend_appendage_EarthwormHunt(CQ3rpcVOVOz, CQqYhyIe, CQKvGMT6pl, CQ6gbh2, CQe3NQDae4t)
{
	if(!CQ3rpcVOVOz) return;
	local CQXLbOWT = CQ3rpcVOVOz.getParent();
	if(!CQXLbOWT)
	{
		CQ3rpcVOVOz.setValid(false);
		return;
	}
	
	return;
}
