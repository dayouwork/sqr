
function sq_AddFunctionName(CQQopDJHx)
{
	CQQopDJHx.sq_AddFunctionName("drawAppend", "drawAppend_appendage_Mirage")
	CQQopDJHx.sq_AddFunctionName("proc", "proc_appendage_Mirage")
	CQQopDJHx.sq_AddFunctionName("onStart", "onStart_appendage_Mirage")
	CQQopDJHx.sq_AddFunctionName("onEnd", "onEnd_appendage_Mirage")
	CQQopDJHx.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Mirage")
}

function onVaildTimeEnd_appendage_Mirage(CQLqh1io)
{
	if(!CQLqh1io) return;

	local CQllGkYh16 = CQLqh1io.getParent();
	local CQI8bw7 = CQLqh1io.getSource();

	if(!CQI8bw7 || !CQllGkYh16) {
		CQLqh1io.setValid(false);
		return;
	}

}

function proc_appendage_Mirage(CQ7BNPsDL)
{
	if(!CQ7BNPsDL)	return;
	local CQrFyNmbn4Q = CQ7BNPsDL.getParent();
	if(!CQrFyNmbn4Q)
	{
		CQ7BNPsDL.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Mirage(CQCpdgRf)
{
	if(!CQCpdgRf)	return;
	local CQcEtqVS6H = CQCpdgRf.getParent();
	
	return;
}

function onEnd_appendage_Mirage(CQAw9II)
{
	if(!CQAw9II)	return;
	
	local CQdxPCqcB = CQAw9II.getParent();
	CQdxPCqcB = sq_GetCNRDObjectToActiveObject(CQdxPCqcB);
	if(!CQdxPCqcB) return;
	
	if(!CQdxPCqcB.isMovablePos(CQdxPCqcB.getXPos(), CQdxPCqcB.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQdxPCqcB,200);
	return;
}

function drawAppend_appendage_Mirage(CQydxf3ClDT, CQNMXUFO, CQbJwEtedt, CQFs5Zz, CQgra84L2)
{
	if(!CQydxf3ClDT) return;
	local CQoY5vGavr5 = CQydxf3ClDT.getParent();
	if(!CQoY5vGavr5)
	{
		CQydxf3ClDT.setValid(false);
		return;
	}
	
	return;
}
