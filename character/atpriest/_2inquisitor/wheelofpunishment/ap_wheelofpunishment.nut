
function sq_AddFunctionName(CQZbMgfy8BV)
{
	CQZbMgfy8BV.sq_AddFunctionName("drawAppend", "drawAppend_appendage_WheelOfPunishment")
	CQZbMgfy8BV.sq_AddFunctionName("proc", "proc_appendage_WheelOfPunishment")
	CQZbMgfy8BV.sq_AddFunctionName("onStart", "onStart_appendage_WheelOfPunishment")
	CQZbMgfy8BV.sq_AddFunctionName("onEnd", "onEnd_appendage_WheelOfPunishment")
	CQZbMgfy8BV.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_WheelOfPunishment")
}

function onVaildTimeEnd_appendage_WheelOfPunishment(CQzhymCf)
{
	if(!CQzhymCf) return;

	local CQO4dssVMO = CQzhymCf.getParent();
	local CQ8ZACmPcCo2 = CQzhymCf.getSource();

	if(!CQ8ZACmPcCo2 || !CQO4dssVMO) {
		CQzhymCf.setValid(false);
		return;
	}

}

function proc_appendage_WheelOfPunishment(CQWPddRcK)
{
	if(!CQWPddRcK)	return;
	local CQVyAnB7gsA = CQWPddRcK.getParent();
	if(!CQVyAnB7gsA)
	{
		CQWPddRcK.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_WheelOfPunishment(CQfuxpWZ)
{
	
}

function onStart_appendage_WheelOfPunishment(CQuUXLle4TKQ)
{
	if(!CQuUXLle4TKQ)	return;
	local CQMke83Tn = CQuUXLle4TKQ.getParent();
	appendage_onStart_WheelOfPunishment(CQuUXLle4TKQ);
	return;
}

function onEnd_appendage_WheelOfPunishment(CQn66YF4C2M)
{
	if(!CQn66YF4C2M)	return;
	
	local CQGVaita = CQn66YF4C2M.getParent();
	CQGVaita = sq_GetCNRDObjectToActiveObject(CQGVaita);
	if(!CQGVaita) return;
	
	if(!CQGVaita.isMovablePos(CQGVaita.getXPos(), CQGVaita.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQGVaita,200);
	return;
}

function drawAppend_appendage_WheelOfPunishment(CQhDkJzqoo, CQpoa5L39MaA, CQ3qkxpHw, CQqlJybo1AF, CQK8UFdg)
{
	if(!CQhDkJzqoo) return;
	local CQTB13XMIc = CQhDkJzqoo.getParent();
	if(!CQTB13XMIc)
	{
		CQhDkJzqoo.setValid(false);
		return;
	}
	
	return;
}
