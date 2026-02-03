
function sq_AddFunctionName(CQzHRnhoxI)
{
	CQzHRnhoxI.sq_AddFunctionName("drawAppend", "drawAppend_appendage_Brionac")
	CQzHRnhoxI.sq_AddFunctionName("proc", "proc_appendage_Brionac")
	CQzHRnhoxI.sq_AddFunctionName("onStart", "onStart_appendage_Brionac")
	CQzHRnhoxI.sq_AddFunctionName("onEnd", "onEnd_appendage_Brionac")
	CQzHRnhoxI.sq_AddFunctionName("isEnd", "isEnd_appendage_Brionac")
}

function proc_appendage_Brionac(CQOaDENnEZzU)
{
	if(!CQOaDENnEZzU)	return;
	local CQVeYLPff = CQOaDENnEZzU.getParent();
	local CQYcV8wD = CQOaDENnEZzU.getSource();
	if(!CQVeYLPff || !CQYcV8wD)
	{
		CQOaDENnEZzU.setValid(false);
		return;
	}
	
	if(CQYcV8wD.getState() != STATE_BRIONAC)
	{
		destroyObjectByVar(CQVeYLPff, "BrionacHold");
		CQOaDENnEZzU.setValid(false);
	}
	return;
}

function appendage_onStart_Brionac(CQSfWv4yK3)
{
	
}

function onStart_appendage_Brionac(CQf18iGdbjtJ)
{
	if(!CQf18iGdbjtJ)	return;
	local CQuJrJyVP = CQf18iGdbjtJ.getParent();
	appendage_onStart_Brionac(CQf18iGdbjtJ);
	return;
}

function onEnd_appendage_Brionac(CQMI76xPk1a)
{
	if(!CQMI76xPk1a)	return;
	
	local CQnWIx5c = CQMI76xPk1a.getParent();
	CQnWIx5c = sq_GetCNRDObjectToActiveObject(CQnWIx5c);
	if(!CQnWIx5c) return;
	sq_SimpleMoveToNearMovablePos(CQnWIx5c, 800);
	return;
}

function isEnd_appendage_Brionac(CQGvlyJ7Vu)
{
	if(!CQGvlyJ7Vu) return false;
	local CQhgLFUZQNY9 = CQGvlyJ7Vu.getTimer().Get();
	return false;
}

function drawAppend_appendage_Brionac(CQp3q3feG, CQ3L3lCT9PQ, CQqOprs4, CQKt3Sma1x, CQTbp1RmWIdi)
{
	if(!CQp3q3feG) return;
	local CQsngjShL = CQp3q3feG.getParent();
	if(!CQsngjShL)
	{
		CQp3q3feG.setValid(false);
		return;
	}
	
	return;
}
