
function sq_AddFunctionName(CQmv3dex)
{
	CQmv3dex.sq_AddFunctionName("proc", "proc_appendage_ServerntLanceAssult")
	CQmv3dex.sq_AddFunctionName("onStart", "onStart_appendage_ServerntLanceAssult")
	CQmv3dex.sq_AddFunctionName("onEnd", "onEnd_appendage_ServerntLanceAssult")
}

function onStart_appendage_ServerntLanceAssult(CQJgpnk7Y)
{
	if(!CQJgpnk7Y)	return;
	local CQk3hp1IInN = CQJgpnk7Y.getParent();
	
	return;
}

function proc_appendage_ServerntLanceAssult(CQaLFLuw)
{
	if(!CQaLFLuw)	return;
	local CQ5Ob8cTtf = CQaLFLuw.getParent();
	local CQwtFY6 = CQaLFLuw.getSource();
	if(!CQwtFY6 || !CQ5Ob8cTtf) {
		CQaLFLuw.setValid(false);
		return;
	}
	
	if(CQaLFLuw.getVar("info").getBool(0)) return;
	local CQZbbiJEU = sq_GetDistancePos(CQwtFY6.getXPos(), CQwtFY6.getDirection(), -25);
	sq_SetCurrentPos(CQ5Ob8cTtf, CQZbbiJEU, CQwtFY6.getYPos()-1, CQ5Ob8cTtf.getZPos());
	
	return;
}

function onEnd_appendage_ServerntLanceAssult(CQzhNJimS8D)
{
	if(!CQzhNJimS8D)	return;
	destroyObjectByVar(CQzhNJimS8D, "pool");
	local CQO4t5Y2 = CQzhNJimS8D.getParent();
	CQO4t5Y2 = sq_GetCNRDObjectToActiveObject(CQO4t5Y2);
	if(!CQO4t5Y2) return;
	
	if(!CQO4t5Y2.isMovablePos(CQO4t5Y2.getXPos(), CQO4t5Y2.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQO4t5Y2,200);
	return;
}
