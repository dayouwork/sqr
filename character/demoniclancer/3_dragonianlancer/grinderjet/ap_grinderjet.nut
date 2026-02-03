
function sq_AddFunctionName(CQtFZ7y)
{
	CQtFZ7y.sq_AddFunctionName("drawAppend", "drawAppend_appendage_GrinderJet")
	CQtFZ7y.sq_AddFunctionName("proc", "proc_appendage_GrinderJet")
	CQtFZ7y.sq_AddFunctionName("onStart", "onStart_appendage_GrinderJet")
	CQtFZ7y.sq_AddFunctionName("onEnd", "onEnd_appendage_GrinderJet")
	CQtFZ7y.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_GrinderJet")
}

function onVaildTimeEnd_appendage_GrinderJet(CQBpQccpe)
{
	if(!CQBpQccpe) return;

	local CQvQLu6jJj6 = CQBpQccpe.getParent();
	local CQDzQGJ2 = CQBpQccpe.getSource();

	if(!CQDzQGJ2 || !CQvQLu6jJj6) {
		CQBpQccpe.setValid(false);
		return;
	}

}

function proc_appendage_GrinderJet(CQ1944iFOG)
{
	if(!CQ1944iFOG)	return;
	local CQUNEzYnj = CQ1944iFOG.getParent();
	if(!CQUNEzYnj)
	{
		CQ1944iFOG.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_GrinderJet(CQHHhWCRuuc)
{
	if(!CQHHhWCRuuc)	return;
	local CQjaGDsD = CQHHhWCRuuc.getParent();
	
	return;
}

function onEnd_appendage_GrinderJet(CQEen2mymf)
{
	if(!CQEen2mymf)	return;
	
	local CQ4cMkR = CQEen2mymf.getParent();
	CQ4cMkR = sq_GetCNRDObjectToActiveObject(CQ4cMkR);
	if(!CQ4cMkR) return;
	
	if(!CQ4cMkR.isMovablePos(CQ4cMkR.getXPos(), CQ4cMkR.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ4cMkR,200);
	return;
}

function drawAppend_appendage_GrinderJet(CQQfneVV8, CQL1NAOPEz9, CQlJyNlr, CQIKdh38rZ, CQ7IAqF)
{
	if(!CQQfneVV8) return;
	local CQrWxItsg = CQQfneVV8.getParent();
	if(!CQrWxItsg)
	{
		CQQfneVV8.setValid(false);
		return;
	}
	
	return;
}
