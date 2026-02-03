
function sq_AddFunctionName(CQBImTcCTQ)
{
	CQBImTcCTQ.sq_AddFunctionName("drawAppend", "drawAppend_appendage_ManaExtract")
	CQBImTcCTQ.sq_AddFunctionName("proc", "proc_appendage_ManaExtract")
	CQBImTcCTQ.sq_AddFunctionName("onStart", "onStart_appendage_ManaExtract")
	CQBImTcCTQ.sq_AddFunctionName("onEnd", "onEnd_appendage_ManaExtract")
	CQBImTcCTQ.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ManaExtract")
}

function onVaildTimeEnd_appendage_ManaExtract(CQYW2r6)
{
	if(!CQYW2r6) return;

	local CQSvoSJx = CQYW2r6.getParent();
	local CQfggMU6QU = CQYW2r6.getSource();

	if(!CQfggMU6QU || !CQSvoSJx) {
		CQYW2r6.setValid(false);
		return;
	}

}

function proc_appendage_ManaExtract(CQu3Djf)
{
	if(!CQu3Djf)	return;
	local CQMLvwCwc = CQu3Djf.getParent();
	if(!CQMLvwCwc)
	{
		CQu3Djf.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ManaExtract(CQnOBOsksbs)
{
	if(!CQnOBOsksbs)	return;
	local CQGtvBq3 = CQnOBOsksbs.getParent();
	
	return;
}

function onEnd_appendage_ManaExtract(CQhbBRgEtN)
{
	if(!CQhbBRgEtN)	return;
	
	local CQqhWmD = CQhbBRgEtN.getParent();
	CQqhWmD = sq_GetCNRDObjectToActiveObject(CQqhWmD);
	if(!CQqhWmD) return;
	
	if(!CQqhWmD.isMovablePos(CQqhWmD.getXPos(), CQqhWmD.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQqhWmD,200);
	return;
}

function drawAppend_appendage_ManaExtract(CQK48sWgUPC, CQTZOXlG, CQsPzd3i7x, CQ6yZuF, CQeUlGtNB)
{
	if(!CQK48sWgUPC) return;
	local CQXkL48SwQP = CQK48sWgUPC.getParent();
	if(!CQXkL48SwQP)
	{
		CQK48sWgUPC.setValid(false);
		return;
	}
	
	return;
}
