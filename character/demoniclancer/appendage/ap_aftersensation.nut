
function sq_AddFunctionName(CQ7d7hyLR)
{
	CQ7d7hyLR.sq_AddFunctionName("drawAppend", "drawAppend_appendage_AfterSensation")
	CQ7d7hyLR.sq_AddFunctionName("proc", "proc_appendage_AfterSensation")
	CQ7d7hyLR.sq_AddFunctionName("onStart", "onStart_appendage_AfterSensation")
	CQ7d7hyLR.sq_AddFunctionName("onEnd", "onEnd_appendage_AfterSensation")
	CQ7d7hyLR.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_AfterSensation")
}

function onVaildTimeEnd_appendage_AfterSensation(CQjrMsTs)
{
	if(!CQjrMsTs) return;

	local CQDl8kb = CQjrMsTs.getParent();
	local CQcaKVE3nk = CQjrMsTs.getSource();

	if(!CQcaKVE3nk || !CQDl8kb) {
		CQjrMsTs.setValid(false);
		return;
	}

}

function proc_appendage_AfterSensation(CQAeqfU)
{
	if(!CQAeqfU)	return;
	local CQdc3UfmT = CQAeqfU.getParent();
	if(!CQdc3UfmT)
	{
		CQAeqfU.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_AfterSensation(CQyfpEC3onT)
{
	if(!CQyfpEC3onT)	return;
	local CQF12ZsG = CQyfpEC3onT.getParent();
	appendage_onStart_AfterSensation(CQyfpEC3onT);
	return;
}

function onEnd_appendage_AfterSensation(CQgJo9k)
{
	if(!CQgJo9k)	return;
	
	local CQosgv1gH = CQgJo9k.getParent();
	CQosgv1gH = sq_GetCNRDObjectToActiveObject(CQosgv1gH);
	if(!CQosgv1gH) return;
	
	if(!CQosgv1gH.isMovablePos(CQosgv1gH.getXPos(), CQosgv1gH.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQosgv1gH,200);
	return;
}

function drawAppend_appendage_AfterSensation(CQ2rFoSNYAr, CQmYbKrS, CQJgB6Tvgx, CQk3tc3, CQaL9uoCZ)
{
	if(!CQ2rFoSNYAr) return;
	local CQ5OtGvWUlx = CQ2rFoSNYAr.getParent();
	if(!CQ5OtGvWUlx)
	{
		CQ2rFoSNYAr.setValid(false);
		return;
	}
	
	return;
}
