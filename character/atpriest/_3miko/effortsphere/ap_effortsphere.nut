
function sq_AddFunctionName(CQyNjzFYI)
{
	CQyNjzFYI.sq_AddFunctionName("drawAppend", "drawAppend_appendage_EffortSphere")
	CQyNjzFYI.sq_AddFunctionName("proc", "proc_appendage_EffortSphere")
	CQyNjzFYI.sq_AddFunctionName("onStart", "onStart_appendage_EffortSphere")
	CQyNjzFYI.sq_AddFunctionName("onEnd", "onEnd_appendage_EffortSphere")
	CQyNjzFYI.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_EffortSphere")
}

function onVaildTimeEnd_appendage_EffortSphere(CQNGpWv93Hc)
{
	if(!CQNGpWv93Hc) return;

	local CQbEhD8A = CQNGpWv93Hc.getParent();
	local CQoaG2ZrXU = CQNGpWv93Hc.getSource();

	if(!CQoaG2ZrXU || !CQbEhD8A) {
		CQNGpWv93Hc.setValid(false);
		return;
	}

}

function proc_appendage_EffortSphere(CQ2enkEzk)
{
	if(!CQ2enkEzk)	return;
	local CQmcMenXufu = CQ2enkEzk.getParent();
	if(!CQmcMenXufu)
	{
		CQ2enkEzk.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_EffortSphere(CQJfyPds)
{
	if(!CQJfyPds)	return;
	local CQk1dNPQqS = CQJfyPds.getParent();
	appendage_onStart_EffortSphere(CQJfyPds);
	return;
}

function onEnd_appendage_EffortSphere(CQaJAhw5N9TY)
{
	if(!CQaJAhw5N9TY)	return;
	
	local CQ5sdqjJx = CQaJAhw5N9TY.getParent();
	CQ5sdqjJx = sq_GetCNRDObjectToActiveObject(CQ5sdqjJx);
	if(!CQ5sdqjJx) return;
	
	if(!CQ5sdqjJx.isMovablePos(CQ5sdqjJx.getXPos(), CQ5sdqjJx.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ5sdqjJx,200);
	return;
}

function drawAppend_appendage_EffortSphere(CQwrPIMqaXb, CQZvxVAj, CQzgXfe2Ww, CQO3eU6oLK5p, CQ8L6EJnn)
{
	if(!CQwrPIMqaXb) return;
	local CQWOaZiRAqR = CQwrPIMqaXb.getParent();
	if(!CQWOaZiRAqR)
	{
		CQwrPIMqaXb.setValid(false);
		return;
	}
	
	return;
}
