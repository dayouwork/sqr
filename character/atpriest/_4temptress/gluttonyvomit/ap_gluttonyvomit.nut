
function sq_AddFunctionName(CQBKbSzX)
{
	CQBKbSzX.sq_AddFunctionName("proc", "proc_appendage_GluttonyVomit")
	CQBKbSzX.sq_AddFunctionName("onStart", "onStart_appendage_GluttonyVomit")
	CQBKbSzX.sq_AddFunctionName("onEnd", "onEnd_appendage_GluttonyVomit")
}

function proc_appendage_GluttonyVomit(CQvIN1LItR)
{
	if(!CQvIN1LItR)	return;
	local CQDOykpQ5ytH = CQvIN1LItR.getParent();
	if(!CQDOykpQ5ytH)
	{
		CQvIN1LItR.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_GluttonyVomit(CQX5qOeqps4)
{
	if(!CQX5qOeqps4)	return;
	local CQqJulpJpH = CQX5qOeqps4.getParent();
	
	return;
}

function onEnd_appendage_GluttonyVomit(CQ1hxNZp)
{
	if(!CQ1hxNZp)	return;
	
	local CQU4XgEjoX = CQ1hxNZp.getParent();
	CQU4XgEjoX = sq_GetCNRDObjectToActiveObject(CQU4XgEjoX);
	if(!CQU4XgEjoX) return;
	
	if(!CQU4XgEjoX.isMovablePos(CQU4XgEjoX.getXPos(), CQU4XgEjoX.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQU4XgEjoX,200);
	return;
}
