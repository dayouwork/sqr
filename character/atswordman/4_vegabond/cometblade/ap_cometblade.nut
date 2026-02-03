
function sq_AddFunctionName(CQa7i4buK9jqfl)
{
	CQa7i4buK9jqfl.sq_AddFunctionName("proc", "proc_appendage_CometBlade")
	CQa7i4buK9jqfl.sq_AddFunctionName("onStart", "onStart_appendage_CometBlade")
	CQa7i4buK9jqfl.sq_AddFunctionName("onEnd", "onEnd_appendage_CometBlade")
	CQa7i4buK9jqfl.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_CometBlade")
}

function onVaildTimeEnd_appendage_CometBlade(CQ5VRlBvgrG)
{
	if(!CQ5VRlBvgrG) return;

	local CQwDDWONtXvf1 = CQ5VRlBvgrG.getParent();
	local CQZovDQA57 = CQ5VRlBvgrG.getSource();

	if(!CQZovDQA57 || !CQwDDWONtXvf1) {
		CQ5VRlBvgrG.setValid(false);
		return;
	}

}

function proc_appendage_CometBlade(CQzqV1hWUwwZ)
{
	if(!CQzqV1hWUwwZ)	return;
	local CQOlYkN9SL4AV6 = CQzqV1hWUwwZ.getParent();
	local CQ88VePCl5o = CQzqV1hWUwwZ.getSource();
	if(!CQ88VePCl5o || !CQOlYkN9SL4AV6) {
		CQzqV1hWUwwZ.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_CometBlade(CQWBWPxIpqfQN)
{
	if(!CQWBWPxIpqfQN)	return;
	local CQSF8N5zdHPx = CQWBWPxIpqfQN.getParent();
	
	return;
}

function onEnd_appendage_CometBlade(CQfEIgH6ehzfGY)
{
	if(!CQfEIgH6ehzfGY)	return;
	
	local CQuwlquKJUK = CQfEIgH6ehzfGY.getParent();
	CQuwlquKJUK = sq_GetCNRDObjectToActiveObject(CQuwlquKJUK);
	if(!CQuwlquKJUK) return;
	
	if(!CQuwlquKJUK.isMovablePos(CQuwlquKJUK.getXPos(), CQuwlquKJUK.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQuwlquKJUK,200);
	return;
}
