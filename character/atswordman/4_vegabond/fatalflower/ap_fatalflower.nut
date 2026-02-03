
function sq_AddFunctionName(CQVYLAtHdTmn2m)
{
	CQVYLAtHdTmn2m.sq_AddFunctionName("proc", "proc_appendage_FatalFlower")
	CQVYLAtHdTmn2m.sq_AddFunctionName("onStart", "onStart_appendage_FatalFlower")
	CQVYLAtHdTmn2m.sq_AddFunctionName("onEnd", "onEnd_appendage_FatalFlower")
	CQVYLAtHdTmn2m.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_FatalFlower")
}

function onVaildTimeEnd_appendage_FatalFlower(CQYRQNzoeE1)
{
	if(!CQYRQNzoeE1) return;

	local CQu24h5b2Jy7K = CQYRQNzoeE1.getParent();
	local CQMKEqHMvj8N = CQYRQNzoeE1.getSource();

	if(!CQMKEqHMvj8N || !CQu24h5b2Jy7K) {
		CQYRQNzoeE1.setValid(false);
		return;
	}

}

function proc_appendage_FatalFlower(CQnIhIuDOosHLI)
{
	if(!CQnIhIuDOosHLI)	return;
	local CQGWGVdthMj = CQnIhIuDOosHLI.getParent();
	local CQhvnfXdyRGtZ = CQnIhIuDOosHLI.getSource();
	if(!CQhvnfXdyRGtZ || !CQGWGVdthMj) {
		CQnIhIuDOosHLI.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_FatalFlower(CQpgMUaVXu)
{
	if(!CQpgMUaVXu)	return;
	local CQ33naUOmBCk = CQpgMUaVXu.getParent();
	
	return;
}

function onEnd_appendage_FatalFlower(CQqLNZfxDcw8Hs)
{
	if(!CQqLNZfxDcw8Hs)	return;
	
	local CQKOy9C7zt4 = CQqLNZfxDcw8Hs.getParent();
	CQKOy9C7zt4 = sq_GetCNRDObjectToActiveObject(CQKOy9C7zt4);
	if(!CQKOy9C7zt4) return;
	
	if(!CQKOy9C7zt4.isMovablePos(CQKOy9C7zt4.getXPos(), CQKOy9C7zt4.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQKOy9C7zt4,200);
	return;
}
