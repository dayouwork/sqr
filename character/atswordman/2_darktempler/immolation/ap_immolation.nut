
function sq_AddFunctionName(CQSfbMc1sN2tN)
{
	CQSfbMc1sN2tN.sq_AddFunctionName("proc", "proc_appendage_Immolation")
	CQSfbMc1sN2tN.sq_AddFunctionName("onStart", "onStart_appendage_Immolation")
	CQSfbMc1sN2tN.sq_AddFunctionName("onEnd", "onEnd_appendage_Immolation")
	CQSfbMc1sN2tN.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Immolation")
}

function onVaildTimeEnd_appendage_Immolation(CQzVIAqnsVb)
{
	if(!CQzVIAqnsVb) return;

	local CQKxkUPRxphnuG = CQzVIAqnsVb.getParent();
	local CQTdJawFa2D = CQzVIAqnsVb.getSource();

	if(!CQTdJawFa2D || !CQKxkUPRxphnuG) {
		CQzVIAqnsVb.setValid(false);
		return;
	}

}

function proc_appendage_Immolation(CQsMUZju1nc7U)
{
	if(!CQsMUZju1nc7U)	return;
	local CQ6H19MvWD = CQsMUZju1nc7U.getParent();
	local CQeaibyBLNQH = CQsMUZju1nc7U.getSource();
	if(!CQeaibyBLNQH || !CQ6H19MvWD) {
		CQsMUZju1nc7U.setValid(false);
		return;
	}
	if(CQsMUZju1nc7U.getTimer().Get() > 300)
		CQsMUZju1nc7U.setValid(false);
	return;
}

function onStart_appendage_Immolation(CQXeRoxAnv2sYF)
{
	if(!CQXeRoxAnv2sYF)	return;
	local CQxcSK5WAAu = CQXeRoxAnv2sYF.getParent();
	
	return;
}

function onEnd_appendage_Immolation(CQPff7J858dnv)
{
	if(!CQPff7J858dnv)	return;
	
	local CQB1SciXixOm = CQPff7J858dnv.getParent();
	CQB1SciXixOm = sq_GetCNRDObjectToActiveObject(CQB1SciXixOm);
	if(!CQB1SciXixOm) return;
	
	if(!CQB1SciXixOm.isMovablePos(CQB1SciXixOm.getXPos(), CQB1SciXixOm.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQB1SciXixOm,200);
	return;
}
