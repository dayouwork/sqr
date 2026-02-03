
function sq_AddFunctionName(CQ1o55F)
{
	CQ1o55F.sq_AddFunctionName("proc", "proc_appendage_SpiralRush")
	CQ1o55F.sq_AddFunctionName("onStart", "onStart_appendage_SpiralRush")
	CQ1o55F.sq_AddFunctionName("onEnd", "onEnd_appendage_SpiralRush")
	CQ1o55F.sq_AddFunctionName("onStartMap", "onStartMap_appendage_SpiralRush")
}

function onStartMap_appendage_SpiralRush(CQUqaxtWs)
{
	if(!CQUqaxtWs) return;
	CQUqaxtWs.setValid(false);
	return;
}

function proc_appendage_SpiralRush(CQHlkyzx2qU)
{
	if(!CQHlkyzx2qU)	return;
	local CQj8JF46 = CQHlkyzx2qU.getParent();
	if(!CQj8JF46)
	{
		CQHlkyzx2qU.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_SpiralRush(CQE9U3pIZh)
{
	if(!CQE9U3pIZh)	return;
	local CQ4M1lb = CQE9U3pIZh.getParent();
	
	return;
}

function onEnd_appendage_SpiralRush(CQQHir9Tu)
{
	if(!CQQHir9Tu)	return;
	
	local CQLaRSXK7fh = CQQHir9Tu.getParent();
	CQLaRSXK7fh = sq_GetCNRDObjectToActiveObject(CQLaRSXK7fh);
	if(!CQLaRSXK7fh) return;
	
	if(!CQLaRSXK7fh.isMovablePos(CQLaRSXK7fh.getXPos(), CQLaRSXK7fh.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQLaRSXK7fh,200);
	return;
}
