
function sq_AddFunctionName(CQFeTw67YXcE)
{
	CQFeTw67YXcE.sq_AddFunctionName("drawAppend", "drawAppend_appendage_MalleusMaleficarum")
	CQFeTw67YXcE.sq_AddFunctionName("proc", "proc_appendage_MalleusMaleficarum")
	CQFeTw67YXcE.sq_AddFunctionName("onStart", "onStart_appendage_MalleusMaleficarum")
	CQFeTw67YXcE.sq_AddFunctionName("onEnd", "onEnd_appendage_MalleusMaleficarum")
	CQFeTw67YXcE.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_MalleusMaleficarum")
}

function onVaildTimeEnd_appendage_MalleusMaleficarum(CQgrKOaOI)
{
	if(!CQgrKOaOI) return;

	local CQoYTBUw3sq = CQgrKOaOI.getParent();
	local CQ2RKgfT = CQgrKOaOI.getSource();

	if(!CQ2RKgfT || !CQoYTBUw3sq) {
		CQgrKOaOI.setValid(false);
		return;
	}

}

function proc_appendage_MalleusMaleficarum(CQk3mmCLZk)
{
	if(!CQk3mmCLZk)	return;
	local CQaL2sIEj = CQk3mmCLZk.getParent();
	if(!CQaL2sIEj)
	{
		CQk3mmCLZk.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_MalleusMaleficarum(CQ5OoCqmS2I)
{
	
}

function onStart_appendage_MalleusMaleficarum(CQwtgdg3)
{
	if(!CQwtgdg3)	return;
	local CQZbFnDGpi = CQwtgdg3.getParent();
	appendage_onStart_MalleusMaleficarum(CQwtgdg3);
	return;
}

function onEnd_appendage_MalleusMaleficarum(CQzhRpWUNMbv)
{
	if(!CQzhRpWUNMbv)	return;
	
	local CQO4DLlgx = CQzhRpWUNMbv.getParent();
	CQO4DLlgx = sq_GetCNRDObjectToActiveObject(CQO4DLlgx);
	if(!CQO4DLlgx) return;
	
	if(!CQO4DLlgx.isMovablePos(CQO4DLlgx.getXPos(), CQO4DLlgx.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQO4DLlgx,200);
	return;
}

function drawAppend_appendage_MalleusMaleficarum(CQ8Zv83MJAe, CQWPBYFu, CQVyWitvWc, CQYn8J8d4ORJ, CQSjO5ZAb)
{
	if(!CQ8Zv83MJAe) return;
	local CQf5zxEWPzz = CQ8Zv83MJAe.getParent();
	if(!CQf5zxEWPzz)
	{
		CQ8Zv83MJAe.setValid(false);
		return;
	}
	
	return;
}
