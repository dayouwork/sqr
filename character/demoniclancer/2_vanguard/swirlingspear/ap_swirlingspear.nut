
function sq_AddFunctionName(CQqJhsb7ZUS)
{
	CQqJhsb7ZUS.sq_AddFunctionName("drawAppend", "drawAppend_appendage_SwirlingSpear")
	CQqJhsb7ZUS.sq_AddFunctionName("proc", "proc_appendage_SwirlingSpear")
	CQqJhsb7ZUS.sq_AddFunctionName("onStart", "onStart_appendage_SwirlingSpear")
	CQqJhsb7ZUS.sq_AddFunctionName("onEnd", "onEnd_appendage_SwirlingSpear")
	CQqJhsb7ZUS.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_SwirlingSpear")
}

function onVaildTimeEnd_appendage_SwirlingSpear(CQKsGX9Z)
{
	if(!CQKsGX9Z) return;

	local CQTrbdOeSR = CQKsGX9Z.getParent();
	local CQsYNnQ = CQKsGX9Z.getSource();

	if(!CQsYNnQ || !CQTrbdOeSR) {
		CQKsGX9Z.setValid(false);
		return;
	}

}

function proc_appendage_SwirlingSpear(CQ6Ryph4m)
{
	if(!CQ6Ryph4m)	return;
	local CQe2NLNaBdy = CQ6Ryph4m.getParent();
	if(!CQe2NLNaBdy)
	{
		CQ6Ryph4m.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_SwirlingSpear(CQXKy8Pm)
{
	if(!CQXKy8Pm)	return;
	local CQ9L9Yw = CQXKy8Pm.getParent();
	
	return;
}

function onEnd_appendage_SwirlingSpear(CQtOPi4Hf)
{
	if(!CQtOPi4Hf)	return;
	
	local CQBtxJGoreG = CQtOPi4Hf.getParent();
	CQBtxJGoreG = sq_GetCNRDObjectToActiveObject(CQBtxJGoreG);
	if(!CQBtxJGoreG) return;
	
	if(!CQBtxJGoreG.isMovablePos(CQBtxJGoreG.getXPos(), CQBtxJGoreG.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQBtxJGoreG,200);
	return;
}

function drawAppend_appendage_SwirlingSpear(CQvbX5ug, CQDhexcMb5, CQR55t6, CQiXwFJvk, CQ1A53Udiho)
{
	if(!CQvbX5ug) return;
	local CQUuaTfV = CQvbX5ug.getParent();
	if(!CQUuaTfV)
	{
		CQvbX5ug.setValid(false);
		return;
	}
	
	return;
}
