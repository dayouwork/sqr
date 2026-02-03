
function sq_AddFunctionName(CQmQxC7Wz)
{
	CQmQxC7Wz.sq_AddFunctionName("drawAppend", "drawAppend_appendage_SpearOfVictory")
	CQmQxC7Wz.sq_AddFunctionName("proc", "proc_appendage_SpearOfVictory")
	CQmQxC7Wz.sq_AddFunctionName("onStart", "onStart_appendage_SpearOfVictory")
	CQmQxC7Wz.sq_AddFunctionName("onEnd", "onEnd_appendage_SpearOfVictory")
	CQmQxC7Wz.sq_AddFunctionName("isEnd", "isEnd_appendage_SpearOfVictory")
}

function proc_appendage_SpearOfVictory(CQJzXfKxEMU)
{
	if(!CQJzXfKxEMU)	return;
	local CQk9eUo6 = CQJzXfKxEMU.getParent();
	local CQaNXERIru = CQJzXfKxEMU.getSource();
	if(!CQaNXERIru || !CQk9eUo6) {
		CQJzXfKxEMU.setValid(false);
		return;
	}
	local CQZGwZVwK = sq_GetDistancePos(CQaNXERIru.getXPos(), CQaNXERIru.getDirection(), -55);
	sq_SetCurrentPos(CQk9eUo6, CQZGwZVwK, CQaNXERIru.getYPos()-1, 0);
	if(CQaNXERIru.getState() == 12)
		CQJzXfKxEMU.setValid(false);
	return;
}

function appendage_onStart_SpearOfVictory(CQzE59O5Rca)
{
	
}

function onStart_appendage_SpearOfVictory(CQOwavQK)
{
	if(!CQOwavQK)	return;
	local CQ8xkohE4C = CQOwavQK.getParent();
	appendage_onStart_SpearOfVictory(CQOwavQK);
	return;
}

function onEnd_appendage_SpearOfVictory(CQWdJJNjuzcv)
{
	if(!CQWdJJNjuzcv)	return;
	
	local CQV1U6t2C = CQWdJJNjuzcv.getParent();
	CQV1U6t2C = sq_GetCNRDObjectToActiveObject(CQV1U6t2C);
	if(!CQV1U6t2C) return;
	sq_SimpleMoveToNearMovablePos(CQV1U6t2C, 800);
	return;
}

function isEnd_appendage_SpearOfVictory(CQYJ1czGTLQ)
{
	if(!CQYJ1czGTLQ) return false;
	local CQSsUy4U = CQYJ1czGTLQ.getTimer().Get();
	return false;
}

function drawAppend_appendage_SpearOfVictory(CQfr1GGR9E, CQuYi4yNw29J, CQMRflxu1, CQn2SWXYYoT, CQGKYSa9)
{
	if(!CQfr1GGR9E) return;
	local CQhLV1UAgR = CQfr1GGR9E.getParent();
	if(!CQhLV1UAgR)
	{
		CQfr1GGR9E.setValid(false);
		return;
	}
	
	return;
}
