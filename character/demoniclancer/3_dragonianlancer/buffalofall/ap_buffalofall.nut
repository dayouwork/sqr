
function sq_AddFunctionName(CQ9xqXrdM)
{
	CQ9xqXrdM.sq_AddFunctionName("proc", "proc_appendage_Buffalofall")
	CQ9xqXrdM.sq_AddFunctionName("onStart", "onStart_appendage_Buffalofall")
	CQ9xqXrdM.sq_AddFunctionName("onEnd", "onEnd_appendage_Buffalofall")
}

function onStart_appendage_Buffalofall(CQtd3dTVciE)
{
	if(!CQtd3dTVciE)	return;
	local CQB1mb2P = CQtd3dTVciE.getParent();
	
	return;
}

function proc_appendage_Buffalofall(CQvJ2pDxgf)
{
	if(!CQvJ2pDxgf)	return;
	local CQDsoKW = CQvJ2pDxgf.getParent();
	local CQRrg7lO5 = CQvJ2pDxgf.getSource();
	CQRrg7lO5 = sq_GetCNRDObjectToSQRCharacter(CQRrg7lO5);
	if(!CQRrg7lO5 || !CQDsoKW) {
		CQvJ2pDxgf.setValid(false);
		return;
	}
	
	local CQiYFYKeU9q = sq_GetDistancePos(CQRrg7lO5.getXPos(), CQRrg7lO5.getDirection(), 125);
	sq_SetCurrentPos(CQDsoKW, CQiYFYKeU9q, CQRrg7lO5.getYPos()-1, CQDsoKW.getZPos());
	
	if(CQRrg7lO5.getState() != STATE_BUFFALOFALL)
	{
		CQvJ2pDxgf.setValid(false);
		return;
	}
	else
	{
		if(CQRrg7lO5.getSkillSubState() == 2)
			sq_SetCurrentPos(CQDsoKW, CQiYFYKeU9q, CQRrg7lO5.getYPos()-1, 0);
	}
	return;
}

function onEnd_appendage_Buffalofall(CQ1RvuoT)
{
	if(!CQ1RvuoT)	return;
	
	local CQU2BHvLlZ = CQ1RvuoT.getParent();
	CQU2BHvLlZ = sq_GetCNRDObjectToActiveObject(CQU2BHvLlZ);
	if(!CQU2BHvLlZ) return;
	
	if(!CQU2BHvLlZ.isMovablePos(CQU2BHvLlZ.getXPos(), CQU2BHvLlZ.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQU2BHvLlZ,200);
	return;
}
