
function sq_AddFunctionName(CQp9vpNLNIr)
{
	CQp9vpNLNIr.sq_AddFunctionName("drawAppend", "drawAppend_appendage_ShineCross")
	CQp9vpNLNIr.sq_AddFunctionName("proc", "proc_appendage_ShineCross")
	CQp9vpNLNIr.sq_AddFunctionName("onStart", "onStart_appendage_ShineCross")
	CQp9vpNLNIr.sq_AddFunctionName("onEnd", "onEnd_appendage_ShineCross")
	CQp9vpNLNIr.sq_AddFunctionName("isEnd", "isEnd_appendage_ShineCross")
}

function proc_appendage_ShineCross(CQ3NBLPw)
{
	if(!CQ3NBLPw)	return;
	local CQqGv8zTJQ = CQ3NBLPw.getParent();
	if(!CQqGv8zTJQ)
	{
		CQ3NBLPw.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_ShineCross(CQKaVW43vagP)
{
	
}

function onStart_appendage_ShineCross(CQkeWDGEI)
{
	if(!CQkeWDGEI)	return;
	local CQac82ym3m = CQkeWDGEI.getParent();
	appendage_onStart_ShineCross(CQkeWDGEI);
	return;
}

function onEnd_appendage_ShineCross(CQ5fOkxgyGLz)
{
	if(!CQ5fOkxgyGLz)	return;
	
	local CQw1ze6GX = CQ5fOkxgyGLz.getParent();
	CQw1ze6GX = sq_GetCNRDObjectToActiveObject(CQw1ze6GX);
	if(!CQw1ze6GX) return;
	sq_SimpleMoveToNearMovablePos(CQw1ze6GX, 800);
	return;
}

function isEnd_appendage_ShineCross(CQZJLPaikb1)
{
	if(!CQZJLPaikb1) return false;
	local CQzsQNUg = CQZJLPaikb1.getTimer().Get();
	return false;
}

function drawAppend_appendage_ShineCross(CQOrLhfN8d, CQ8YQqCSEYIu, CQWR3IsvM, CQV2pVm9c8G, CQY3hf1C)
{
	if(!CQOrLhfN8d) return;
	local CQuLGUSWRICR = CQOrLhfN8d.getParent();
	if(!CQuLGUSWRICR)
	{
		CQOrLhfN8d.setValid(false);
		return;
	}
	
	return;
}
