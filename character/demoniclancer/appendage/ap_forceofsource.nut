
function sq_AddFunctionName(CQqHriuaM)
{
	CQqHriuaM.sq_AddFunctionName("proc", "proc_appendage_ForceOfSource")
	CQqHriuaM.sq_AddFunctionName("onStart", "onStart_appendage_ForceOfSource")
	CQqHriuaM.sq_AddFunctionName("onEnd", "onEnd_appendage_ForceOfSource")
}

function proc_appendage_ForceOfSource(CQKa7JdTcwy)
{
	if(!CQKa7JdTcwy)	return;
	local CQTer5X3 = CQKa7JdTcwy.getParent();
	if(!CQTer5X3)
	{
		CQKa7JdTcwy.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ForceOfSource(CQsc6xaHg5)
{
	if(!CQsc6xaHg5)	return;
	local CQ6fsyU = CQsc6xaHg5.getParent();
	
	return;
}

function onEnd_appendage_ForceOfSource(CQe1TFRg4)
{
	if(!CQe1TFRg4)	return;
	
	local CQXJK3VMn3v = CQe1TFRg4.getParent();
	CQXJK3VMn3v = sq_GetCNRDObjectToActiveObject(CQXJK3VMn3v);
	if(!CQXJK3VMn3v) return;
	
	if(!CQXJK3VMn3v.isMovablePos(CQXJK3VMn3v.getXPos(), CQXJK3VMn3v.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQXJK3VMn3v,200);
	return;
}
