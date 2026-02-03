
function sq_AddFunctionName(CQiKIxPio3CBMq)
{
	CQiKIxPio3CBMq.sq_AddFunctionName("proc", "proc_appendage_NearBlow")
	CQiKIxPio3CBMq.sq_AddFunctionName("onStart", "onStart_appendage_NearBlow")
	CQiKIxPio3CBMq.sq_AddFunctionName("onEnd", "onEnd_appendage_NearBlow")
}

function onStart_appendage_NearBlow(CQ1ITtwb9Ue)
{
	if(!CQ1ITtwb9Ue)	return;
	local CQUWKFjfwF4s1 = CQ1ITtwb9Ue.getParent();
	
	return;
}

function proc_appendage_NearBlow(CQHvT2MSGf)
{
	if(!CQHvT2MSGf)	return;
	local CQjgKTytcbYn = CQHvT2MSGf.getParent();
	local CQE3qrxcsSCkVm = CQHvT2MSGf.getSource();
	CQE3qrxcsSCkVm = sq_GetCNRDObjectToSQRCharacter(CQE3qrxcsSCkVm);
	if(!CQE3qrxcsSCkVm || !CQjgKTytcbYn) {
		CQHvT2MSGf.setValid(false);
		return;
	}
	if(CQE3qrxcsSCkVm.getState() != STATE_NEARBLOW)
		CQHvT2MSGf.setValid(false);
	return;
}

function onEnd_appendage_NearBlow(CQDucFg9k4jNT4)
{
	if(!CQDucFg9k4jNT4)	return;
	CQDucFg9k4jNT4.sq_DeleteAppendages();
	local CQxYQtxOm2io = CQDucFg9k4jNT4.getParent();
	CQxYQtxOm2io = sq_GetCNRDObjectToActiveObject(CQxYQtxOm2io);
	if(!CQxYQtxOm2io) return;
	
	if(!CQxYQtxOm2io.isMovablePos(CQxYQtxOm2io.getXPos(), CQxYQtxOm2io.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQxYQtxOm2io,200);
	return;
}
