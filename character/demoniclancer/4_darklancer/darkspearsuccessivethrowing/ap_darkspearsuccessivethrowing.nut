
function sq_AddFunctionName(CQlrpvlvAXA)
{
	CQlrpvlvAXA.sq_AddFunctionName("drawAppend", "drawAppend_appendage_DarkSpearSuccessivethrowing")
	CQlrpvlvAXA.sq_AddFunctionName("proc", "proc_appendage_DarkSpearSuccessivethrowing")
	CQlrpvlvAXA.sq_AddFunctionName("onStart", "onStart_appendage_DarkSpearSuccessivethrowing")
	CQlrpvlvAXA.sq_AddFunctionName("onEnd", "onEnd_appendage_DarkSpearSuccessivethrowing")
	CQlrpvlvAXA.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DarkSpearSuccessivethrowing")
}

function onVaildTimeEnd_appendage_DarkSpearSuccessivethrowing(CQnLcHdYw3)
{
	if(!CQnLcHdYw3) return;

	local CQBEanlPw = CQnLcHdYw3.getParent();
	local CQr2h6t = CQnLcHdYw3.getSource();

	if(!CQr2h6t || !CQBEanlPw) {
		CQnLcHdYw3.setValid(false);
		return;
	}

}

function proc_appendage_DarkSpearSuccessivethrowing(CQCLFxzzw)
{
	if(!CQCLFxzzw)	return;
	local CQxObyLXGqt = CQCLFxzzw.getParent();
	if(!CQxObyLXGqt)
	{
		CQCLFxzzw.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DarkSpearSuccessivethrowing(CQttNGp)
{
	if(!CQttNGp)	return;
	local CQBby3bQsha = CQttNGp.getParent();
	
	return;
}

function onEnd_appendage_DarkSpearSuccessivethrowing(CQvhdld5)
{
	if(!CQvhdld5)	return;
	
	local CQD4PrXKtF = CQvhdld5.getParent();
	CQD4PrXKtF = sq_GetCNRDObjectToActiveObject(CQD4PrXKtF);
	if(!CQD4PrXKtF) return;
	
	if(!CQD4PrXKtF.isMovablePos(CQD4PrXKtF.getXPos(), CQD4PrXKtF.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQD4PrXKtF,200);
	return;
}

function drawAppend_appendage_DarkSpearSuccessivethrowing(CQRZxSa, CQiPP1jjj, CQ1yxjM2SVw, CQUuZwAG, CQHUwPenqW)
{
	if(!CQRZxSa) return;
	local CQjk5Bk = CQRZxSa.getParent();
	if(!CQjk5Bk)
	{
		CQRZxSa.setValid(false);
		return;
	}
	
	return;
}
