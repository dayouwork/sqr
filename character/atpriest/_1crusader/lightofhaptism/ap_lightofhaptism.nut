
function sq_AddFunctionName(CQuCVSNR)
{
	CQuCVSNR.sq_AddFunctionName("drawAppend", "drawAppend_appendage_LightOfHaptism")
	CQuCVSNR.sq_AddFunctionName("proc", "proc_appendage_LightOfHaptism")
	CQuCVSNR.sq_AddFunctionName("onStart", "onStart_appendage_LightOfHaptism")
	CQuCVSNR.sq_AddFunctionName("onEnd", "onEnd_appendage_LightOfHaptism")
	CQuCVSNR.sq_AddFunctionName("isEnd", "isEnd_appendage_LightOfHaptism")
}

function proc_appendage_LightOfHaptism(CQMSW1tDSD)
{
	if(!CQMSW1tDSD)	return;
	local CQni8jzy7NKG = CQMSW1tDSD.getParent();
	if(!CQni8jzy7NKG)
	{
		CQMSW1tDSD.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_LightOfHaptism(CQGmOw4fp)
{
	
}

function onStart_appendage_LightOfHaptism(CQhTzPGVNAN)
{
	if(!CQhTzPGVNAN)	return;
	local CQp7LByP = CQhTzPGVNAN.getParent();
	appendage_onStart_LightOfHaptism(CQhTzPGVNAN);
	return;
}

function onEnd_appendage_LightOfHaptism(CQ3VQgxcJc)
{
	if(!CQ3VQgxcJc)	return;
	
	local CQqD4qZ8ROa6 = CQ3VQgxcJc.getParent();
	CQqD4qZ8ROa6 = sq_GetCNRDObjectToActiveObject(CQqD4qZ8ROa6);
	if(!CQqD4qZ8ROa6) return;
	sq_SimpleMoveToNearMovablePos(CQqD4qZ8ROa6, 800);
	return;
}

function isEnd_appendage_LightOfHaptism(CQsoQsaZW)
{
	if(!CQsoQsaZW) return false;
	local CQ6p4CUe = CQsoQsaZW.getTimer().Get();
	return false;
}

function drawAppend_appendage_LightOfHaptism(CQewpdflns, CQXxhnC4C4XI, CQxdGEsaT, CQPMnLkqiG2, CQ9HN81h)
{
	if(!CQewpdflns) return;
	local CQtayvSHQn = CQewpdflns.getParent();
	if(!CQtayvSHQn)
	{
		CQewpdflns.setValid(false);
		return;
	}
	
	return;
}
