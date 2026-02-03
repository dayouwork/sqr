
function sq_AddFunctionName(CQscwuCElczN6)
{
	CQscwuCElczN6.sq_AddFunctionName("proc", "proc_appendage_Professional")
	CQscwuCElczN6.sq_AddFunctionName("onStart", "onStart_appendage_Professional")
	CQscwuCElczN6.sq_AddFunctionName("onEnd", "onEnd_appendage_Professional")
	CQscwuCElczN6.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Professional")
}

function onVaildTimeEnd_appendage_Professional(CQ6f5HsmpOKJ)
{
	if(!CQ6f5HsmpOKJ) return;

	local CQe1a5k3N7UI8c = CQ6f5HsmpOKJ.getParent();
	local CQXJkz1HewM = CQ6f5HsmpOKJ.getSource();

	if(!CQXJkz1HewM || !CQe1a5k3N7UI8c) {
		CQ6f5HsmpOKJ.setValid(false);
		return;
	}

}

function proc_appendage_Professional(CQxsJtDUJstn9)
{
	if(!CQxsJtDUJstn9)	return;
	local CQPWjDWgv4 = CQxsJtDUJstn9.getParent();
	local CQ9vH2lMOqa8 = CQxsJtDUJstn9.getSource();
	if(!CQ9vH2lMOqa8 || !CQPWjDWgv4) {
		CQxsJtDUJstn9.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Professional(CQtgUT3u4HhNZx)
{
	if(!CQtgUT3u4HhNZx)	return;
	local CQB31eovu2F = CQtgUT3u4HhNZx.getParent();
	
	return;
}

function onEnd_appendage_Professional(CQv4uAvdXnYIX)
{
	if(!CQv4uAvdXnYIX)	return;
	
	local CQDZfM8AkF = CQv4uAvdXnYIX.getParent();
	CQDZfM8AkF = sq_GetCNRDObjectToActiveObject(CQDZfM8AkF);
	if(!CQDZfM8AkF) return;
	
	if(!CQDZfM8AkF.isMovablePos(CQDZfM8AkF.getXPos(), CQDZfM8AkF.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQDZfM8AkF,200);
	return;
}
