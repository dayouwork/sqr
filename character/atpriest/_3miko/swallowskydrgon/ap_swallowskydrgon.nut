
function sq_AddFunctionName(CQhT9h8l)
{
	CQhT9h8l.sq_AddFunctionName("drawAppend", "drawAppend_appendage_SwallowSkyDrgon")
	CQhT9h8l.sq_AddFunctionName("proc", "proc_appendage_SwallowSkyDrgon")
	CQhT9h8l.sq_AddFunctionName("onStart", "onStart_appendage_SwallowSkyDrgon")
	CQhT9h8l.sq_AddFunctionName("onEnd", "onEnd_appendage_SwallowSkyDrgon")
	CQhT9h8l.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_SwallowSkyDrgon")
}

function onVaildTimeEnd_appendage_SwallowSkyDrgon(CQp7PQL5Zb)
{
	if(!CQp7PQL5Zb) return;

	local CQ3VxOpKjiTA = CQp7PQL5Zb.getParent();
	local CQqDXVnqS = CQp7PQL5Zb.getSource();

	if(!CQqDXVnqS || !CQ3VxOpKjiTA) {
		CQp7PQL5Zb.setValid(false);
		return;
	}

}

function proc_appendage_SwallowSkyDrgon(CQKoeRdj6Yb)
{
	if(!CQKoeRdj6Yb)	return;
	local CQTq5UP2 = CQKoeRdj6Yb.getParent();
	if(!CQTq5UP2)
	{
		CQKoeRdj6Yb.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_SwallowSkyDrgon(CQslwawoBV)
{
	if(!CQslwawoBV)	return;
	local CQ6z5Xjnzx52 = CQslwawoBV.getParent();
	appendage_onStart_SwallowSkyDrgon(CQslwawoBV);
	return;
}

function onEnd_appendage_SwallowSkyDrgon(CQe9a9M1E)
{
	if(!CQe9a9M1E)	return;
	
	local CQPNjbADfXg = CQe9a9M1E.getParent();
	CQPNjbADfXg = sq_GetCNRDObjectToActiveObject(CQPNjbADfXg);
	if(!CQPNjbADfXg) return;
	
	if(!CQPNjbADfXg.isMovablePos(CQPNjbADfXg.getXPos(), CQPNjbADfXg.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQPNjbADfXg,200);
	return;
}

function drawAppend_appendage_SwallowSkyDrgon(CQ9HHpeyrl, CQWaUK5f3ax, CQVe17HB, CQYciYiPPk, CQSfMuYckp1h)
{
	if(!CQ9HHpeyrl) return;
	local CQf1uH78i = CQ9HHpeyrl.getParent();
	if(!CQf1uH78i)
	{
		CQ9HHpeyrl.setValid(false);
		return;
	}
	
	return;
}
