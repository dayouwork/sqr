
function sq_AddFunctionName(CQKI4t2moiZ)
{
	CQKI4t2moiZ.sq_AddFunctionName("proc", "proc_appendage_Vespers")
	CQKI4t2moiZ.sq_AddFunctionName("onStart", "onStart_appendage_Vespers")
	CQKI4t2moiZ.sq_AddFunctionName("onEnd", "onEnd_appendage_Vespers")
	CQKI4t2moiZ.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Vespers")
}

function onVaildTimeEnd_appendage_Vespers(CQTWEFih9GqNt)
{
	if(!CQTWEFih9GqNt) return;

	local CQsvj2YGwR = CQTWEFih9GqNt.getParent();
	local CQ6hGT7iHyys = CQTWEFih9GqNt.getSource();

	if(!CQ6hGT7iHyys || !CQsvj2YGwR) {
		CQTWEFih9GqNt.setValid(false);
		return;
	}

}

function proc_appendage_Vespers(CQe4nrKbYS9tzj)
{
	if(!CQe4nrKbYS9tzj)	return;
	local CQX5GAoMIdI = CQe4nrKbYS9tzj.getParent();
	local CQxXnMvS3Wkkx = CQe4nrKbYS9tzj.getSource();
	if(!CQxXnMvS3Wkkx || !CQX5GAoMIdI) {
		CQe4nrKbYS9tzj.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Vespers(CQPAMjVtyX)
{
	if(!CQPAMjVtyX)	return;
	local CQ9uyQIdX8bN = CQPAMjVtyX.getParent();
	
	return;
}

function onEnd_appendage_Vespers(CQtUdOQCmeVHTg)
{
	if(!CQtUdOQCmeVHTg)	return;
	
	local CQBkAVhODLe = CQtUdOQCmeVHTg.getParent();
	CQBkAVhODLe = sq_GetCNRDObjectToActiveObject(CQBkAVhODLe);
	if(!CQBkAVhODLe) return;
	
	if(!CQBkAVhODLe.isMovablePos(CQBkAVhODLe.getXPos(), CQBkAVhODLe.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQBkAVhODLe,200);
	return;
}
