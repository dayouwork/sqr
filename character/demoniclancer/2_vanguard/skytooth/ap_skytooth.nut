
function sq_AddFunctionName(CQ6fH476dR)
{
	CQ6fH476dR.sq_AddFunctionName("drawAppend", "drawAppend_appendage_SkyTooth")
	CQ6fH476dR.sq_AddFunctionName("proc", "proc_appendage_SkyTooth")
	CQ6fH476dR.sq_AddFunctionName("onStart", "onStart_appendage_SkyTooth")
	CQ6fH476dR.sq_AddFunctionName("onEnd", "onEnd_appendage_SkyTooth")
	CQ6fH476dR.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_SkyTooth")
}

function onVaildTimeEnd_appendage_SkyTooth(CQe2Uzs)
{
	if(!CQe2Uzs) return;

	local CQXK1WqQJ = CQe2Uzs.getParent();
	local CQxIiDgkvdS = CQe2Uzs.getSource();

	if(!CQxIiDgkvdS || !CQXK1WqQJ) {
		CQe2Uzs.setValid(false);
		return;
	}

}

function proc_appendage_SkyTooth(CQPW11B3)
{
	if(!CQPW11B3)	return;
	local CQ9vukOpjX = CQPW11B3.getParent();
	if(!CQ9vukOpjX)
	{
		CQPW11B3.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_SkyTooth(CQtbfeQ)
{
	if(!CQtbfeQ)	return;
	local CQBhSP3gX = CQtbfeQ.getParent();
	
	return;
}

function onEnd_appendage_SkyTooth(CQv4YNFFmLy)
{
	if(!CQv4YNFFmLy)	return;
	
	local CQiZVhtu = CQv4YNFFmLy.getParent();
	CQiZVhtu = sq_GetCNRDObjectToActiveObject(CQiZVhtu);
	if(!CQiZVhtu) return;
	
	if(!CQiZVhtu.isMovablePos(CQiZVhtu.getXPos(), CQiZVhtu.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQiZVhtu,200);
	return;
}

function drawAppend_appendage_SkyTooth(CQ1Prqz, CQUy7I4NE, CQHnrVHAMhG, CQjj7fnW, CQE5IUd9KF)
{
	if(!CQ1Prqz) return;
	local CQ4CTEX = CQ1Prqz.getParent();
	if(!CQ4CTEX)
	{
		CQ1Prqz.setValid(false);
		return;
	}
	
	return;
}
