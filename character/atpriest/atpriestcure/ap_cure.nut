
function sq_AddFunctionName(CQHFiNnqw)
{
	CQHFiNnqw.sq_AddFunctionName("drawAppend", "drawAppend_appendage_ATCure")
	CQHFiNnqw.sq_AddFunctionName("proc", "proc_appendage_ATCure")
	CQHFiNnqw.sq_AddFunctionName("onStart", "onStart_appendage_ATCure")
	CQHFiNnqw.sq_AddFunctionName("onEnd", "onEnd_appendage_ATCure")
	CQHFiNnqw.sq_AddFunctionName("isEnd", "isEnd_appendage_ATCure")
}

function proc_appendage_ATCure(CQjpfhMjHlW)
{
	if(!CQjpfhMjHlW)	return;
	local CQEQSqA2 = CQjpfhMjHlW.getParent();
	if(!CQEQSqA2)
	{
		CQjpfhMjHlW.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ATCure(CQ4zfIepI4)
{
	if(!CQ4zfIepI4)	return;
	local CQQ9SCkn3mh6 = CQ4zfIepI4.getParent();
	return;
}

function onEnd_appendage_ATCure(CQLNcf1Rb)
{
	if(!CQLNcf1Rb)	return;
	
	local CQlGCUSFX2c = CQLNcf1Rb.getParent();
	CQlGCUSFX2c = sq_GetCNRDObjectToActiveObject(CQlGCUSFX2c);
	if(!CQlGCUSFX2c) return;
	sq_SimpleMoveToNearMovablePos(CQlGCUSFX2c, 800);
	return;
}

function isEnd_appendage_ATCure(CQIErEcy)
{
	if(!CQIErEcy) return false;
	local CQ7w7Z6YDD = CQIErEcy.getTimer().Get();
	return false;
}

function drawAppend_appendage_ATCure(CQrxI9JB7N2t, CQCfTvoPq, CQcRsovrNAd, CQP2TJ88xVO8, CQ9KK6IZa)
{
	if(!CQrxI9JB7N2t) return;
	local CQtIqcqeROH = CQrxI9JB7N2t.getParent();
	if(!CQtIqcqeROH)
	{
		CQrxI9JB7N2t.setValid(false);
		return;
	}
	
	return;
}
