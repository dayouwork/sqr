
function sq_AddFunctionName(CQSKobdR2cQZ)
{
	CQSKobdR2cQZ.sq_AddFunctionName("proc", "proc_appendage_License")
	CQSKobdR2cQZ.sq_AddFunctionName("onStart", "onStart_appendage_License")
	CQSKobdR2cQZ.sq_AddFunctionName("onEnd", "onEnd_appendage_License")
	CQSKobdR2cQZ.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_License")
}

function onVaildTimeEnd_appendage_License(CQfIRpPDvP2AHr)
{
	if(!CQfIRpPDvP2AHr) return;

	local CQuWDLwyO7i = CQfIRpPDvP2AHr.getParent();
	local CQMtv7jfjzdQJ = CQfIRpPDvP2AHr.getSource();

	if(!CQMtv7jfjzdQJ || !CQuWDLwyO7i) {
		CQfIRpPDvP2AHr.setValid(false);
		return;
	}

}

function proc_appendage_License(CQnbDY1Vys)
{
	if(!CQnbDY1Vys)	return;
	local CQGhviSP65Tf = CQnbDY1Vys.getParent();
	local CQh5VHrcmqH3Fz = CQnbDY1Vys.getSource();
	if(!CQh5VHrcmqH3Fz || !CQGhviSP65Tf) {
		CQnbDY1Vys.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_License(CQpXW567DEn)
{
	if(!CQpXW567DEn)	return;
	local CQ3A8zJZz2BAp = CQpXW567DEn.getParent();
	
	return;
}

function onEnd_appendage_License(CQquOtieEU)
{
	if(!CQquOtieEU)	return;
	
	local CQKUzFYlMF5E = CQquOtieEU.getParent();
	CQKUzFYlMF5E = sq_GetCNRDObjectToActiveObject(CQKUzFYlMF5E);
	if(!CQKUzFYlMF5E) return;
	
	if(!CQKUzFYlMF5E.isMovablePos(CQKUzFYlMF5E.getXPos(), CQKUzFYlMF5E.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQKUzFYlMF5E,200);
	return;
}
