
function sq_AddFunctionName(CQEf7D77kM1Y)
{
	CQEf7D77kM1Y.sq_AddFunctionName("proc", "proc_appendage_JackCatch")
	CQEf7D77kM1Y.sq_AddFunctionName("onStart", "onStart_appendage_JackCatch")
	CQEf7D77kM1Y.sq_AddFunctionName("onEnd", "onEnd_appendage_JackCatch")
	CQEf7D77kM1Y.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_JackCatch")
}

function onVaildTimeEnd_appendage_JackCatch(CQ41s1sZDvuhZ5)
{
	if(!CQ41s1sZDvuhZ5) return;

	local CQQJTkme8y9 = CQ41s1sZDvuhZ5.getParent();
	local CQLsKwRTqVICX = CQ41s1sZDvuhZ5.getSource();

	if(!CQLsKwRTqVICX || !CQQJTkme8y9) {
		CQ41s1sZDvuhZ5.setValid(false);
		return;
	}

}

function proc_appendage_JackCatch(CQlrqPV4Nc)
{
	if(!CQlrqPV4Nc)	return;
	local CQIY3NIaxOHE = CQlrqPV4Nc.getParent();
	local CQ7RmgqmJXbeJ4 = CQlrqPV4Nc.getSource();
	if(!CQ7RmgqmJXbeJ4 || !CQIY3NIaxOHE) {
		CQlrqPV4Nc.setValid(false);
		return;
	}
	if(CQ7RmgqmJXbeJ4.getState() == 12)
		CQlrqPV4Nc.setValid(false);
	
	return;
}


function onStart_appendage_JackCatch(CQr22q2hRlV)
{
	if(!CQr22q2hRlV)	return;
	local CQCKoIDHWsenI = CQr22q2hRlV.getParent();
	
	return;
}

function onEnd_appendage_JackCatch(CQcIgCWo4L)
{
	if(!CQcIgCWo4L)	return;
	
	local CQAWFfzbnkp7 = CQcIgCWo4L.getParent();
	CQAWFfzbnkp7 = sq_GetCNRDObjectToActiveObject(CQAWFfzbnkp7);
	if(!CQAWFfzbnkp7) return;
	
	if(!CQAWFfzbnkp7.isMovablePos(CQAWFfzbnkp7.getXPos(), CQAWFfzbnkp7.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQAWFfzbnkp7,200);
	return;
}
