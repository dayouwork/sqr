
function sq_AddFunctionName(CQdV23aAoI21m)
{
	CQdV23aAoI21m.sq_AddFunctionName("proc", "proc_appendage_BloodDemonSword")
	CQdV23aAoI21m.sq_AddFunctionName("onStart", "onStart_appendage_BloodDemonSword")
	CQdV23aAoI21m.sq_AddFunctionName("onEnd", "onEnd_appendage_BloodDemonSword")
	CQdV23aAoI21m.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BloodDemonSword")
}

function onVaildTimeEnd_appendage_BloodDemonSword(CQyDoljW95)
{
	if(!CQyDoljW95) return;

	local CQNo2rM9wTdP = CQyDoljW95.getParent();
	local CQbqoSAXMEOubp = CQyDoljW95.getSource();

	if(!CQbqoSAXMEOubp || !CQNo2rM9wTdP) {
		CQyDoljW95.setValid(false);
		return;
	}

}

function proc_appendage_BloodDemonSword(CQFlg1eIc3T)
{
	if(!CQFlg1eIc3T)	return;
	local CQg8DjkzsUHwn = CQFlg1eIc3T.getParent();
	local CQoBvw15go = CQFlg1eIc3T.getSource();
	if(!CQoBvw15go || !CQg8DjkzsUHwn) {
		CQFlg1eIc3T.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_BloodDemonSword(CQ2FBPustMBR)
{
	if(!CQ2FBPustMBR)	return;
	local CQmptBcQZbr4cm = CQ2FBPustMBR.getParent();
	
	return;
}

function onEnd_appendage_BloodDemonSword(CQJQ8g6kUS5)
{
	if(!CQJQ8g6kUS5)	return;
	
	local CQkxWqKJSBpSY = CQJQ8g6kUS5.getParent();
	CQkxWqKJSBpSY = sq_GetCNRDObjectToActiveObject(CQkxWqKJSBpSY);
	if(!CQkxWqKJSBpSY) return;
	
	if(!CQkxWqKJSBpSY.isMovablePos(CQkxWqKJSBpSY.getXPos(), CQkxWqKJSBpSY.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQkxWqKJSBpSY,200);
	return;
}
