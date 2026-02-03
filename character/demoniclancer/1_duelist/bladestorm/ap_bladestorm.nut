
function sq_AddFunctionName(CQ2TKr5URp)
{
	CQ2TKr5URp.sq_AddFunctionName("drawAppend", "drawAppend_appendage_BladeStorm")
	CQ2TKr5URp.sq_AddFunctionName("proc", "proc_appendage_BladeStorm")
	CQ2TKr5URp.sq_AddFunctionName("onStart", "onStart_appendage_BladeStorm")
	CQ2TKr5URp.sq_AddFunctionName("onEnd", "onEnd_appendage_BladeStorm")
	CQ2TKr5URp.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BladeStorm")
}

function onVaildTimeEnd_appendage_BladeStorm(CQk7TSHRO)
{
	if(!CQk7TSHRO) return;

	local CQaVJMuF4gh = CQk7TSHRO.getParent();
	local CQ5Dmjcu = CQk7TSHRO.getSource();

	if(!CQ5Dmjcu || !CQaVJMuF4gh) {
		CQk7TSHRO.setValid(false);
		return;
	}

}

function proc_appendage_BladeStorm(CQwo2wXvCN)
{
	if(!CQwo2wXvCN)	return;
	local CQZqoOs = CQwo2wXvCN.getParent();
	if(!CQZqoOs)
	{
		CQwo2wXvCN.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_BladeStorm(CQzlgBmAo)
{
	if(!CQzlgBmAo)	return;
	local CQO9DRRW9V3 = CQzlgBmAo.getParent();
	appendage_onStart_BladeStorm(CQzlgBmAo);
	return;
}

function onEnd_appendage_BladeStorm(CQ8NvmV8)
{
	if(!CQ8NvmV8)	return;
	
	local CQWGDsIX1r = CQ8NvmV8.getParent();
	CQWGDsIX1r = sq_GetCNRDObjectToActiveObject(CQWGDsIX1r);
	if(!CQWGDsIX1r) return;
	
	if(!CQWGDsIX1r.isMovablePos(CQWGDsIX1r.getXPos(), CQWGDsIX1r.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQWGDsIX1r,200);
	return;
}

function drawAppend_appendage_BladeStorm(CQVEv6T, CQYwVc2ls, CQSxWuD5gaJ, CQfd8GWK, CQuMO4lqZj)
{
	if(!CQVEv6T) return;
	local CQMHzz4 = CQVEv6T.getParent();
	if(!CQMHzz4)
	{
		CQVEv6T.setValid(false);
		return;
	}
	
	return;
}
