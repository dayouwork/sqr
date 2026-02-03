
function sq_AddFunctionName(CQn5CSbY3x)
{
	CQn5CSbY3x.sq_AddFunctionName("proc", "proc_appendage_DragonSlayer")
	CQn5CSbY3x.sq_AddFunctionName("onStart", "onStart_appendage_DragonSlayer")
	CQn5CSbY3x.sq_AddFunctionName("onEnd", "onEnd_appendage_DragonSlayer")
}

function proc_appendage_DragonSlayer(CQGXr1B)
{
	if(!CQGXr1B)	return;
	local CQhA7jOPX = CQGXr1B.getParent();
	local CQpiswQrkl3 = CQGXr1B.getSource();
	if(!CQhA7jOPX || !CQpiswQrkl3)
	{
		CQGXr1B.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DragonSlayer(CQ3mTPh8)
{
	if(!CQ3mTPh8)	return;
	local CQqTKBNX84 = CQ3mTPh8.getParent();
	
	return;
}

function onEnd_appendage_DragonSlayer(CQK7qgP)
{
	if(!CQK7qgP)	return;
	
	local CQT8KqzlM = CQK7qgP.getParent();
	CQT8KqzlM = sq_GetCNRDObjectToActiveObject(CQT8KqzlM);
	if(!CQT8KqzlM) return;
	
	if(!CQT8KqzlM.isMovablePos(CQT8KqzlM.getXPos(), CQT8KqzlM.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQT8KqzlM,200);
	return;
}
