
function sq_AddFunctionName(CQFy8JDhzH)
{
	CQFy8JDhzH.sq_AddFunctionName("proc", "proc_appendage_GreedTheLurker")
	CQFy8JDhzH.sq_AddFunctionName("onStart", "onStart_appendage_GreedTheLurker")
	CQFy8JDhzH.sq_AddFunctionName("onEnd", "onEnd_appendage_GreedTheLurker")
}

function proc_appendage_GreedTheLurker(CQgnO6YHHgyt)
{
	if(!CQgnO6YHHgyt)	return;
	local CQojzx7of = CQgnO6YHHgyt.getParent();
	local CQ25ZyKgrNs = CQgnO6YHHgyt.getSource();
	if(!CQojzx7of || !CQ25ZyKgrNs)
	{
		CQgnO6YHHgyt.setValid(false);
		return;
	}
	if(CQ25ZyKgrNs.getVar("Down").getBool(0))
		CQgnO6YHHgyt.setValid(false);
	return;
}

function onStart_appendage_GreedTheLurker(CQmXwGoM)
{
	if(!CQmXwGoM)	return;
	local CQJAL3vDby = CQmXwGoM.getParent();
	
	return;
}

function onEnd_appendage_GreedTheLurker(CQkuQl9vXVvH)
{
	if(!CQkuQl9vXVvH)	return;
	
	local CQaU4rOdk = CQkuQl9vXVvH.getParent();
	CQaU4rOdk = sq_GetCNRDObjectToActiveObject(CQaU4rOdk);
	if(!CQaU4rOdk) return;
	
	if(!CQaU4rOdk.isMovablePos(CQaU4rOdk.getXPos(), CQaU4rOdk.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQaU4rOdk,200);
	return;
}
