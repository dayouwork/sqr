
function sq_AddFunctionName(CQ8BpP2ren)
{
	CQ8BpP2ren.sq_AddFunctionName("proc", "proc_appendage_EncroachTarget")
	CQ8BpP2ren.sq_AddFunctionName("onStart", "onStart_appendage_EncroachTarget")
	CQ8BpP2ren.sq_AddFunctionName("onEnd", "onEnd_appendage_EncroachTarget")
	CQ8BpP2ren.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_EncroachTarget")
}

function onVaildTimeEnd_appendage_EncroachTarget(CQWFhND)
{
	if(!CQWFhND) return;

	local CQSpphYZvNS = CQWFhND.getParent();
	local CQfQhq7s = CQWFhND.getSource();

	if(!CQfQhq7s || !CQSpphYZvNS) {
		CQWFhND.setValid(false);
		return;
	}

}

function proc_appendage_EncroachTarget(CQuzFIKQ4A)
{
	if(!CQuzFIKQ4A)	return;
	local CQMxbVp = CQuzFIKQ4A.getParent();
	if(!CQMxbVp)
	{
		CQuzFIKQ4A.setValid(false);
		return;
	}
	
	return;
}

function onEnd_appendage_EncroachTarget(CQndNfbJX)
{
	if(!CQndNfbJX)	return;
	destroyObjectByVar(CQndNfbJX, "Pool");
	local CQGMyU9pmOy = CQndNfbJX.getParent();
	CQGMyU9pmOy = sq_GetCNRDObjectToActiveObject(CQGMyU9pmOy);
	if(!CQGMyU9pmOy) return;
	
	if(!CQGMyU9pmOy.isMovablePos(CQGMyU9pmOy.getXPos(), CQGMyU9pmOy.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQGMyU9pmOy,200);
	return;
}

function onStart_appendage_EncroachTarget(CQhHdEOh)
{
	if(!CQhHdEOh)	return;
	local CQpsPZQ18Q = CQhHdEOh.getParent();
	
	return;
}
