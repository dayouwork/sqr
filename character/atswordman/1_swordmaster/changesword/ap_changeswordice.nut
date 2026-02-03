
function sq_AddFunctionName(CQKDdB67pnibc)
{
	CQKDdB67pnibc.sq_AddFunctionName("proc", "proc_appendage_ChangeSwordIce")
	CQKDdB67pnibc.sq_AddFunctionName("onStart", "onStart_appendage_ChangeSwordIce")
	CQKDdB67pnibc.sq_AddFunctionName("onEnd", "onEnd_appendage_ChangeSwordIce")
	CQKDdB67pnibc.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ChangeSwordIce")
}

function onVaildTimeEnd_appendage_ChangeSwordIce(CQUdZpvZ67mDm)
{
	if(!CQUdZpvZ67mDm) return;

	local CQHMwL8sow = CQUdZpvZ67mDm.getParent();
	local CQjH57LQBKte = CQUdZpvZ67mDm.getSource();

	if(!CQjH57LQBKte || !CQHMwL8sow) {
		CQUdZpvZ67mDm.setValid(false);
		return;
	}

}

function proc_appendage_ChangeSwordIce(CQEaQYp4zk7YvG)
{
	if(!CQEaQYp4zk7YvG)	return;
	local CQ4s4ibJHqs = CQEaQYp4zk7YvG.getParent();
	local CQQrEH9pfHj5b = CQEaQYp4zk7YvG.getSource();
	if(!CQQrEH9pfHj5b || !CQ4s4ibJHqs) {
		CQEaQYp4zk7YvG.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ChangeSwordIce(CQIYj5Phsg)
{
	if(!CQIYj5Phsg)	return;
	local CQ7RHxw12iWDj5 = CQIYj5Phsg.getParent();
	
	return;
}

function onEnd_appendage_ChangeSwordIce(CQr3ntjovF6)
{
	if(!CQr3ntjovF6)	return;
	
	local CQCLMFMbZfaek = CQr3ntjovF6.getParent();
	CQCLMFMbZfaek = sq_GetCNRDObjectToActiveObject(CQCLMFMbZfaek);
	if(!CQCLMFMbZfaek) return;
	
	if(!CQCLMFMbZfaek.isMovablePos(CQCLMFMbZfaek.getXPos(), CQCLMFMbZfaek.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQCLMFMbZfaek,200);
	return;
}
