
function sq_AddFunctionName(CQNYDu4hnD)
{
	CQNYDu4hnD.sq_AddFunctionName("drawAppend", "drawAppend_appendage_SummaryTiral")
	CQNYDu4hnD.sq_AddFunctionName("proc", "proc_appendage_SummaryTiral")
	CQNYDu4hnD.sq_AddFunctionName("onStart", "onStart_appendage_SummaryTiral")
	CQNYDu4hnD.sq_AddFunctionName("onEnd", "onEnd_appendage_SummaryTiral")
	CQNYDu4hnD.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_SummaryTiral")
}

function onVaildTimeEnd_appendage_SummaryTiral(CQbRvHHHAdub)
{
	if(!CQbRvHHHAdub) return;

	local CQF2B4uo6 = CQbRvHHHAdub.getParent();
	local CQgKtzchoPI = CQbRvHHHAdub.getSource();

	if(!CQgKtzchoPI || !CQF2B4uo6) {
		CQbRvHHHAdub.setValid(false);
		return;
	}

}

function proc_appendage_SummaryTiral(CQoI9tXM)
{
	if(!CQoI9tXM)	return;
	local CQ2tODaDwe = CQoI9tXM.getParent();
	if(!CQ2tODaDwe)
	{
		CQoI9tXM.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_SummaryTiral(CQmbz2UbHLba)
{
	
}

function onStart_appendage_SummaryTiral(CQJhOTfdd)
{
	if(!CQJhOTfdd)	return;
	local CQk4zeCVsQe = CQJhOTfdd.getParent();
	appendage_onStart_SummaryTiral(CQJhOTfdd);
	return;
}

function onEnd_appendage_SummaryTiral(CQaZLAst)
{
	if(!CQaZLAst)	return;
	
	local CQ5PQMkxvh = CQaZLAst.getParent();
	CQ5PQMkxvh = sq_GetCNRDObjectToActiveObject(CQ5PQMkxvh);
	if(!CQ5PQMkxvh) return;
	
	if(!CQ5PQMkxvh.isMovablePos(CQ5PQMkxvh.getXPos(), CQ5PQMkxvh.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ5PQMkxvh,200);
	return;
}

function drawAppend_appendage_SummaryTiral(CQwy4h27ZURB, CQZnEQDOj, CQ8jjIWe, CQW5GVlT7y, CQV6hR3LqSmy)
{
	if(!CQwy4h27ZURB) return;
	local CQYCGUoaN = CQwy4h27ZURB.getParent();
	if(!CQYCGUoaN)
	{
		CQwy4h27ZURB.setValid(false);
		return;
	}
	
	return;
}
