
function sq_AddFunctionName(CQzksegI)
{
	CQzksegI.sq_AddFunctionName("drawAppend", "drawAppend_appendage_Crescent")
	CQzksegI.sq_AddFunctionName("proc", "proc_appendage_Crescent")
	CQzksegI.sq_AddFunctionName("onStart", "onStart_appendage_Crescent")
	CQzksegI.sq_AddFunctionName("onEnd", "onEnd_appendage_Crescent")
	CQzksegI.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Crescent")
}

function onVaildTimeEnd_appendage_Crescent(CQO65ABwOP)
{
	if(!CQO65ABwOP) return;

	local CQ8CaMO = CQO65ABwOP.getParent();
	local CQWSkhQKu = CQO65ABwOP.getSource();

	if(!CQWSkhQKu || !CQ8CaMO) {
		CQO65ABwOP.setValid(false);
		return;
	}

}

function onStart_appendage_Crescent(CQViJQ3ECIS)
{
	if(!CQViJQ3ECIS)	return;
	local CQYmmOFk = CQViJQ3ECIS.getParent();
	
	return;
}

function proc_appendage_Crescent(CQST1Vt2FQ)
{
	if(!CQST1Vt2FQ)	return;
	local CQf7iRx = CQST1Vt2FQ.getParent();
	local CQuVRU5Ua = CQST1Vt2FQ.getSource();
	if(!CQf7iRx || !CQuVRU5Ua)
	{
		CQST1Vt2FQ.setValid(false);
		return;
	}
	
	return;
}

function onEnd_appendage_Crescent(CQMDiaHg1Uy)
{
	if(!CQMDiaHg1Uy)	return;
	
	local CQnoRXnN = CQMDiaHg1Uy.getParent();
	CQnoRXnN = sq_GetCNRDObjectToActiveObject(CQnoRXnN);
	if(!CQnoRXnN) return;
	
	if(!CQnoRXnN.isMovablePos(CQnoRXnN.getXPos(), CQnoRXnN.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQnoRXnN, 600);
	return;
}

function drawAppend_appendage_Crescent(CQGQS9duL1, CQhzYbX, CQp9VpaBt, CQ3NWKUA5Nv, CQqM77fW)
{
	if(!CQGQS9duL1) return;
	local CQKHIYA8VP = CQGQS9duL1.getParent();
	if(!CQKHIYA8VP)
	{
		CQGQS9duL1.setValid(false);
		return;
	}
	
	return;
}
