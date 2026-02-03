
function sq_AddFunctionName(CQilyHmTyOgo)
{
	CQilyHmTyOgo.sq_AddFunctionName("drawAppend", "drawAppend_appendage_CutInDash")
	CQilyHmTyOgo.sq_AddFunctionName("proc", "proc_appendage_CutInDash")
	CQilyHmTyOgo.sq_AddFunctionName("onStart", "onStart_appendage_CutInDash")
	CQilyHmTyOgo.sq_AddFunctionName("onEnd", "onEnd_appendage_CutInDash")
	CQilyHmTyOgo.sq_AddFunctionName("isEnd", "isEnd_appendage_CutInDash")
}

function proc_appendage_CutInDash(CQ189513X)
{
	if(!CQ189513X)	return;
	local CQUBPxSEmlc = CQ189513X.getParent();
	if(!CQUBPxSEmlc)
	{
		CQ189513X.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_CutInDash(CQHF9trm)
{
	
}

function onStart_appendage_CutInDash(CQjpPFTgz4)
{
	if(!CQjpPFTgz4)	return;
	local CQEQx32Gpk2X = CQjpPFTgz4.getParent();
	appendage_onStart_CutInDash(CQjpPFTgz4);
	return;
}

function onEnd_appendage_CutInDash(CQ4xZTDiN)
{
	if(!CQ4xZTDiN)	return;
	
	local CQQdwrvRe29 = CQ4xZTDiN.getParent();
	CQQdwrvRe29 = sq_GetCNRDObjectToActiveObject(CQQdwrvRe29);
	if(!CQQdwrvRe29) return;
	sq_SimpleMoveToNearMovablePos(CQQdwrvRe29, 800);
	return;
}

function isEnd_appendage_CutInDash(CQLM5S8N)
{
	if(!CQLM5S8N) return false;
	local CQlHaMLSRi = CQLM5S8N.getTimer().Get();
	return false;
}

function drawAppend_appendage_CutInDash(CQIJkjpYONHb, CQ7sEQb94, CQrrjO9CuAV, CQCYHBOW, CQdRURQzTc)
{
	if(!CQIJkjpYONHb) return;
	local CQy2Mmh6F = CQIJkjpYONHb.getParent();
	if(!CQy2Mmh6F)
	{
		CQIJkjpYONHb.setValid(false);
		return;
	}
	
	return;
}
