
function sq_AddFunctionName(CQLazx6wqq)
{
	CQLazx6wqq.sq_AddFunctionName("proc", "proc_appendage_AtSpeedSlash")
	CQLazx6wqq.sq_AddFunctionName("onStart", "onStart_appendage_AtSpeedSlash")
	CQLazx6wqq.sq_AddFunctionName("onEnd", "onEnd_appendage_AtSpeedSlash")
	CQLazx6wqq.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_AtSpeedSlash")
}

function onVaildTimeEnd_appendage_AtSpeedSlash(CQleZyJTNJY)
{
	if(!CQleZyJTNJY) return;

	local CQIcwFi3xhXLL = CQleZyJTNJY.getParent();
	local CQCf53vEaU = CQleZyJTNJY.getSource();

	if(!CQCf53vEaU || !CQIcwFi3xhXLL) {
		CQleZyJTNJY.setValid(false);
		return;
	}

}

function proc_appendage_AtSpeedSlash(CQc1ET8mRF3uOj)
{
	if(!CQc1ET8mRF3uOj)	return;
	local CQA24rLhWRi = CQc1ET8mRF3uOj.getParent();
	local CQdKESqG4ydzP = CQc1ET8mRF3uOj.getSource();
	if(!CQdKESqG4ydzP || !CQA24rLhWRi) {
		CQc1ET8mRF3uOj.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_AtSpeedSlash(CQyIjMginS)
{
	if(!CQyIjMginS)	return;
	local CQNWGjBbA9lg = CQyIjMginS.getParent();
	
	return;
}

function onEnd_appendage_AtSpeedSlash(CQbvnwONTWJ4sg)
{
	if(!CQbvnwONTWJ4sg)	return;
	
	local CQFgMOQSoXn = CQbvnwONTWJ4sg.getParent();
	CQFgMOQSoXn = sq_GetCNRDObjectToActiveObject(CQFgMOQSoXn);
	if(!CQFgMOQSoXn) return;
	
	if(!CQFgMOQSoXn.isMovablePos(CQFgMOQSoXn.getXPos(), CQFgMOQSoXn.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQFgMOQSoXn,200);
	return;
}
