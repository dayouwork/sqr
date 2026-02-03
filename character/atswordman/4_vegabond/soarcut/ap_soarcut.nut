
function sq_AddFunctionName(CQS4TQucBR)
{
	CQS4TQucBR.sq_AddFunctionName("proc", "proc_appendage_SoarCut")
	CQS4TQucBR.sq_AddFunctionName("onStart", "onStart_appendage_SoarCut")
	CQS4TQucBR.sq_AddFunctionName("onEnd", "onEnd_appendage_SoarCut")
	CQS4TQucBR.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_SoarCut")
}

function onVaildTimeEnd_appendage_SoarCut(CQfZKOc7wyJl)
{
	if(!CQfZKOc7wyJl) return;

	local CQuPTB6OHBn97v = CQfZKOc7wyJl.getParent();
	local CQMuJRJeYdB = CQfZKOc7wyJl.getSource();

	if(!CQMuJRJeYdB || !CQuPTB6OHBn97v) {
		CQfZKOc7wyJl.setValid(false);
		return;
	}

}

function proc_appendage_SoarCut(CQnUmmiTsWrK8)
{
	if(!CQnUmmiTsWrK8)	return;
	local CQpk2sYL2C = CQnUmmiTsWrK8.getParent();
	local CQ36oXCatzEy9H = CQnUmmiTsWrK8.getSource();
	if(!CQ36oXCatzEy9H || !CQpk2sYL2C) {
		CQnUmmiTsWrK8.setValid(false);
		return;
	}
	if(CQ36oXCatzEy9H.getState() != STATE_SOARCUT)
		CQnUmmiTsWrK8.setValid(false);
	return;
}

function onStart_appendage_SoarCut(CQqCgdsmZeg)
{
	if(!CQqCgdsmZeg)	return;
	local CQKSDnq3jLSlN = CQqCgdsmZeg.getParent();
	
	return;
}

function onEnd_appendage_SoarCut(CQTivpgHST)
{
	if(!CQTivpgHST)	return;
	
	local CQsmDLBo7E51 = CQTivpgHST.getParent();
	CQsmDLBo7E51 = sq_GetCNRDObjectToActiveObject(CQsmDLBo7E51);
	if(!CQsmDLBo7E51) return;
	
	if(!CQsmDLBo7E51.isMovablePos(CQsmDLBo7E51.getXPos(), CQsmDLBo7E51.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQsmDLBo7E51,200);
	return;
}
