
function sq_AddFunctionName(CQ7speRpPEeZ)
{
	CQ7speRpPEeZ.sq_AddFunctionName("drawAppend", "drawAppend_appendage_LifeDepriveDisposition")
	CQ7speRpPEeZ.sq_AddFunctionName("proc", "proc_appendage_LifeDepriveDisposition")
	CQ7speRpPEeZ.sq_AddFunctionName("onStart", "onStart_appendage_LifeDepriveDisposition")
	CQ7speRpPEeZ.sq_AddFunctionName("onEnd", "onEnd_appendage_LifeDepriveDisposition")
	CQ7speRpPEeZ.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_LifeDepriveDisposition")
}

function appendage_onStart_LifeDepriveDisposition(CQciYX8BStz)
{
	
}

function onVaildTimeEnd_appendage_LifeDepriveDisposition(CQoWXzEY1i)
{
	if(!CQoWXzEY1i) return;

	local CQLmSg3YLh = CQoWXzEY1i.getParent();
	local CQmMeZz9c6 = CQoWXzEY1i.getSource();

	if(!CQmMeZz9c6 || !CQLmSg3YLh) {
		CQoWXzEY1i.setValid(false);
		return;
	}

}

function proc_appendage_LifeDepriveDisposition(CQJH694CKlTG)
{
	if(!CQJH694CKlTG)	return;
	local CQ5aavprgsH = CQJH694CKlTG.getParent();
	if(!CQ5aavprgsH)
	{
		CQJH694CKlTG.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_LifeDepriveDisposition(CQwe5onz)
{
	if(!CQwe5onz)	return;
	local CQZcaJd65k = CQwe5onz.getParent();
	appendage_onStart_LifeDepriveDisposition(CQwe5onz);
	return;
}

function onEnd_appendage_LifeDepriveDisposition(CQzfk6XIUprj)
{
	if(!CQzfk6XIUprj)	return;
	
	local CQO1JcaQV = CQzfk6XIUprj.getParent();
	CQO1JcaQV = sq_GetCNRDObjectToActiveObject(CQO1JcaQV);
	if(!CQO1JcaQV) return;
	
	if(!CQO1JcaQV.isMovablePos(CQO1JcaQV.getXPos(), CQO1JcaQV.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQO1JcaQV,200);
	return;
}

function drawAppend_appendage_LifeDepriveDisposition(CQ8KUyU5lnE, CQWI1GMK, CQVWi4Ap9N, CQYvRlejwvxO, CQSguWk21)
{
	if(!CQ8KUyU5lnE) return;
	local CQf3fD1FYVq = CQ8KUyU5lnE.getParent();
	if(!CQf3fD1FYVq)
	{
		CQ8KUyU5lnE.setValid(false);
		return;
	}
	
	return;
}
