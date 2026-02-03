
function sq_AddFunctionName(CQHqAYb8HxfJs)
{
	CQHqAYb8HxfJs.sq_AddFunctionName("proc", "proc_appendage_ClawBladeHold")
	CQHqAYb8HxfJs.sq_AddFunctionName("onStart", "onStart_appendage_ClawBladeHold")
	CQHqAYb8HxfJs.sq_AddFunctionName("onEnd", "onEnd_appendage_ClawBladeHold")
}

function onStart_appendage_ClawBladeHold(CQjlxi9PYW)
{
	if(!CQjlxi9PYW)	return;
	local CQE8XJZrIXlt = CQjlxi9PYW.getParent();
	
	return;
}

function proc_appendage_ClawBladeHold(CQ4Be5Ql3lJnoz)
{
	if(!CQ4Be5Ql3lJnoz)	return;
	local CQQF6xjZyeU = CQ4Be5Ql3lJnoz.getParent();
	local CQLpetMsXLN8q = CQ4Be5Ql3lJnoz.getSource();
	if(!CQLpetMsXLN8q || !CQQF6xjZyeU) {
		CQ4Be5Ql3lJnoz.setValid(false);
		return;
	}
	if(CQLpetMsXLN8q.getState() != STATE_CLAWBLADE)
		CQ4Be5Ql3lJnoz.setValid(false);
	return;
}

function onEnd_appendage_ClawBladeHold(CQlQ5FAQmk)
{
	if(!CQlQ5FAQmk)	return;
	
	local CQIza3e4Dp6J = CQlQ5FAQmk.getParent();
	CQIza3e4Dp6J = sq_GetCNRDObjectToActiveObject(CQIza3e4Dp6J);
	if(!CQIza3e4Dp6J) return;
	
	if(!CQIza3e4Dp6J.isMovablePos(CQIza3e4Dp6J.getXPos(), CQIza3e4Dp6J.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQIza3e4Dp6J,200);
	return;
}
