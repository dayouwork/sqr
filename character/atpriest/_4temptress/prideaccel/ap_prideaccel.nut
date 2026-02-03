
function sq_AddFunctionName(CQOgXoFO6)
{
	CQOgXoFO6.sq_AddFunctionName("drawAppend", "drawAppend_appendage_PrideAccel")
	CQOgXoFO6.sq_AddFunctionName("proc", "proc_appendage_PrideAccel")
	CQOgXoFO6.sq_AddFunctionName("onStart", "onStart_appendage_PrideAccel")
	CQOgXoFO6.sq_AddFunctionName("onEnd", "onEnd_appendage_PrideAccel")
	CQOgXoFO6.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_PrideAccel")
}

function onVaildTimeEnd_appendage_PrideAccel(CQ83zJtwm7F)
{
	if(!CQ83zJtwm7F) return;

	local CQWLZ6z6 = CQ83zJtwm7F.getParent();
	local CQVOwc4LzL = CQ83zJtwm7F.getSource();

	if(!CQVOwc4LzL || !CQWLZ6z6) {
		CQ83zJtwm7F.setValid(false);
		return;
	}

}

function proc_appendage_PrideAccel(CQYt5yHEE5Eo)
{
	if(!CQYt5yHEE5Eo)	return;
	local CQubaGnkd = CQYt5yHEE5Eo.getParent();
	if(!CQubaGnkd)
	{
		CQYt5yHEE5Eo.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_PrideAccel(CQMhj3d3)
{
	if(!CQMhj3d3)	return;
	local CQn4HlXp2h = CQMhj3d3.getParent();
	appendage_onStart_PrideAccel(CQMhj3d3);
	return;
}

function onEnd_appendage_PrideAccel(CQGZUWaUvUZh)
{
	if(!CQGZUWaUvUZh)	return;
	
	local CQhPHSUgO = CQGZUWaUvUZh.getParent();
	CQhPHSUgO = sq_GetCNRDObjectToActiveObject(CQhPHSUgO);
	if(!CQhPHSUgO) return;
	
	if(!CQhPHSUgO.isMovablePos(CQhPHSUgO.getXPos(), CQhPHSUgO.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQhPHSUgO,200);
	return;
}

function drawAppend_appendage_PrideAccel(CQpyn1fFjR2, CQ3UMkAu, CQmkuwevC, CQJ6fPkNq9I, CQkCSN2A)
{
	if(!CQpyn1fFjR2) return;
	local CQaScgDW9X = CQpyn1fFjR2.getParent();
	if(!CQaScgDW9X)
	{
		CQpyn1fFjR2.setValid(false);
		return;
	}
	
	return;
}
