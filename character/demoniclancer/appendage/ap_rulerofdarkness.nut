
function sq_AddFunctionName(CQP5FlSZT)
{
	CQP5FlSZT.sq_AddFunctionName("drawAppend", "drawAppend_appendage_RulerOfDarkness")
	CQP5FlSZT.sq_AddFunctionName("proc", "proc_appendage_RulerOfDarkness")
	CQP5FlSZT.sq_AddFunctionName("onStart", "onStart_appendage_RulerOfDarkness")
	CQP5FlSZT.sq_AddFunctionName("onEnd", "onEnd_appendage_RulerOfDarkness")
	CQP5FlSZT.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_RulerOfDarkness")
}

function onVaildTimeEnd_appendage_RulerOfDarkness(CQ9XbWrsooS)
{
	if(!CQ9XbWrsooS) return;

	local CQtANSTl = CQ9XbWrsooS.getParent();
	local CQBuy124wR = CQ9XbWrsooS.getSource();

	if(!CQBuy124wR || !CQtANSTl) {
		CQ9XbWrsooS.setValid(false);
		return;
	}

}

function proc_appendage_RulerOfDarkness(CQvUBjD)
{
	if(!CQvUBjD)	return;
	local CQDktwYqY = CQvUBjD.getParent();
	if(!CQDktwYqY)
	{
		CQvUBjD.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_RulerOfDarkness(CQR69P7jIdy)
{
	if(!CQR69P7jIdy)	return;
	local CQiCPBK1 = CQR69P7jIdy.getParent();
	appendage_onStart_RulerOfDarkness(CQR69P7jIdy);
	return;
}

function onEnd_appendage_RulerOfDarkness(CQ1SzgooyC)
{
	if(!CQ1SzgooyC)	return;
	
	local CQUiZqv = CQ1SzgooyC.getParent();
	CQUiZqv = sq_GetCNRDObjectToActiveObject(CQUiZqv);
	if(!CQUiZqv) return;
	
	if(!CQUiZqv.isMovablePos(CQUiZqv.getXPos(), CQUiZqv.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQUiZqv,200);
	return;
}

function drawAppend_appendage_RulerOfDarkness(CQHmws9fU, CQjT5CODSZv, CQE7wdQy, CQLB4nh, CQlNEENVN)
{
	if(!CQHmws9fU) return;
	local CQsGjLPPej = CQHmws9fU.getParent();
	if(!CQsGjLPPej)
	{
		CQHmws9fU.setValid(false);
		return;
	}
	
	return;
}
