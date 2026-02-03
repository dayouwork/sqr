
function sq_AddFunctionName(CQ2ldqJhHKD)
{
	CQ2ldqJhHKD.sq_AddFunctionName("proc", "proc_appendage_Trace")
	CQ2ldqJhHKD.sq_AddFunctionName("onStart", "onStart_appendage_Trace")
	CQ2ldqJhHKD.sq_AddFunctionName("onEnd", "onEnd_appendage_Trace")
	CQ2ldqJhHKD.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Trace")
}

function onVaildTimeEnd_appendage_Trace(CQm8AIUHdjcKq)
{
	if(!CQm8AIUHdjcKq) return;

	local CQJBcVRieq = CQm8AIUHdjcKq.getParent();
	local CQ5GXfVb2HQu = CQm8AIUHdjcKq.getSource();

	if(!CQ5GXfVb2HQu || !CQJBcVRieq) {
		CQm8AIUHdjcKq.setValid(false);
		return;
	}

}

function proc_appendage_Trace(CQwEeUIMvg2)
{
	if(!CQwEeUIMvg2)	return;
	local CQZw6EqSZuuzw = CQwEeUIMvg2.getParent();
	local CQzxsZgtjF = CQwEeUIMvg2.getSource();
	if(!CQzxsZgtjF || !CQZw6EqSZuuzw) {
		CQwEeUIMvg2.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Trace(CQOd69DdufOR)
{
	if(!CQOd69DdufOR)	return;
	local CQ8MavWV7tT4U4 = CQOd69DdufOR.getParent();
	
	return;
}

function onEnd_appendage_Trace(CQWHkolOqCH)
{
	if(!CQWHkolOqCH)	return;
	
	local CQVaJK3xF9bSk = CQWHkolOqCH.getParent();
	CQVaJK3xF9bSk = sq_GetCNRDObjectToActiveObject(CQVaJK3xF9bSk);
	if(!CQVaJK3xF9bSk) return;
	
	if(!CQVaJK3xF9bSk.isMovablePos(CQVaJK3xF9bSk.getXPos(), CQVaJK3xF9bSk.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQVaJK3xF9bSk,200);
	return;
}
