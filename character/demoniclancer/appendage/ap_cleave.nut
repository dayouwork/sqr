
function sq_AddFunctionName(CQWX4mOK)
{
	CQWX4mOK.sq_AddFunctionName("drawAppend", "drawAppend_appendage_Cleave")
	CQWX4mOK.sq_AddFunctionName("proc", "proc_appendage_Cleave")
	CQWX4mOK.sq_AddFunctionName("onStart", "onStart_appendage_Cleave")
	CQWX4mOK.sq_AddFunctionName("onEnd", "onEnd_appendage_Cleave")
	CQWX4mOK.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Cleave")
}

function onVaildTimeEnd_appendage_Cleave(CQVAEsQERi)
{
	if(!CQVAEsQERi) return;

	local CQYu4Xj = CQVAEsQERi.getParent();
	local CQSUEdM23 = CQVAEsQERi.getSource();

	if(!CQSUEdM23 || !CQYu4Xj) {
		CQVAEsQERi.setValid(false);
		return;
	}

}

function proc_appendage_Cleave(CQfkjbAGbAV)
{
	if(!CQfkjbAGbAV)	return;
	local CQu7Gpxn = CQfkjbAGbAV.getParent();
	if(!CQu7Gpxn)
	{
		CQfkjbAGbAV.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Cleave(CQGVnL5)
{
	if(!CQGVnL5)	return;
	local CQgDM7HN = CQGVnL5.getParent();
	
	return;
}

function onEnd_appendage_Cleave(CQoouYuu86)
{
	if(!CQoouYuu86)	return;
	
	local CQ2qfic = CQoouYuu86.getParent();
	CQ2qfic = sq_GetCNRDObjectToActiveObject(CQ2qfic);
	if(!CQ2qfic) return;
	
	if(!CQ2qfic.isMovablePos(CQ2qfic.getXPos(), CQ2qfic.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ2qfic,200);
	return;
}

function drawAppend_appendage_Cleave(CQmlyH69M, CQJ8d5aAc4K, CQkBAxmr, CQaNctRzgp, CQ5GCFV)
{
	if(!CQmlyH69M) return;
	local CQwEe2IsL = CQmlyH69M.getParent();
	if(!CQwEe2IsL)
	{
		CQmlyH69M.setValid(false);
		return;
	}
	
	return;
}
