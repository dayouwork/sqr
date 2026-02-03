
function sq_AddFunctionName(CQwARuFQNFw)
{
	CQwARuFQNFw.sq_AddFunctionName("proc", "proc_appendage_OverBlowSlash")
	CQwARuFQNFw.sq_AddFunctionName("onStart", "onStart_appendage_OverBlowSlash")
	CQwARuFQNFw.sq_AddFunctionName("onEnd", "onEnd_appendage_OverBlowSlash")
}

function onStart_appendage_OverBlowSlash(CQZuSHt5xf3sF)
{
	if(!CQZuSHt5xf3sF)	return;
	local CQzUY5xJEt = CQZuSHt5xf3sF.getParent();
	
	return;
}

function proc_appendage_OverBlowSlash(CQOkSz5pfAfb)
{
	if(!CQOkSz5pfAfb)	return;
	local CQ86YtHjr9PkPM = CQOkSz5pfAfb.getParent();
	local CQWCVDu1Krl = CQOkSz5pfAfb.getSource();
	if(!CQWCVDu1Krl || !CQ86YtHjr9PkPM) {
		CQOkSz5pfAfb.setValid(false);
		return;
	}
	
	return;
}

function onEnd_appendage_OverBlowSlash(CQVDr2dFbOJBy)
{
	if(!CQVDr2dFbOJBy)	return;
	CQVDr2dFbOJBy.sq_DeleteAppendages();
	local CQYo7TXnP6 = CQVDr2dFbOJBy.getParent();
	CQYo7TXnP6 = sq_GetCNRDObjectToActiveObject(CQYo7TXnP6);
	if(!CQYo7TXnP6) return;
	
	if(!CQYo7TXnP6.isMovablePos(CQYo7TXnP6.getXPos(), CQYo7TXnP6.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQYo7TXnP6,200);
	return;
}
