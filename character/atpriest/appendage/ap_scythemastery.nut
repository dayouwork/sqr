
function sq_AddFunctionName(CQC5ASZ9leZ)
{
	CQC5ASZ9leZ.sq_AddFunctionName("drawAppend", "drawAppend_appendage_ScytheMastery")
	CQC5ASZ9leZ.sq_AddFunctionName("proc", "proc_appendage_ScytheMastery")
	CQC5ASZ9leZ.sq_AddFunctionName("onStart", "onStart_appendage_ScytheMastery")
	CQC5ASZ9leZ.sq_AddFunctionName("onEnd", "onEnd_appendage_ScytheMastery")
	CQC5ASZ9leZ.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ScytheMastery")
}

function onVaildTimeEnd_appendage_ScytheMastery(CQcCx1EC)
{
	if(!CQcCx1EC) return;

	local CQAVXknOd6 = CQcCx1EC.getParent();
	local CQdDewdzeQyD = CQcCx1EC.getSource();

	if(!CQdDewdzeQyD || !CQAVXknOd6) {
		CQcCx1EC.setValid(false);
		return;
	}

}

function proc_appendage_ScytheMastery(CQyo6PP6J)
{
	if(!CQyo6PP6J)	return;
	local CQNqsNwLv3I = CQyo6PP6J.getParent();
	if(!CQNqsNwLv3I)
	{
		CQyo6PP6J.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ScytheMastery(CQblkgkQ)
{
	if(!CQblkgkQ)	return;
	local CQF8Jq1kjG = CQblkgkQ.getParent();
	
	return;
}

function onEnd_appendage_ScytheMastery(CQgBksS3u1b5)
{
	if(!CQgBksS3u1b5)	return;
	
	local CQoFJCrpX = CQgBksS3u1b5.getParent();
	CQoFJCrpX = sq_GetCNRDObjectToActiveObject(CQoFJCrpX);
	if(!CQoFJCrpX) return;
	
	if(!CQoFJCrpX.isMovablePos(CQoFJCrpX.getXPos(), CQoFJCrpX.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQoFJCrpX,200);
	return;
}

function drawAppend_appendage_ScytheMastery(CQ2pmf6UmDe, CQmQ1nJ2, CQJziEiF8Y, CQk9RZYuEPRY, CQwND87RM)
{
	if(!CQ2pmf6UmDe) return;
	local CQZGfvKN = CQ2pmf6UmDe.getParent();
	if(!CQZGfvKN)
	{
		CQ2pmf6UmDe.setValid(false);
		return;
	}
	
	return;
}
