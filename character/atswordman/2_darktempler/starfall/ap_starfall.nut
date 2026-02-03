
function sq_AddFunctionName(CQydxPgUDiRSq)
{
	CQydxPgUDiRSq.sq_AddFunctionName("proc", "proc_appendage_StarFall")
	CQydxPgUDiRSq.sq_AddFunctionName("onStart", "onStart_appendage_StarFall")
	CQydxPgUDiRSq.sq_AddFunctionName("onEnd", "onEnd_appendage_StarFall")
	CQydxPgUDiRSq.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_StarFall")
}

function onVaildTimeEnd_appendage_StarFall(CQNMXNDRzN)
{
	if(!CQNMXNDRzN) return;

	local CQbHwhtFEYzw = CQNMXNDRzN.getParent();
	local CQFa5qzuMALcb3 = CQNMXNDRzN.getSource();

	if(!CQFa5qzuMALcb3 || !CQbHwhtFEYzw) {
		CQNMXNDRzN.setValid(false);
		return;
	}

}

function proc_appendage_StarFall(CQgeaI4RrVm)
{
	if(!CQgeaI4RrVm)	return;
	local CQoc5CGBKxM4U = CQgeaI4RrVm.getParent();
	local CQ2fEfyAgI = CQgeaI4RrVm.getSource();
	if(!CQ2fEfyAgI || !CQoc5CGBKxM4U) {
		CQgeaI4RrVm.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_StarFall(CQm1jU9YPX7S)
{
	if(!CQm1jU9YPX7S)	return;
	local CQJ2HEZ85lspY1 = CQm1jU9YPX7S.getParent();
	
	return;
}

function onEnd_appendage_StarFall(CQkKUZEXUaj)
{
	if(!CQkKUZEXUaj)	return;
	
	local CQaI19nrC3FrR = CQkKUZEXUaj.getParent();
	CQaI19nrC3FrR = sq_GetCNRDObjectToActiveObject(CQaI19nrC3FrR);
	if(!CQaI19nrC3FrR) return;
	
	if(!CQaI19nrC3FrR.isMovablePos(CQaI19nrC3FrR.getXPos(), CQaI19nrC3FrR.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQaI19nrC3FrR,200);
	return;
}
