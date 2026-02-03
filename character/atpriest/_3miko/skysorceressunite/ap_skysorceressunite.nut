
function sq_AddFunctionName(CQJhcyDir)
{
	CQJhcyDir.sq_AddFunctionName("drawAppend", "drawAppend_appendage_SkySorceressUnite")
	CQJhcyDir.sq_AddFunctionName("proc", "proc_appendage_SkySorceressUnite")
	CQJhcyDir.sq_AddFunctionName("onStart", "onStart_appendage_SkySorceressUnite")
	CQJhcyDir.sq_AddFunctionName("onEnd", "onEnd_appendage_SkySorceressUnite")
	CQJhcyDir.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_SkySorceressUnite")
}

function onVaildTimeEnd_appendage_SkySorceressUnite(CQk4CGWg3sr)
{
	if(!CQk4CGWg3sr) return;

	local CQaZr4lN = CQk4CGWg3sr.getParent();
	local CQ5A6l3SPq = CQk4CGWg3sr.getSource();

	if(!CQ5A6l3SPq || !CQaZr4lN) {
		CQk4CGWg3sr.setValid(false);
		return;
	}

}

function proc_appendage_SkySorceressUnite(CQwueWFvkHgX)
{
	if(!CQwueWFvkHgX)	return;
	local CQZU6Dt9u = CQwueWFvkHgX.getParent();
	local CQzks18C7Ux = CQwueWFvkHgX.getSource();
	if(!CQZU6Dt9u || !CQzks18C7Ux)
	{
		CQwueWFvkHgX.setValid(false);
		return;
	}
	if(CQzks18C7Ux.getState() != STATE_SKYSORCERESSUNITE)
		CQwueWFvkHgX.setValid(false);
	return;
}

function onStart_appendage_SkySorceressUnite(CQO6kkLW)
{
	if(!CQO6kkLW)	return;
	local CQ8CJepzFf = CQO6kkLW.getParent();
	
	return;
}

function onEnd_appendage_SkySorceressUnite(CQWSmPn6xv1g)
{
	if(!CQWSmPn6xv1g)	return;
	
	local CQVi2NdIa = CQWSmPn6xv1g.getParent();
	CQVi2NdIa = sq_GetCNRDObjectToActiveObject(CQVi2NdIa);
	if(!CQVi2NdIa) return;
	
	if(!CQVi2NdIa.isMovablePos(CQVi2NdIa.getXPos(), CQVi2NdIa.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQVi2NdIa,200);
	return;
}

function drawAppend_appendage_SkySorceressUnite(CQYmogXw198, CQST1qw5, CQf7iIjKLO, CQuVRCMEh7Ga, CQGDDfAjAwv)
{
	if(!CQYmogXw198) return;
	local CQhovUe2 = CQYmogXw198.getParent();
	if(!CQhovUe2)
	{
		CQYmogXw198.setValid(false);
		return;
	}
	
	return;
}
