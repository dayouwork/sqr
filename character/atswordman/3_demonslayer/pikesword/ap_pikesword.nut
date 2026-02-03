
function sq_AddFunctionName(CQmihmxMJsOdF)
{
	CQmihmxMJsOdF.sq_AddFunctionName("proc", "proc_appendage_PikeSword")
	CQmihmxMJsOdF.sq_AddFunctionName("onStart", "onStart_appendage_PikeSword")
	CQmihmxMJsOdF.sq_AddFunctionName("onEnd", "onEnd_appendage_PikeSword")
	CQmihmxMJsOdF.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_PikeSword")
}

function onVaildTimeEnd_appendage_PikeSword(CQJmGs5DR4)
{
	if(!CQJmGs5DR4) return;

	local CQkTnXEvOqJL = CQJmGs5DR4.getParent();
	local CQa7Ndnd4EnPtx = CQJmGs5DR4.getSource();

	if(!CQa7Ndnd4EnPtx || !CQkTnXEvOqJL) {
		CQJmGs5DR4.setValid(false);
		return;
	}

}

function proc_appendage_PikeSword(CQ5VyndVn2B)
{
	if(!CQ5VyndVn2B)	return;
	local CQwDNpCWXnrqy = CQ5VyndVn2B.getParent();
	local CQZoyLsxkF = CQ5VyndVn2B.getSource();
	if(!CQZoyLsxkF || !CQwDNpCWXnrqy) {
		CQ5VyndVn2B.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_PikeSword(CQ1NqYtzHXn2MI)
{
	if(!CQ1NqYtzHXn2MI)	return;
	local CQySuXwI14Swx = CQ1NqYtzHXn2MI.getParent();
	
	return;
}

function onEnd_appendage_PikeSword(CQ89xiSwQAS)
{
	if(!CQ89xiSwQAS)	return;
	
	local CQrNXHr6M9xA = CQ89xiSwQAS.getParent();
	CQrNXHr6M9xA = sq_GetCNRDObjectToActiveObject(CQrNXHr6M9xA);
	if(!CQrNXHr6M9xA) return;
	
	if(!CQrNXHr6M9xA.isMovablePos(CQrNXHr6M9xA.getXPos(), CQrNXHr6M9xA.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQrNXHr6M9xA,200);
	return;
}
