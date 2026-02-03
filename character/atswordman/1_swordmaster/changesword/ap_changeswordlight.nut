
function sq_AddFunctionName(CQN4AMuVFZQBg)
{
	CQN4AMuVFZQBg.sq_AddFunctionName("proc", "proc_appendage_ChangeSwordLight")
	CQN4AMuVFZQBg.sq_AddFunctionName("onStart", "onStart_appendage_ChangeSwordLight")
	CQN4AMuVFZQBg.sq_AddFunctionName("onEnd", "onEnd_appendage_ChangeSwordLight")
	CQN4AMuVFZQBg.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ChangeSwordLight")
}

function onVaildTimeEnd_appendage_ChangeSwordLight(CQbZcjcPxl)
{
	if(!CQbZcjcPxl) return;

	local CQFPCQ7eawus = CQbZcjcPxl.getParent();
	local CQgyrOK7fK9W9J = CQbZcjcPxl.getSource();

	if(!CQgyrOK7fK9W9J || !CQFPCQ7eawus) {
		CQbZcjcPxl.setValid(false);
		return;
	}

}

function proc_appendage_ChangeSwordLight(CQon6VmZrkO)
{
	if(!CQon6VmZrkO)	return;
	local CQ2jeRRaKqTkN = CQon6VmZrkO.getParent();
	local CQm56mVTbH = CQon6VmZrkO.getSource();
	if(!CQm56mVTbH || !CQ2jeRRaKqTkN) {
		CQon6VmZrkO.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ChangeSwordLight(CQJXsaI4PgbN)
{
	if(!CQJXsaI4PgbN)	return;
	local CQkCkXqE5iBHXH = CQJXsaI4PgbN.getParent();
	
	return;
}

function onEnd_appendage_ChangeSwordLight(CQaDJdgmiFr)
{
	if(!CQaDJdgmiFr)	return;
	
	local CQ4ombBhVf5t = CQaDJdgmiFr.getParent();
	CQ4ombBhVf5t = sq_GetCNRDObjectToActiveObject(CQ4ombBhVf5t);
	if(!CQ4ombBhVf5t) return;
	
	if(!CQ4ombBhVf5t.isMovablePos(CQ4ombBhVf5t.getXPos(), CQ4ombBhVf5t.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ4ombBhVf5t,200);
	return;
}
