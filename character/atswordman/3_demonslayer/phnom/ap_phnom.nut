
function sq_AddFunctionName(CQODWRaCvbVF)
{
	CQODWRaCvbVF.sq_AddFunctionName("proc", "proc_appendage_Phnom")
	CQODWRaCvbVF.sq_AddFunctionName("onStart", "onStart_appendage_Phnom")
	CQODWRaCvbVF.sq_AddFunctionName("onEnd", "onEnd_appendage_Phnom")
	CQODWRaCvbVF.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Phnom")
}

function onVaildTimeEnd_appendage_Phnom(CQ8oVUUWZueEbQ)
{
	if(!CQ8oVUUWZueEbQ) return;

	local CQWqWafxhB4 = CQ8oVUUWZueEbQ.getParent();
	local CQVl8XS6yYpvn = CQ8oVUUWZueEbQ.getSource();

	if(!CQVl8XS6yYpvn || !CQWqWafxhB4) {
		CQ8oVUUWZueEbQ.setValid(false);
		return;
	}

}

function proc_appendage_Phnom(CQY9I9rI6P)
{
	if(!CQY9I9rI6P)	return;
	local CQSNlbTwmCAk = CQY9I9rI6P.getParent();
	local CQfGLo2kDzz8cT = CQY9I9rI6P.getSource();
	if(!CQfGLo2kDzz8cT || !CQSNlbTwmCAk) {
		CQY9I9rI6P.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Phnom(CQnEQ3DKzIL)
{
	if(!CQnEQ3DKzIL)	return;
	local CQGw4lWEE5 = CQnEQ3DKzIL.getParent();
	
	return;
}

function onEnd_appendage_Phnom(CQhxqr7mfTMI)
{
	if(!CQhxqr7mfTMI)	return;
	
	local CQpd3SK2rEttRW = CQhxqr7mfTMI.getParent();
	CQpd3SK2rEttRW = sq_GetCNRDObjectToActiveObject(CQpd3SK2rEttRW);
	if(!CQpd3SK2rEttRW) return;
	
	if(!CQpd3SK2rEttRW.isMovablePos(CQpd3SK2rEttRW.getXPos(), CQpd3SK2rEttRW.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQpd3SK2rEttRW,200);
	return;
}
