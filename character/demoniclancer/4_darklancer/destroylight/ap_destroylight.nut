
function sq_AddFunctionName(CQMgHP9rve)
{
	CQMgHP9rve.sq_AddFunctionName("proc", "proc_appendage_DestroyLight")
	CQMgHP9rve.sq_AddFunctionName("onStart", "onStart_appendage_DestroyLight")
	CQMgHP9rve.sq_AddFunctionName("onEnd", "onEnd_appendage_DestroyLight")
}

function onStart_appendage_DestroyLight(CQ3CtxZKUb)
{
	if(!CQ3CtxZKUb)	return;
	local CQxL6WUjJ = CQ3CtxZKUb.getParent();
	
	return;
}


function proc_appendage_DestroyLight(CQuBBmGjW)
{
	if(!CQuBBmGjW)	return;
	local CQ9cI862f = CQuBBmGjW.getParent();
	local CQtfTYJGrxr = CQuBBmGjW.getSource();
	if(!CQ9cI862f || !CQtfTYJGrxr)
	{
		CQuBBmGjW.setValid(false);
		return;
	}
	if(CQuBBmGjW.getTimer().Get() < 300) return;
	if(CQtfTYJGrxr.getState() != STATE_DESTROYLIGHT)
		CQuBBmGjW.setValid(false);
	
	return;
}

function onEnd_appendage_DestroyLight(CQB1siiU)
{
	if(!CQB1siiU)	return;
	destroyObjectByVar(CQB1siiU, "Pool");
	local CQvJTHYRvZ = CQB1siiU.getParent();
	CQvJTHYRvZ = sq_GetCNRDObjectToActiveObject(CQvJTHYRvZ);
	if(!CQvJTHYRvZ) return;
	
	local CQDsK5C = sq_GetCNRDObjectToActiveObject(CQvJTHYRvZ);
	sq_IntVectorClear(sq_GetGlobalIntVector());
	sq_IntVectorPush(sq_GetGlobalIntVector(), CQDsK5C.getDirection());
	sq_IntVectorPush(sq_GetGlobalIntVector(), 0);		
	sq_IntVectorPush(sq_GetGlobalIntVector(), DOWN_PARAM_TYPE_FORCE);
	sq_IntVectorPush(sq_GetGlobalIntVector(), 200);		
	sq_IntVectorPush(sq_GetGlobalIntVector(), 210);		
	sq_AddSetStatePacketActiveObject(CQDsK5C,STATE_DOWN, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
	
	if(!CQvJTHYRvZ.isMovablePos(CQvJTHYRvZ.getXPos(), CQvJTHYRvZ.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQvJTHYRvZ,200);
	return;
}
