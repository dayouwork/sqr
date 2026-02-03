
function sq_AddFunctionName(CQJAP3S5h)
{
	CQJAP3S5h.sq_AddFunctionName("drawAppend", "drawAppend_appendage_Encroach")
	CQJAP3S5h.sq_AddFunctionName("proc", "proc_appendage_Encroach")
	CQJAP3S5h.sq_AddFunctionName("onStart", "onStart_appendage_Encroach")
	CQJAP3S5h.sq_AddFunctionName("onEnd", "onEnd_appendage_Encroach")
	CQJAP3S5h.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Encroach")
}

function onVaildTimeEnd_appendage_Encroach(CQkuxlrat9X)
{
	if(!CQkuxlrat9X) return;

	local CQaUXr6q = CQkuxlrat9X.getParent();
	local CQ5kwSJ4UP = CQkuxlrat9X.getSource();

	if(!CQ5kwSJ4UP || !CQaUXr6q) {
		CQkuxlrat9X.setValid(false);
		return;
	}

}

function proc_appendage_Encroach(CQw651i)
{
	if(!CQw651i)	return;
	local CQZCwjvol = CQw651i.getParent();
	if(!CQZCwjvol)
	{
		CQw651i.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Encroach(CQzS5w8hpIO)
{
	if(!CQzS5w8hpIO)	return;
	local CQOiaOL1 = CQzS5w8hpIO.getParent();
	
	return;
}

function onEnd_appendage_Encroach(CQ8mjBqDeq)
{
	if(!CQ8mjBqDeq)	return;
	
	local CQWTHgg = CQ8mjBqDeq.getParent();
	CQWTHgg = sq_GetCNRDObjectToActiveObject(CQWTHgg);
	if(!CQWTHgg) return;
	
	if(!CQWTHgg.isMovablePos(CQWTHgg.getXPos(), CQWTHgg.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQWTHgg,200);
	return;
}

function drawAppend_appendage_Encroach(CQV7UmBfv, CQYV1sOVOUr, CQSDiCQt, CQfpMdhcyf, CQuEunG)
{
	if(!CQV7UmBfv) return;
	local CQMwfEyOk = CQV7UmBfv.getParent();
	if(!CQMwfEyOk)
	{
		CQV7UmBfv.setValid(false);
		return;
	}
	
	return;
}
