
function sq_AddFunctionName(CQzz2kiCp8)
{
	CQzz2kiCp8.sq_AddFunctionName("drawAppend", "drawAppend_appendage_PartisanMastery")
	CQzz2kiCp8.sq_AddFunctionName("proc", "proc_appendage_PartisanMastery")
	CQzz2kiCp8.sq_AddFunctionName("onStart", "onStart_appendage_PartisanMastery")
	CQzz2kiCp8.sq_AddFunctionName("onEnd", "onEnd_appendage_PartisanMastery")
	CQzz2kiCp8.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_PartisanMastery")
}

function onVaildTimeEnd_appendage_PartisanMastery(CQO9iwY)
{
	if(!CQO9iwY) return;

	local CQ8N1PVze = CQO9iwY.getParent();
	local CQWGiBIX2T7 = CQO9iwY.getSource();

	if(!CQWGiBIX2T7 || !CQ8N1PVze) {
		CQO9iwY.setValid(false);
		return;
	}

}

function proc_appendage_PartisanMastery(CQVERgqI)
{
	if(!CQVERgqI)	return;
	local CQYwDqgQOK = CQVERgqI.getParent();
	if(!CQYwDqgQOK)
	{
		CQVERgqI.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_PartisanMastery(CQScYsB)
{
	if(!CQScYsB)	return;
	local CQffVCOKu = CQScYsB.getParent();
	
	return;
}

function onEnd_appendage_PartisanMastery(CQu1WflpXGX)
{
	if(!CQu1WflpXGX)	return;
	
	local CQMJ8n3j = CQu1WflpXGX.getParent();
	CQMJ8n3j = sq_GetCNRDObjectToActiveObject(CQMJ8n3j);
	if(!CQMJ8n3j) return;
	
	if(!CQMJ8n3j.isMovablePos(CQMJ8n3j.getXPos(), CQMJ8n3j.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQMJ8n3j,200);
	return;
}

function drawAppend_appendage_PartisanMastery(CQnsrEF2Du, CQGr7Zt, CQhYI8xnE, CQpRlv5RMtO, CQK2LiEN)
{
	if(!CQnsrEF2Du) return;
	local CQTKqJn = CQnsrEF2Du.getParent();
	if(!CQTKqJn)
	{
		CQnsrEF2Du.setValid(false);
		return;
	}
	
	return;
}
