
function sq_AddFunctionName(CQPi4MBH4cLCit)
{
	CQPi4MBH4cLCit.sq_AddFunctionName("proc", "proc_appendage_OldFashioned")
	CQPi4MBH4cLCit.sq_AddFunctionName("onStart", "onStart_appendage_OldFashioned")
	CQPi4MBH4cLCit.sq_AddFunctionName("onEnd", "onEnd_appendage_OldFashioned")
	CQPi4MBH4cLCit.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_OldFashioned")
}

function onVaildTimeEnd_appendage_OldFashioned(CQ9mphOouPq)
{
	if(!CQ9mphOouPq) return;

	local CQtThQQbC71Em = CQ9mphOouPq.getParent();
	local CQB7GOhMTw = CQ9mphOouPq.getSource();

	if(!CQB7GOhMTw || !CQtThQQbC71Em) {
		CQ9mphOouPq.setValid(false);
		return;
	}

}

function proc_appendage_OldFashioned(CQvVhVFDFs8v)
{
	if(!CQvVhVFDFs8v)	return;
	local CQDDFRtv95IhvY = CQvVhVFDFs8v.getParent();
	local CQRGbmzdwqk = CQvVhVFDFs8v.getSource();
	if(!CQRGbmzdwqk || !CQDDFRtv95IhvY) {
		CQvVhVFDFs8v.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_OldFashioned(CQuENa4V1EGV)
{
	if(!CQuENa4V1EGV)	return;
	local CQMwyXGtY2vFz6 = CQuENa4V1EGV.getParent();
	
	return;
}

function onEnd_appendage_OldFashioned(CQnxdduxLUC)
{
	if(!CQnxdduxLUC)	return;
	
	local CQGdPbd7hFeIx = CQnxdduxLUC.getParent();
	CQGdPbd7hFeIx = sq_GetCNRDObjectToActiveObject(CQGdPbd7hFeIx);
	if(!CQGdPbd7hFeIx) return;
	
	if(!CQGdPbd7hFeIx.isMovablePos(CQGdPbd7hFeIx.getXPos(), CQGdPbd7hFeIx.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQGdPbd7hFeIx,200);
	return;
}
