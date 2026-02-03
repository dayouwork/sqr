
function sq_AddFunctionName(CQRpGBOt)
{
	CQRpGBOt.sq_AddFunctionName("proc", "proc_appendage_HeadOnCharge")
	CQRpGBOt.sq_AddFunctionName("onStart", "onStart_appendage_HeadOnCharge")
	CQRpGBOt.sq_AddFunctionName("onEnd", "onEnd_appendage_HeadOnCharge")
	CQRpGBOt.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_HeadOnCharge")
}

function onVaildTimeEnd_appendage_HeadOnCharge(CQiQngQcaM)
{
	if(!CQiQngQcaM) return;

	local CQ1zMmh = CQiQngQcaM.getParent();
	local CQj9ysNOW = CQiQngQcaM.getSource();

	if(!CQj9ysNOW || !CQ1zMmh) {
		CQiQngQcaM.setValid(false);
		return;
	}

}

function proc_appendage_HeadOnCharge(CQENdCPe)
{
	if(!CQENdCPe)	return;
	local CQ4GAdz6hc = CQENdCPe.getParent();
	if(!CQ4GAdz6hc)
	{
		CQENdCPe.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_HeadOnCharge(CQQEcn4)
{
	if(!CQQEcn4)	return;
	local CQLwAEGa5 = CQQEcn4.getParent();
	
	return;
}

function onEnd_appendage_HeadOnCharge(CQlrxLukUzP)
{
	if(!CQlrxLukUzP)	return;
	
	local CQIYX8c3 = CQlrxLukUzP.getParent();
	CQIYX8c3 = sq_GetCNRDObjectToActiveObject(CQIYX8c3);
	if(!CQIYX8c3) return;
	
	if(!CQIYX8c3.isMovablePos(CQIYX8c3.getXPos(), CQIYX8c3.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQIYX8c3,200);
	return;
}
