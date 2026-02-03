
function sq_AddFunctionName(CQiUGGtVbK)
{
	CQiUGGtVbK.sq_AddFunctionName("proc", "proc_appendage_Scaffold")
	CQiUGGtVbK.sq_AddFunctionName("onStart", "onStart_appendage_Scaffold")
	CQiUGGtVbK.sq_AddFunctionName("onEnd", "onEnd_appendage_Scaffold")
}

function proc_appendage_Scaffold(CQONI7UCBMckjp)
{
	if(!CQONI7UCBMckjp)	return;
	local CQTyHKtxB8rOy = CQONI7UCBMckjp.getParent();
	local CQHVyWG7iHr = CQONI7UCBMckjp.getSource();
	if(!CQHVyWG7iHr || !CQTyHKtxB8rOy) {
		CQONI7UCBMckjp.setValid(false);
		return;
	}
	if(CQHVyWG7iHr.getState() == 21)
		CQONI7UCBMckjp.setValid(false);
	
	if(CQHVyWG7iHr.getZPos() > 40)
		sq_SetCurrentPos(CQTyHKtxB8rOy, CQHVyWG7iHr.getXPos(), CQHVyWG7iHr.getYPos()-1, CQHVyWG7iHr.getZPos() - 40);
	
	return;
}

function onStart_appendage_Scaffold(CQjDdDyZVg6dS)
{
	if(!CQjDdDyZVg6dS)	return;
	local CQEFA29sQu = CQjDdDyZVg6dS.getParent();
	
	return;
}

function onEnd_appendage_Scaffold(CQ4p9kXTGFgK)
{
	if(!CQ4p9kXTGFgK)	return;
	
	local CQQQPea4dfSPI2 = CQ4p9kXTGFgK.getParent();
	CQQQPea4dfSPI2 = sq_GetCNRDObjectToActiveObject(CQQQPea4dfSPI2);
	if(!CQQQPea4dfSPI2) return;
	
	if(!CQQQPea4dfSPI2.isMovablePos(CQQQPea4dfSPI2.getXPos(), CQQQPea4dfSPI2.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQQQPea4dfSPI2,200);
	return;
}
