
function sq_AddFunctionName(CQKxv73tNXlhW)
{
	CQKxv73tNXlhW.sq_AddFunctionName("proc", "proc_appendage_Congest")
	CQKxv73tNXlhW.sq_AddFunctionName("onStart", "onStart_appendage_Congest")
	CQKxv73tNXlhW.sq_AddFunctionName("onEnd", "onEnd_appendage_Congest")
	CQKxv73tNXlhW.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Congest")
}

function onVaildTimeEnd_appendage_Congest(CQTfScFdxl)
{
	if(!CQTfScFdxl) return;

	local CQs1YutVJwUC = CQTfScFdxl.getParent();
	local CQ6JVHzOfKNFQJ = CQTfScFdxl.getSource();

	if(!CQ6JVHzOfKNFQJ || !CQs1YutVJwUC) {
		CQTfScFdxl.setValid(false);
		return;
	}

}

function proc_appendage_Congest(CQesW44xrkW)
{
	if(!CQesW44xrkW)	return;
	local CQXr7zG73p7sx = CQesW44xrkW.getParent();
	local CQxYItbLbH = CQesW44xrkW.getSource();
	if(!CQxYItbLbH || !CQXr7zG73p7sx) {
		CQesW44xrkW.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Congest(CQPRlDdwPghn)
{
	if(!CQPRlDdwPghn)	return;
	local CQ92L2XTkiDkkG = CQPRlDdwPghn.getParent();
	
	return;
}

function onEnd_appendage_Congest(CQvKlka4iNc7f)
{
	if(!CQvKlka4iNc7f)	return;
	
	local CQDIKeUEVf = CQvKlka4iNc7f.getParent();
	CQDIKeUEVf = sq_GetCNRDObjectToActiveObject(CQDIKeUEVf);
	if(!CQDIKeUEVf) return;
	
	if(!CQDIKeUEVf.isMovablePos(CQDIKeUEVf.getXPos(), CQDIKeUEVf.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQDIKeUEVf,200);
	return;
}
