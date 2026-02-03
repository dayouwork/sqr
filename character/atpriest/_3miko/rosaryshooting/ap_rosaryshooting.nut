
function sq_AddFunctionName(CQzptQ7GS)
{
	CQzptQ7GS.sq_AddFunctionName("drawAppend", "drawAppend_appendage_RosaryShooting")
	CQzptQ7GS.sq_AddFunctionName("proc", "proc_appendage_RosaryShooting")
	CQzptQ7GS.sq_AddFunctionName("onStart", "onStart_appendage_RosaryShooting")
	CQzptQ7GS.sq_AddFunctionName("onEnd", "onEnd_appendage_RosaryShooting")
	CQzptQ7GS.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_RosaryShooting")
}

function onVaildTimeEnd_appendage_RosaryShooting(CQOQ9IKi7xw)
{
	if(!CQOQ9IKi7xw) return;

	local CQ8ztVmR = CQOQ9IKi7xw.getParent();
	local CQW99RRNN5 = CQOQ9IKi7xw.getSource();

	if(!CQW99RRNN5 || !CQ8ztVmR) {
		CQOQ9IKi7xw.setValid(false);
		return;
	}

}

function proc_appendage_RosaryShooting(CQVdOUVuxQfB)
{
	if(!CQVdOUVuxQfB)	return;
	local CQYMzJOYJ = CQVdOUVuxQfB.getParent();
	if(!CQYMzJOYJ)
	{
		CQVdOUVuxQfB.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_RosaryShooting(CQSHZ5Q9R3l)
{
	if(!CQSHZ5Q9R3l)	return;
	local CQfawxhA = CQSHZ5Q9R3l.getParent();
	
	return;
}

function onEnd_appendage_RosaryShooting(CQue5yFr3G)
{
	if(!CQue5yFr3G)	return;
	
	local CQMcEFtzb1Nj = CQue5yFr3G.getParent();
	CQMcEFtzb1Nj = sq_GetCNRDObjectToActiveObject(CQMcEFtzb1Nj);
	if(!CQMcEFtzb1Nj) return;
	
	if(!CQMcEFtzb1Nj.isMovablePos(CQMcEFtzb1Nj.getXPos(), CQMcEFtzb1Nj.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQMcEFtzb1Nj,200);
	return;
}

function drawAppend_appendage_RosaryShooting(CQnf43zXX, CQG1El4skS6, CQhJjrGQ, CQqsGSy58YhK, CQKWn19KQ)
{
	if(!CQnf43zXX) return;
	local CQTvMjXpG7c = CQnf43zXX.getParent();
	if(!CQTvMjXpG7c)
	{
		CQnf43zXX.setValid(false);
		return;
	}
	
	return;
}
