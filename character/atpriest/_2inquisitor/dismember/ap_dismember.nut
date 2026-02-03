
function sq_AddFunctionName(CQQaMg9ao)
{
	CQQaMg9ao.sq_AddFunctionName("drawAppend", "drawAppend_appendage_Dismember")
	CQQaMg9ao.sq_AddFunctionName("proc", "proc_appendage_Dismember")
	CQQaMg9ao.sq_AddFunctionName("onStart", "onStart_appendage_Dismember")
	CQQaMg9ao.sq_AddFunctionName("onEnd", "onEnd_appendage_Dismember")
	CQQaMg9ao.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Dismember")
}

function onVaildTimeEnd_appendage_Dismember(CQLeuqOkVJy)
{
	if(!CQLeuqOkVJy) return;

	local CQlcfIQ3 = CQLeuqOkVJy.getParent();
	local CQIfSChHGo = CQLeuqOkVJy.getSource();

	if(!CQIfSChHGo || !CQlcfIQ3) {
		CQLeuqOkVJy.setValid(false);
		return;
	}

}

function proc_appendage_Dismember(CQ71YfNUdMkd)
{
	if(!CQ71YfNUdMkd)	return;
	local CQrJCUAgs = CQ71YfNUdMkd.getParent();
	if(!CQrJCUAgs)
	{
		CQ71YfNUdMkd.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_Dismember(CQCscEeG2ub)
{
	
}

function onStart_appendage_Dismember(CQcrCZ5i)
{
	if(!CQcrCZ5i)	return;
	local CQAWr8HvZd = CQcrCZ5i.getParent();
	appendage_onStart_Dismember(CQcrCZ5i);
	return;
}

function onEnd_appendage_Dismember(CQdv6vuNjW4o)
{
	if(!CQdv6vuNjW4o)	return;
	
	local CQygsocSS = CQdv6vuNjW4o.getParent();
	CQygsocSS = sq_GetCNRDObjectToActiveObject(CQygsocSS);
	if(!CQygsocSS) return;
	
	if(!CQygsocSS.isMovablePos(CQygsocSS.getXPos(), CQygsocSS.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQygsocSS,200);
	return;
}

function drawAppend_appendage_Dismember(CQF3TJ6W, CQgLK6J9qe, CQoOqcUCBLz3, CQ2yJyRIz, CQmnmGVzEEm)
{
	if(!CQF3TJ6W) return;
	local CQHj23I6fJMo = CQF3TJ6W.getParent();
	if(!CQHj23I6fJMo)
	{
		CQF3TJ6W.setValid(false);
		return;
	}
	
	return;
}
