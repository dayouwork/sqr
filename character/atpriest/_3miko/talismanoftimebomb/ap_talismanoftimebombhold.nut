
function sq_AddFunctionName(CQZH1wK9Y)
{
	CQZH1wK9Y.sq_AddFunctionName("proc", "proc_appendage_TalismanOfTimeBombHold")
	CQZH1wK9Y.sq_AddFunctionName("onStart", "onStart_appendage_TalismanOfTimeBombHold")
	CQZH1wK9Y.sq_AddFunctionName("onEnd", "onEnd_appendage_TalismanOfTimeBombHold")
}

function proc_appendage_TalismanOfTimeBombHold(CQzauOoALTG)
{
	if(!CQzauOoALTG)	return;
	local CQOef9vW = CQzauOoALTG.getParent();
	local CQ8cSb8xy3 = CQzauOoALTG.getSource();
	if(!CQOef9vW || !CQ8cSb8xy3)
	{
		CQzauOoALTG.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_TalismanOfTimeBombHold(CQWfYoZX6UeU)
{
	if(!CQWfYoZX6UeU)	return;
	local CQV1VKQIm = CQWfYoZX6UeU.getParent();
	
	return;
}

function onEnd_appendage_TalismanOfTimeBombHold(CQYKr6hzB1p)
{
	if(!CQYKr6hzB1p)	return;
	
	local CQSICcN5 = CQYKr6hzB1p.getParent();
	CQSICcN5 = sq_GetCNRDObjectToActiveObject(CQSICcN5);
	if(!CQSICcN5) return;
	
	if(!CQSICcN5.isMovablePos(CQSICcN5.getXPos(), CQSICcN5.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQSICcN5,200);
	return;
}
