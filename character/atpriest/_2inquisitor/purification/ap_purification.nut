
function sq_AddFunctionName(CQALUWsRijj)
{
	CQALUWsRijj.sq_AddFunctionName("drawAppend", "drawAppend_appendage_Purification")
	CQALUWsRijj.sq_AddFunctionName("proc", "proc_appendage_Purification")
	CQALUWsRijj.sq_AddFunctionName("onStart", "onStart_appendage_Purification")
	CQALUWsRijj.sq_AddFunctionName("onEnd", "onEnd_appendage_Purification")
	CQALUWsRijj.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Purification")
}

function onVaildTimeEnd_appendage_Purification(CQdO1DqD)
{
	if(!CQdO1DqD) return;

	local CQytu12yQ1 = CQdO1DqD.getParent();
	local CQFbfkDYGgCi = CQdO1DqD.getSource();

	if(!CQFbfkDYGgCi || !CQytu12yQ1) {
		CQdO1DqD.setValid(false);
		return;
	}

}

function proc_appendage_Purification(CQCCLOEdv)
{
	if(!CQCCLOEdv)	return;
	local CQQrglSOtQiD = CQCCLOEdv.getParent();
	if(!CQQrglSOtQiD)
	{
		CQCCLOEdv.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_Purification(CQ2ZSN3c1Y)
{
	
}

function onStart_appendage_Purification(CQmPcgF7Wtf2)
{
	if(!CQmPcgF7Wtf2)	return;
	local CQJyCqvZL = CQmPcgF7Wtf2.getParent();
	appendage_onStart_Purification(CQmPcgF7Wtf2);
	return;
}

function onEnd_appendage_Purification(CQknrI8ehxl)
{
	if(!CQknrI8ehxl)	return;
	
	local CQaj7CLl = CQknrI8ehxl.getParent();
	CQaj7CLl = sq_GetCNRDObjectToActiveObject(CQaj7CLl);
	if(!CQaj7CLl) return;
	
	if(!CQaj7CLl.isMovablePos(CQaj7CLl.getXPos(), CQaj7CLl.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQaj7CLl,200);
	return;
}

function drawAppend_appendage_Purification(CQ5kIfE46Z, CQw7TnnamTNx, CQZVsEdqB, CQzDTZPhz36, CQOoK8wH)
{
	if(!CQ5kIfE46Z) return;
	local CQ8qmvjodo = CQ5kIfE46Z.getParent();
	if(!CQ8qmvjodo)
	{
		CQ5kIfE46Z.setValid(false);
		return;
	}
	
	return;
}
