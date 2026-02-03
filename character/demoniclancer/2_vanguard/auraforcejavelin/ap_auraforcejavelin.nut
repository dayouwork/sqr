
function sq_AddFunctionName(CQ9m85FEU)
{
	CQ9m85FEU.sq_AddFunctionName("drawAppend", "drawAppend_appendage_AuraForceJavelin")
	CQ9m85FEU.sq_AddFunctionName("proc", "proc_appendage_AuraForceJavelin")
	CQ9m85FEU.sq_AddFunctionName("onStart", "onStart_appendage_AuraForceJavelin")
	CQ9m85FEU.sq_AddFunctionName("onEnd", "onEnd_appendage_AuraForceJavelin")
	CQ9m85FEU.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_AuraForceJavelin")
}

function onVaildTimeEnd_appendage_AuraForceJavelin(CQtTOxtjVfC)
{
	if(!CQtTOxtjVfC) return;

	local CQB78y82 = CQtTOxtjVfC.getParent();
	local CQvVOFLGGS = CQtTOxtjVfC.getSource();

	if(!CQvVOFLGGS || !CQB78y82) {
		CQtTOxtjVfC.setValid(false);
		return;
	}

}

function proc_appendage_AuraForceJavelin(CQDDz3E)
{
	if(!CQDDz3E)	return;
	local CQRoLTnRw = CQDDz3E.getParent();
	if(!CQRoLTnRw)
	{
		CQDDz3E.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_AuraForceJavelin(CQiqQrdF1XP)
{
	if(!CQiqQrdF1XP)	return;
	local CQHl4SXyY7 = CQiqQrdF1XP.getParent();
	
	return;
}

function onEnd_appendage_AuraForceJavelin(CQj8EMw)
{
	if(!CQj8EMw)	return;
	
	local CQENhjjBh = CQj8EMw.getParent();
	CQENhjjBh = sq_GetCNRDObjectToActiveObject(CQENhjjBh);
	if(!CQENhjjBh) return;
	
	destroyObjectByVar(CQj8EMw, "Pool");
	
	if(!CQENhjjBh.isMovablePos(CQENhjjBh.getXPos(), CQENhjjBh.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQENhjjBh,200);
	return;
}

function drawAppend_appendage_AuraForceJavelin(CQ4GpwMAy5N, CQQEhOAr, CQLwGBe8mH, CQlengk, CQIcNmJsz)
{
	if(!CQ4GpwMAy5N) return;
	local CQ7fysilEFD = CQ4GpwMAy5N.getParent();
	if(!CQ7fysilEFD)
	{
		CQ4GpwMAy5N.setValid(false);
		return;
	}
	
	return;
}
