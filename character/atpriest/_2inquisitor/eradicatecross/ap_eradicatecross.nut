
function sq_AddFunctionName(CQ8QzP3x)
{
	CQ8QzP3x.sq_AddFunctionName("drawAppend", "drawAppend_appendage_EradicateCross")
	CQ8QzP3x.sq_AddFunctionName("proc", "proc_appendage_EradicateCross")
	CQ8QzP3x.sq_AddFunctionName("onStart", "onStart_appendage_EradicateCross")
	CQ8QzP3x.sq_AddFunctionName("onEnd", "onEnd_appendage_EradicateCross")
	CQ8QzP3x.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_EradicateCross")
}

function onVaildTimeEnd_appendage_EradicateCross(CQWzZNo7GY)
{
	if(!CQWzZNo7GY) return;

	local CQV9whvZxPzT = CQWzZNo7GY.getParent();
	local CQYM4q9wa = CQWzZNo7GY.getSource();

	if(!CQYM4q9wa || !CQV9whvZxPzT) {
		CQWzZNo7GY.setValid(false);
		return;
	}

}

function proc_appendage_EradicateCross(CQSHEIZT1xm)
{
	if(!CQSHEIZT1xm)	return;
	local CQdajCELWIMJ = CQSHEIZT1xm.getParent();
	local CQyeHfnEL = CQSHEIZT1xm.getSource();
	if(!CQdajCELWIMJ || !CQyeHfnEL)
	{
		CQSHEIZT1xm.setValid(false);
		return;
	}
	if(CQyeHfnEL.getState() == 12)
		CQSHEIZT1xm.setValid(false);
	return;
}

function onStart_appendage_EradicateCross(CQNcUUNmnl7)
{
	if(!CQNcUUNmnl7)	return;
	local CQbfGHP3 = CQNcUUNmnl7.getParent();
	
	return;
}

function onEnd_appendage_EradicateCross(CQo1n5wH63)
{
	if(!CQo1n5wH63)	return;
	
	local CQ2JMxjio = CQo1n5wH63.getParent();
	CQ2JMxjio = sq_GetCNRDObjectToActiveObject(CQ2JMxjio);
	if(!CQ2JMxjio) return;
	
	if(!CQ2JMxjio.isMovablePos(CQ2JMxjio.getXPos(), CQ2JMxjio.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ2JMxjio,200);
	return;
}

function drawAppend_appendage_EradicateCross(CQmKutMgBpY, CQJIdFAM, CQkWA3cSGb, CQavcT6vdS3A, CQ5gCrJds)
{
	if(!CQmKutMgBpY) return;
	local CQw3cAiC2Yd = CQmKutMgBpY.getParent();
	if(!CQw3cAiC2Yd)
	{
		CQmKutMgBpY.setValid(false);
		return;
	}
	
	return;
}
