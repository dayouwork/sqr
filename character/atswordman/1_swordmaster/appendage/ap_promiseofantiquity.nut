
function sq_AddFunctionName(CQRumbfQH83Y)
{
	CQRumbfQH83Y.sq_AddFunctionName("proc", "proc_appendage_PromiseOfAntiquity")
	CQRumbfQH83Y.sq_AddFunctionName("onStart", "onStart_appendage_PromiseOfAntiquity")
	CQRumbfQH83Y.sq_AddFunctionName("onEnd", "onEnd_appendage_PromiseOfAntiquity")
	CQRumbfQH83Y.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_PromiseOfAntiquity")
}

function onVaildTimeEnd_appendage_PromiseOfAntiquity(CQiU2pCkfcih1H)
{
	if(!CQiU2pCkfcih1H) return;

	local CQ1koLs2rOd = CQiU2pCkfcih1H.getParent();
	local CQU627kp36PCJ = CQiU2pCkfcih1H.getSource();

	if(!CQU627kp36PCJ || !CQ1koLs2rOd) {
		CQiU2pCkfcih1H.setValid(false);
		return;
	}

}

function proc_appendage_PromiseOfAntiquity(CQH7iY1UbQ)
{
	if(!CQH7iY1UbQ)	return;
	local CQjVRiSRXsJE = CQH7iY1UbQ.getParent();
	local CQEDDHrFk4nsFo = CQH7iY1UbQ.getSource();
	if(!CQEDDHrFk4nsFo || !CQjVRiSRXsJE) {
		CQH7iY1UbQ.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_PromiseOfAntiquity(CQ4ov5TuumB)
{
	if(!CQ4ov5TuumB)	return;
	local CQQqBx3Y7EWnG = CQ4ov5TuumB.getParent();
	
	return;
}

function onEnd_appendage_PromiseOfAntiquity(CQLzWtoBq2)
{
	if(!CQLzWtoBq2)	return;
	
	local CQ798FvAFnE7H5 = CQLzWtoBq2.getParent();
	CQ798FvAFnE7H5 = sq_GetCNRDObjectToActiveObject(CQ798FvAFnE7H5);
	if(!CQ798FvAFnE7H5) return;
	
	if(!CQ798FvAFnE7H5.isMovablePos(CQ798FvAFnE7H5.getXPos(), CQ798FvAFnE7H5.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ798FvAFnE7H5,200);
	return;
}
