
function sq_AddFunctionName(CQRahuFOU7M79)
{
	CQRahuFOU7M79.sq_AddFunctionName("proc", "proc_appendage_StraightShot")
	CQRahuFOU7M79.sq_AddFunctionName("onStart", "onStart_appendage_StraightShot")
	CQRahuFOU7M79.sq_AddFunctionName("onEnd", "onEnd_appendage_StraightShot")
}

function proc_appendage_StraightShot(CQieGHtxSw)
{
	if(!CQieGHtxSw)	return;
	local CQ1cn486lL8H = CQieGHtxSw.getParent();
	local CQUfNzLLp5ss5k = CQieGHtxSw.getSource();
	if(!CQUfNzLLp5ss5k || !CQ1cn486lL8H) {
		CQieGHtxSw.setValid(false);
		return;
	}
	if(CQUfNzLLp5ss5k.getState() != STATE_STRAIGHTSHOT)
		CQieGHtxSw.setValid(false);
	
	return;
}

function onStart_appendage_StraightShot(CQHRytpwNqj)
{
	if(!CQHRytpwNqj)	return;
	local CQj2dDnkwHFuX = CQHRytpwNqj.getParent();
	
	return;
}

function onEnd_appendage_StraightShot(CQQKy2d3Hh)
{
	if(!CQQKy2d3Hh)	return;
	
	local CQLIdkXEfUCzCO = CQQKy2d3Hh.getParent();
	CQLIdkXEfUCzCO = sq_GetCNRDObjectToActiveObject(CQLIdkXEfUCzCO);
	if(!CQLIdkXEfUCzCO) return;
	
	if(!CQLIdkXEfUCzCO.isMovablePos(CQLIdkXEfUCzCO.getXPos(), CQLIdkXEfUCzCO.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQLIdkXEfUCzCO,200);
	return;
}
