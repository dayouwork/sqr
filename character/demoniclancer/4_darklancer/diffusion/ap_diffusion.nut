
function sq_AddFunctionName(CQSTKTL)
{
	CQSTKTL.sq_AddFunctionName("proc", "proc_appendage_Diffusion")
	CQSTKTL.sq_AddFunctionName("onStart", "onStart_appendage_Diffusion")
	CQSTKTL.sq_AddFunctionName("onEnd", "onEnd_appendage_Diffusion")
}

function proc_appendage_Diffusion(CQf7qepdO)
{
	if(!CQf7qepdO)	return;
	local CQuV3AbS3zf = CQf7qepdO.getParent();
	local CQMDpf9W = CQf7qepdO.getSource();
	if(!CQuV3AbS3zf || !CQMDpf9W)
	{
		CQf7qepdO.setValid(false);
		return;
	}
	if(CQMDpf9W.getState() == 20)
		CQf7qepdO.setValid(false);
	return;
}

function onStart_appendage_Diffusion(CQnognZxXZ)
{
	if(!CQnognZxXZ)	return;
	local CQGqoEE = CQnognZxXZ.getParent();
	
	return;
}

function onEnd_appendage_Diffusion(CQhlgZhID)
{
	if(!CQhlgZhID)	return;
	
	local CQp8F8Nw83N = CQhlgZhID.getParent();
	CQp8F8Nw83N = sq_GetCNRDObjectToActiveObject(CQp8F8Nw83N);
	if(!CQp8F8Nw83N) return;
	
	if(!CQp8F8Nw83N.isMovablePos(CQp8F8Nw83N.getXPos(), CQp8F8Nw83N.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQp8F8Nw83N,200);
	return;
}
