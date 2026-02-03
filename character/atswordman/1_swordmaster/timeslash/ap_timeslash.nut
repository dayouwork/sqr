
function sq_AddFunctionName(CQovbxgJ73)
{
	CQovbxgJ73.sq_AddFunctionName("proc", "proc_appendage_TimeSlash")
	CQovbxgJ73.sq_AddFunctionName("onStart", "onStart_appendage_TimeSlash")
	CQovbxgJ73.sq_AddFunctionName("onEnd", "onEnd_appendage_TimeSlash")
	CQovbxgJ73.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_TimeSlash")
}

function onVaildTimeEnd_appendage_TimeSlash(CQ2gNyBpqjx6)
{
	if(!CQ2gNyBpqjx6) return;

	local CQm3yFOjNpLVFO = CQ2gNyBpqjx6.getParent();
	local CQJLd3Q1x1m = CQ2gNyBpqjx6.getSource();

	if(!CQJLd3Q1x1m || !CQm3yFOjNpLVFO) {
		CQ2gNyBpqjx6.setValid(false);
		return;
	}

}

function proc_appendage_TimeSlash(CQkOAlhFJbMaG)
{
	if(!CQkOAlhFJbMaG)	return;
	local CQatxrNnRi = CQkOAlhFJbMaG.getParent();
	local CQ5bXSyfWN8v = CQkOAlhFJbMaG.getSource();
	if(!CQ5bXSyfWN8v || !CQatxrNnRi) {
		CQkOAlhFJbMaG.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_TimeSlash(CQwhxMxB4YshSe)
{
	if(!CQwhxMxB4YshSe)	return;
	local CQZjXj5ybPj = CQwhxMxB4YshSe.getParent();
	
	return;
}

function onEnd_appendage_TimeSlash(CQz5ewHcPVGVi)
{
	if(!CQz5ewHcPVGVi)	return;
	
	local CQOX5OuVkx = CQz5ewHcPVGVi.getParent();
	CQOX5OuVkx = sq_GetCNRDObjectToActiveObject(CQOX5OuVkx);
	if(!CQOX5OuVkx) return;
	
	if(!CQOX5OuVkx.isMovablePos(CQOX5OuVkx.getXPos(), CQOX5OuVkx.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQOX5OuVkx,200);
	return;
}
