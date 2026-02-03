
function sq_AddFunctionName(CQy4XXn7ZlzL)
{
	CQy4XXn7ZlzL.sq_AddFunctionName("drawAppend", "drawAppend_appendage_RepentenceSmash")
	CQy4XXn7ZlzL.sq_AddFunctionName("proc", "proc_appendage_RepentenceSmash")
	CQy4XXn7ZlzL.sq_AddFunctionName("onStart", "onStart_appendage_RepentenceSmash")
	CQy4XXn7ZlzL.sq_AddFunctionName("onEnd", "onEnd_appendage_RepentenceSmash")
	CQy4XXn7ZlzL.sq_AddFunctionName("isEnd", "isEnd_appendage_RepentenceSmash")
}

function proc_appendage_RepentenceSmash(CQNZw9NZj)
{
	if(!CQNZw9NZj)	return;
	local CQbPZbPwSKU = CQNZw9NZj.getParent();
	if(!CQbPZbPwSKU)
	{
		CQNZw9NZj.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_RepentenceSmash(CQFywpwT)
{
	if(!CQFywpwT)	return;
	local CQgn5Kj4qp = CQFywpwT.getParent();
	
	return;
}

function onEnd_appendage_RepentenceSmash(CQoja71ENH7f)
{
	if(!CQoja71ENH7f)	return;
	
	local CQ25jcSmz = CQoja71ENH7f.getParent();
	CQ25jcSmz = sq_GetCNRDObjectToActiveObject(CQ25jcSmz);
	if(!CQ25jcSmz) return;
	sq_SimpleMoveToNearMovablePos(CQ25jcSmz, 800);
	return;
}

function isEnd_appendage_RepentenceSmash(CQmXHuchHih)
{
	if(!CQmXHuchHih) return false;
	local CQJAUH6G = CQmXHuchHih.getTimer().Get();
	return false;
}

function drawAppend_appendage_RepentenceSmash(CQku14Jirf, CQamnzib3tXQ, CQ5TMtYMb, CQw7uD7SP92, CQZVf2st)
{
	if(!CQku14Jirf) return;
	local CQzDSTmdiZ = CQku14Jirf.getParent();
	if(!CQzDSTmdiZ)
	{
		CQku14Jirf.setValid(false);
		return;
	}
	
	return;
}
