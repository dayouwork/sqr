
function sq_AddFunctionName(CQ8MaMW)
{
	CQ8MaMW.sq_AddFunctionName("proc", "proc_appendage_DarkJavelinMastery")
	CQ8MaMW.sq_AddFunctionName("onStart", "onStart_appendage_DarkJavelinMastery")
	CQ8MaMW.sq_AddFunctionName("onEnd", "onEnd_appendage_DarkJavelinMastery")
}

function proc_appendage_DarkJavelinMastery(CQWJkjljB)
{
	if(!CQWJkjljB)	return;
	local CQVsJQ32wxw = CQWJkjljB.getParent();
	if(!CQVsJQ32wxw)
	{
		CQWJkjljB.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DarkJavelinMastery(CQYrmOGo)
{
	if(!CQYrmOGo)	return;
	local CQSY2Vbnf6 = CQYrmOGo.getParent();
	
	return;
}

function onEnd_appendage_DarkJavelinMastery(CQfRiR9)
{
	if(!CQfRiR9)	return;
	
	local CQu21mZD2 = CQfRiR9.getParent();
	CQu21mZD2 = sq_GetCNRDObjectToActiveObject(CQu21mZD2);
	if(!CQu21mZD2) return;
	
	if(!CQu21mZD2.isMovablePos(CQu21mZD2.getXPos(), CQu21mZD2.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQu21mZD2,200);
	return;
}
