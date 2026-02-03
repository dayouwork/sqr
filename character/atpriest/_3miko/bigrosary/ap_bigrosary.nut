
function sq_AddFunctionName(CQXTNc3HJjk)
{
	CQXTNc3HJjk.sq_AddFunctionName("drawAppend", "drawAppend_appendage_BigRosary")
	CQXTNc3HJjk.sq_AddFunctionName("proc", "proc_appendage_BigRosary")
	CQXTNc3HJjk.sq_AddFunctionName("onStart", "onStart_appendage_BigRosary")
	CQXTNc3HJjk.sq_AddFunctionName("onEnd", "onEnd_appendage_BigRosary")
	CQXTNc3HJjk.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BigRosary")
}

function onVaildTimeEnd_appendage_BigRosary(CQx8tyFU)
{
	if(!CQx8tyFU) return;

	local CQOB9GtgOH = CQx8tyFU.getParent();
	local CQ8FP48M3gV = CQx8tyFU.getSource();

	if(!CQ8FP48M3gV || !CQOB9GtgOH) {
		CQx8tyFU.setValid(false);
		return;
	}

}

function proc_appendage_BigRosary(CQWp9lLu)
{
	if(!CQWp9lLu)	return;
	local CQVQOWpvXN = CQWp9lLu.getParent();
	if(!CQVQOWpvXN)
	{
		CQWp9lLu.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_BigRosary(CQYzzDbNmfoK)
{
	if(!CQYzzDbNmfoK)	return;
	local CQS9Z19AD = CQYzzDbNmfoK.getParent();
	appendage_onStart_BigRosary(CQYzzDbNmfoK);
	return;
}

function onEnd_appendage_BigRosary(CQfNwkXW8VA)
{
	if(!CQfNwkXW8VA)	return;
	
	local CQuG5ww9 = CQfNwkXW8VA.getParent();
	CQuG5ww9 = sq_GetCNRDObjectToActiveObject(CQuG5ww9);
	if(!CQuG5ww9) return;
	
	if(!CQuG5ww9.isMovablePos(CQuG5ww9.getXPos(), CQuG5ww9.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQuG5ww9,200);
	return;
}

function drawAppend_appendage_BigRosary(CQMEEPjCMr, CQnajNMIcZUc, CQGeEgAzK, CQhcjqe6gwt, CQpfHIkK)
{
	if(!CQMEEPjCMr) return;
	local CQ32nCHQ4j = CQMEEPjCMr.getParent();
	if(!CQ32nCHQ4j)
	{
		CQMEEPjCMr.setValid(false);
		return;
	}
	
	return;
}
