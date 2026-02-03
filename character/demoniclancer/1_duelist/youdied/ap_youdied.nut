
function sq_AddFunctionName(CQhjaKF)
{
	CQhjaKF.sq_AddFunctionName("proc", "proc_appendage_YouDied")
	CQhjaKF.sq_AddFunctionName("onStart", "onStart_appendage_YouDied")
	CQhjaKF.sq_AddFunctionName("onEnd", "onEnd_appendage_YouDied")
}

function proc_appendage_YouDied(CQpkj7tLe)
{
	if(!CQpkj7tLe)	return;
	local CQ36EYzwJBa = CQpkj7tLe.getParent();
	local CQqCjuLk = CQpkj7tLe.getSource();
	if(!CQ36EYzwJBa || !CQqCjuLk)
	{
		CQpkj7tLe.setValid(false);
		return;
	}
	
	if(CQqCjuLk.getState() != STATE_YOUDIED || CQqCjuLk.getVar("YouDied").getBool(0)) CQpkj7tLe.setValid(false);
	return;
}

function onStart_appendage_YouDied(CQKSHHEKOt)
{
	if(!CQKSHHEKOt)	return;
	local CQTiU4n = CQKSHHEKOt.getParent();
	
	return;
}

function onEnd_appendage_YouDied(CQsmMzdmu)
{
	if(!CQsmMzdmu)	return;
	
	local CQXTutX2 = CQsmMzdmu.getParent();
	CQXTutX2 = sq_GetCNRDObjectToActiveObject(CQXTutX2);
	if(!CQXTutX2) return;
	
	if(!CQXTutX2.isMovablePos(CQXTutX2.getXPos(), CQXTutX2.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQXTutX2,200);
	return;
}
