
function sq_AddFunctionName(CQj9zGy9A)
{
	CQj9zGy9A.sq_AddFunctionName("drawAppend", "drawAppend_appendage_Fanaticism")
	CQj9zGy9A.sq_AddFunctionName("proc", "proc_appendage_Fanaticism")
	CQj9zGy9A.sq_AddFunctionName("onStart", "onStart_appendage_Fanaticism")
	CQj9zGy9A.sq_AddFunctionName("onEnd", "onEnd_appendage_Fanaticism")
	CQj9zGy9A.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Fanaticism")
}

function onVaildTimeEnd_appendage_Fanaticism(CQENZ3xP6oM)
{
	if(!CQENZ3xP6oM) return;

	local CQ4Gwl5r = CQENZ3xP6oM.getParent();
	local CQQE5WE8Bb = CQENZ3xP6oM.getSource();

	if(!CQQE5WE8Bb || !CQ4Gwl5r) {
		CQENZ3xP6oM.setValid(false);
		return;
	}

}

function proc_appendage_Fanaticism(CQLwESnXzSsS)
{
	if(!CQLwESnXzSsS)	return;
	local CQlxj1dsH = CQLwESnXzSsS.getParent();
	if(!CQlxj1dsH)
	{
		CQLwESnXzSsS.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_Fanaticism(CQIdHkXlfYF)
{
	
}

function onStart_appendage_Fanaticism(CQ7Mjwa5)
{
	if(!CQ7Mjwa5)	return;
	local CQrHHPmJ37 = CQ7Mjwa5.getParent();
	appendage_onStart_Fanaticism(CQ7Mjwa5);
	return;
}

function onEnd_appendage_Fanaticism(CQCanB1qvzw3)
{
	if(!CQCanB1qvzw3)	return;
	
	local CQceMgSjO = CQCanB1qvzw3.getParent();
	CQceMgSjO = sq_GetCNRDObjectToActiveObject(CQceMgSjO);
	if(!CQceMgSjO) return;
	
	if(!CQceMgSjO.isMovablePos(CQceMgSjO.getXPos(), CQceMgSjO.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQceMgSjO,200);
	return;
}

function drawAppend_appendage_Fanaticism(CQAruqr1j5o, CQdYfsTo, CQbgAC2nCEPw, CQF3cfDRq, CQgLAnYDFUJ)
{
	if(!CQAruqr1j5o) return;
	local CQoOcE7y = CQAruqr1j5o.getParent();
	if(!CQoOcE7y)
	{
		CQAruqr1j5o.setValid(false);
		return;
	}
	
	return;
}
