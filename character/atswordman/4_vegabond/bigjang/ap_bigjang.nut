
function sq_AddFunctionName(CQjLsTMOC4)
{
	CQjLsTMOC4.sq_AddFunctionName("proc", "proc_appendage_BigJang")
	CQjLsTMOC4.sq_AddFunctionName("onStart", "onStart_appendage_BigJang")
	CQjLsTMOC4.sq_AddFunctionName("onEnd", "onEnd_appendage_BigJang")
	CQjLsTMOC4.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BigJang")
}

function onVaildTimeEnd_appendage_BigJang(CQEOTrAxqm6O)
{
	if(!CQEOTrAxqm6O) return;

	local CQ4tKAe6FEay39 = CQEOTrAxqm6O.getParent();
	local CQQbmMkL92h = CQEOTrAxqm6O.getSource();

	if(!CQQbmMkL92h || !CQ4tKAe6FEay39) {
		CQEOTrAxqm6O.setValid(false);
		return;
	}

}

function proc_appendage_BigJang(CQLh2j1wanDlL)
{
	if(!CQLh2j1wanDlL)	return;
	local CQl4mQDkMD = CQLh2j1wanDlL.getParent();
	local CQIZ2OYKcMZM = CQLh2j1wanDlL.getSource();
	if(!CQIZ2OYKcMZM || !CQl4mQDkMD) {
		CQLh2j1wanDlL.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_BigJang(CQCXoV7EKvQKGV)
{
	if(!CQCXoV7EKvQKGV)	return;
	local CQcSRRKUgA2OP = CQCXoV7EKvQKGV.getParent();
	
	return;
}

function onEnd_appendage_BigJang(CQAiDmo2PV)
{
	if(!CQAiDmo2PV)	return;
	
	local CQ9mvavG5c9 = CQAiDmo2PV.getParent();
	CQ9mvavG5c9 = sq_GetCNRDObjectToActiveObject(CQ9mvavG5c9);
	if(!CQ9mvavG5c9) return;
	
	if(!CQ9mvavG5c9.isMovablePos(CQ9mvavG5c9.getXPos(), CQ9mvavG5c9.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ9mvavG5c9,200);
	return;
}
