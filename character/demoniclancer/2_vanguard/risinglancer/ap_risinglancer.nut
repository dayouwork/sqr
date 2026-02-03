
function sq_AddFunctionName(CQDfoFhPd5)
{
	CQDfoFhPd5.sq_AddFunctionName("drawAppend", "drawAppend_appendage_RisingLancer")
	CQDfoFhPd5.sq_AddFunctionName("proc", "proc_appendage_RisingLancer")
	CQDfoFhPd5.sq_AddFunctionName("onStart", "onStart_appendage_RisingLancer")
	CQDfoFhPd5.sq_AddFunctionName("onEnd", "onEnd_appendage_RisingLancer")
	CQDfoFhPd5.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_RisingLancer")
}

function onVaildTimeEnd_appendage_RisingLancer(CQR1g3N)
{
	if(!CQR1g3N) return;

	local CQiJFTt72 = CQR1g3N.getParent();
	local CQ1svrzZY2X = CQR1g3N.getSource();

	if(!CQ1svrzZY2X || !CQiJFTt72) {
		CQR1g3N.setValid(false);
		return;
	}

}

function proc_appendage_RisingLancer(CQUrBS4a)
{
	if(!CQUrBS4a)	return;
	local CQHYtMGThF = CQUrBS4a.getParent();
	if(!CQHYtMGThF)
	{
		CQUrBS4a.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_RisingLancer(CQjR9jy)
{
	if(!CQjR9jy)	return;
	local CQE2twxH6 = CQjR9jy.getParent();
	
	return;
}

function onEnd_appendage_RisingLancer(CQ4K8O6mmSO)
{
	if(!CQ4K8O6mmSO)	return;
	
	local CQQIOBah = CQ4K8O6mmSO.getParent();
	CQQIOBah = sq_GetCNRDObjectToActiveObject(CQQIOBah);
	if(!CQQIOBah) return;
	
	if(!CQQIOBah.isMovablePos(CQQIOBah.getXPos(), CQQIOBah.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQQIOBah,200);
	return;
}

function drawAppend_appendage_RisingLancer(CQLWzRU1zc, CQltZmf, CQIbwsCbf, CQ7j4Xsfrzr, CQr5EdmS)
{
	if(!CQLWzRU1zc) return;
	local CQCX4n1tv5 = CQLWzRU1zc.getParent();
	if(!CQCX4n1tv5)
	{
		CQLWzRU1zc.setValid(false);
		return;
	}
	
	return;
}
