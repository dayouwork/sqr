
function sq_AddFunctionName(CQORwOzFR8A)
{
	CQORwOzFR8A.sq_AddFunctionName("drawAppend", "drawAppend_appendage_Devastate")
	CQORwOzFR8A.sq_AddFunctionName("proc", "proc_appendage_Devastate")
	CQORwOzFR8A.sq_AddFunctionName("onStart", "onStart_appendage_Devastate")
	CQORwOzFR8A.sq_AddFunctionName("onEnd", "onEnd_appendage_Devastate")
	CQORwOzFR8A.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Devastate")
}

function onVaildTimeEnd_appendage_Devastate(CQ825B4n)
{
	if(!CQ825B4n) return;

	local CQWLERGf4O = CQ825B4n.getParent();
	local CQCOjmy = CQ825B4n.getSource();

	if(!CQCOjmy || !CQWLERGf4O) {
		CQ825B4n.setValid(false);
		return;
	}

}

function proc_appendage_Devastate(CQctHs9y)
{
	if(!CQctHs9y)	return;
	local CQAbjXZcka = CQctHs9y.getParent();
	if(!CQAbjXZcka)
	{
		CQctHs9y.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Devastate(CQdhGdE)
{
	if(!CQdhGdE)	return;
	local CQy4nnnP8 = CQdhGdE.getParent();
	appendage_onStart_Devastate(CQdhGdE);
	return;
}

function onEnd_appendage_Devastate(CQNZMpdeQph)
{
	if(!CQNZMpdeQph)	return;
	
	local CQbPuLC7 = CQNZMpdeQph.getParent();
	CQbPuLC7 = sq_GetCNRDObjectToActiveObject(CQbPuLC7);
	if(!CQbPuLC7) return;
	
	if(!CQbPuLC7.isMovablePos(CQbPuLC7.getXPos(), CQbPuLC7.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQbPuLC7,200);
	return;
}

function drawAppend_appendage_Devastate(CQFyf7eZcn, CQgnAYk, CQoUci1Tg, CQJkAHS4, CQk6c5rJ5A)
{
	if(!CQFyf7eZcn) return;
	local CQaCCxT = CQFyf7eZcn.getParent();
	if(!CQaCCxT)
	{
		CQFyf7eZcn.setValid(false);
		return;
	}
	
	return;
}
