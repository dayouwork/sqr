
function sq_AddFunctionName(CQEMn88R3sY)
{
	CQEMn88R3sY.sq_AddFunctionName("drawAppend", "drawAppend_appendage_TaserDrive")
	CQEMn88R3sY.sq_AddFunctionName("proc", "proc_appendage_TaserDrive")
	CQEMn88R3sY.sq_AddFunctionName("onStart", "onStart_appendage_TaserDrive")
	CQEMn88R3sY.sq_AddFunctionName("onEnd", "onEnd_appendage_TaserDrive")
	CQEMn88R3sY.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_TaserDrive")
}

function onVaildTimeEnd_appendage_TaserDrive(CQ4HMvLBb4)
{
	if(!CQ4HMvLBb4) return;

	local CQQauop = CQ4HMvLBb4.getParent();
	local CQLeNJbYk = CQ4HMvLBb4.getSource();

	if(!CQLeNJbYk || !CQQauop) {
		CQ4HMvLBb4.setValid(false);
		return;
	}

}

function proc_appendage_TaserDrive(CQlcy6d8i2i)
{
	if(!CQlcy6d8i2i)	return;
	local CQIfdxPX = CQlcy6d8i2i.getParent();
	if(!CQIfdxPX)
	{
		CQlcy6d8i2i.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_TaserDrive(CQ71AywrqD)
{
	if(!CQ71AywrqD)	return;
	local CQrJcGj = CQ71AywrqD.getParent();
	
	return;
}

function onEnd_appendage_TaserDrive(CQCsX3M59)
{
	if(!CQCsX3M59)	return;
	
	local CQcrelAsaAn = CQCsX3M59.getParent();
	CQcrelAsaAn = sq_GetCNRDObjectToActiveObject(CQcrelAsaAn);
	if(!CQcrelAsaAn) return;
	
	if(!CQcrelAsaAn.isMovablePos(CQcrelAsaAn.getXPos(), CQcrelAsaAn.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQcrelAsaAn,200);
	return;
}

function drawAppend_appendage_TaserDrive(CQAYXWeq, CQdReS5jWc, CQyg51H, CQN4akuph, CQbZkwYnAQg)
{
	if(!CQAYXWeq) return;
	local CQFPJP71 = CQAYXWeq.getParent();
	if(!CQFPJP71)
	{
		CQAYXWeq.setValid(false);
		return;
	}
	
	return;
}
