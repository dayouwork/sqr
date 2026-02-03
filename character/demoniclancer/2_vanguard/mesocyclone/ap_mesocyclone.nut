
function sq_AddFunctionName(CQQf4FCs)
{
	CQQf4FCs.sq_AddFunctionName("drawAppend", "drawAppend_appendage_MesoCyclone")
	CQQf4FCs.sq_AddFunctionName("proc", "proc_appendage_MesoCyclone")
	CQQf4FCs.sq_AddFunctionName("onStart", "onStart_appendage_MesoCyclone")
	CQQf4FCs.sq_AddFunctionName("onEnd", "onEnd_appendage_MesoCyclone")
	CQQf4FCs.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_MesoCyclone")
}

function onVaildTimeEnd_appendage_MesoCyclone(CQL1E3slD1)
{
	if(!CQL1E3slD1) return;

	local CQlJjlk = CQL1E3slD1.getParent();
	local CQIsGr1JE = CQL1E3slD1.getSource();

	if(!CQIsGr1JE || !CQlJjlk) {
		CQL1E3slD1.setValid(false);
		return;
	}

}

function proc_appendage_MesoCyclone(CQ7rnSSqM9i)
{
	if(!CQ7rnSSqM9i)	return;
	local CQrYM1rj = CQ7rnSSqM9i.getParent();
	if(!CQrYM1rj)
	{
		CQ7rnSSqM9i.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_MesoCyclone(CQCRujT2KP)
{
	if(!CQCRujT2KP)	return;
	local CQc2fw3 = CQCRujT2KP.getParent();
	
	return;
}

function onEnd_appendage_MesoCyclone(CQALyOonP)
{
	if(!CQALyOonP)	return;
	
	local CQdOdBvR5In = CQALyOonP.getParent();
	CQdOdBvR5In = sq_GetCNRDObjectToActiveObject(CQdOdBvR5In);
	if(!CQdOdBvR5In) return;
	
	if(!CQdOdBvR5In.isMovablePos(CQdOdBvR5In.getXPos(), CQdOdBvR5In.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQdOdBvR5In,200);
	return;
}

function drawAppend_appendage_MesoCyclone(CQytAg8D, CQNbcmLyVq, CQbhXsp, CQFjeCbVF, CQg56dBP9Ug)
{
	if(!CQytAg8D) return;
	local CQoXsnOc = CQytAg8D.getParent();
	if(!CQoXsnOc)
	{
		CQytAg8D.setValid(false);
		return;
	}
	
	return;
}
