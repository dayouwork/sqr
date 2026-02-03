
function sq_AddFunctionName(CQcNXBqHjg)
{
	CQcNXBqHjg.sq_AddFunctionName("proc", "proc_appendage_LustHand")
	CQcNXBqHjg.sq_AddFunctionName("onStart", "onStart_appendage_LustHand")
	CQcNXBqHjg.sq_AddFunctionName("onEnd", "onEnd_appendage_LustHand")
}

function proc_appendage_LustHand(CQAGeRgouuie)
{
	if(!CQAGeRgouuie)	return;
	local CQdE6mBnC = CQAGeRgouuie.getParent();
	local CQywssOMqYO = CQAGeRgouuie.getSource();
	CQywssOMqYO = sq_GetCNRDObjectToCharacter(CQywssOMqYO);
	if(!CQdE6mBnC || !CQywssOMqYO)
	{
		CQAGeRgouuie.setValid(false);
		return;
	}
	if(CQywssOMqYO.getState() != STATE_LUSTHAND)
		CQAGeRgouuie.setValid(false);
	return;
}

function onStart_appendage_LustHand(CQNckXQD)
{
	if(!CQNckXQD)	return;
	local CQbfJdhyxC = CQNckXQD.getParent();
	appendage_onStart_LustHand(CQNckXQD);
	return;
}

function onEnd_appendage_LustHand(CQF1mnFdEznF)
{
	if(!CQF1mnFdEznF)	return;
	
	local CQgJJptVM = CQF1mnFdEznF.getParent();
	CQgJJptVM = sq_GetCNRDObjectToActiveObject(CQgJJptVM);
	if(!CQgJJptVM) return;
	
	if(!CQgJJptVM.isMovablePos(CQgJJptVM.getXPos(), CQgJJptVM.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQgJJptVM,200);
	return;
}
