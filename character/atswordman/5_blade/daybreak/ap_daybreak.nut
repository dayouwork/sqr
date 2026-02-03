
function sq_AddFunctionName(CQbNJKpMbKs)
{
	CQbNJKpMbKs.sq_AddFunctionName("proc", "proc_appendage_DayBreak")
	CQbNJKpMbKs.sq_AddFunctionName("onStart", "onStart_appendage_DayBreak")
	CQbNJKpMbKs.sq_AddFunctionName("onEnd", "onEnd_appendage_DayBreak")
	CQbNJKpMbKs.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DayBreak")
}

function onVaildTimeEnd_appendage_DayBreak(CQFGm7bDXkj5e)
{
	if(!CQFGm7bDXkj5e) return;

	local CQgE2cBtkp = CQFGm7bDXkj5e.getParent();
	local CQowouOdiHvN = CQFGm7bDXkj5e.getSource();

	if(!CQowouOdiHvN || !CQgE2cBtkp) {
		CQFGm7bDXkj5e.setValid(false);
		return;
	}

}

function proc_appendage_DayBreak(CQ2xgHQV8gCHm5)
{
	if(!CQ2xgHQV8gCHm5)	return;
	local CQmdD4jOQiw = CQ2xgHQV8gCHm5.getParent();
	local CQJMRzMxMN3tT = CQ2xgHQV8gCHm5.getSource();
	if(!CQJMRzMxMN3tT || !CQmdD4jOQiw) {
		CQ2xgHQV8gCHm5.setValid(false);
		return;
	}
	if(CQJMRzMxMN3tT.getState() != STATE_DAYBREAK)
		CQ2xgHQV8gCHm5.setValid(false);
	return;
}

function onStart_appendage_DayBreak(CQkHDWA7cf)
{
	if(!CQkHDWA7cf)	return;
	local CQaavDxLatfk = CQkHDWA7cf.getParent();
	
	return;
}

function onEnd_appendage_DayBreak(CQZeB25wRVP8hK)
{
	if(!CQZeB25wRVP8hK)	return;
	
	local CQzcWkHTWxlNx = CQZeB25wRVP8hK.getParent();
	CQzcWkHTWxlNx = sq_GetCNRDObjectToActiveObject(CQzcWkHTWxlNx);
	if(!CQzcWkHTWxlNx) return;
	
	if(!CQzcWkHTWxlNx.isMovablePos(CQzcWkHTWxlNx.getXPos(), CQzcWkHTWxlNx.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQzcWkHTWxlNx,200);
	return;
}
