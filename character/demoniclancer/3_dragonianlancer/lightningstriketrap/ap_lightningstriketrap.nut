
function sq_AddFunctionName(CQw7Uy4i)
{
	CQw7Uy4i.sq_AddFunctionName("proc", "proc_appendage_LightningStrikeTrap")
	CQw7Uy4i.sq_AddFunctionName("onStart", "onStart_appendage_LightningStrikeTrap")
	CQw7Uy4i.sq_AddFunctionName("onEnd", "onEnd_appendage_LightningStrikeTrap")
}

function proc_appendage_LightningStrikeTrap(CQ3wNjcb)
{
	if(!CQ3wNjcb)	return;
	local CQqctw6ffj = CQ3wNjcb.getParent();
	if(!CQqctw6ffj)
	{
		CQ3wNjcb.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_LightningStrikeTrap(CQKf9PJ)
{
	if(!CQKf9PJ)	return;
	local CQT1PBit3 = CQKf9PJ.getParent();
	
	return;
}

function onEnd_appendage_LightningStrikeTrap(CQsJxgfcbgA)
{
	if(!CQsJxgfcbgA)	return;
	
	local CQ6KXqC8 = CQsJxgfcbgA.getParent();
	CQ6KXqC8 = sq_GetCNRDObjectToActiveObject(CQ6KXqC8);
	if(!CQ6KXqC8) return;
	
	if(!CQ6KXqC8.isMovablePos(CQ6KXqC8.getXPos(), CQ6KXqC8.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ6KXqC8,200);
	return;
}
