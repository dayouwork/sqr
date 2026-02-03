
function sq_AddFunctionName(CQdjsRqxUNVlc)
{
	CQdjsRqxUNVlc.sq_AddFunctionName("proc", "proc_appendage_ShowDown")
	CQdjsRqxUNVlc.sq_AddFunctionName("onStart", "onStart_appendage_ShowDown")
	CQdjsRqxUNVlc.sq_AddFunctionName("onEnd", "onEnd_appendage_ShowDown")
	CQdjsRqxUNVlc.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ShowDown")
}

function onVaildTimeEnd_appendage_ShowDown(CQy56mgCVf)
{
	if(!CQy56mgCVf) return;

	local CQNXssBIlt41 = CQy56mgCVf.getParent();
	local CQbSkXOwFCo3T1 = CQy56mgCVf.getSource();

	if(!CQbSkXOwFCo3T1 || !CQNXssBIlt41) {
		CQy56mgCVf.setValid(false);
		return;
	}

}

function proc_appendage_ShowDown(CQFiJdQ699f)
{
	if(!CQFiJdQ699f)	return;
	local CQgomn4KwrASl = CQFiJdQ699f.getParent();
	local CQoq2pGE1Z = CQFiJdQ699f.getSource();
	if(!CQoq2pGE1Z || !CQgomn4KwrASl) {
		CQFiJdQ699f.setValid(false);
		return;
	}
	if(CQoq2pGE1Z.getState() != STATE_SHOWDOWN)
		CQFiJdQ699f.setValid(false);
	return;
}

function onStart_appendage_ShowDown(CQ2lo4ykYTKQ)
{
	if(!CQ2lo4ykYTKQ)	return;
	local CQm8Rlx2IwUchN = CQ2lo4ykYTKQ.getParent();
	
	return;
}

function onEnd_appendage_ShowDown(CQJBiW5GhKM)
{
	if(!CQJBiW5GhKM)	return;
	
	local CQkFRDHUyjt34 = CQJBiW5GhKM.getParent();
	CQkFRDHUyjt34 = sq_GetCNRDObjectToActiveObject(CQkFRDHUyjt34);
	if(!CQkFRDHUyjt34) return;
	
	if(!CQkFRDHUyjt34.isMovablePos(CQkFRDHUyjt34.getXPos(), CQkFRDHUyjt34.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQkFRDHUyjt34,200);
	return;
}
