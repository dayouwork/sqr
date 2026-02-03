
function sq_AddFunctionName(CQVh9nj5uM)
{
	CQVh9nj5uM.sq_AddFunctionName("proc", "proc_appendage_SoulDrain")
	CQVh9nj5uM.sq_AddFunctionName("onStart", "onStart_appendage_SoulDrain")
	CQVh9nj5uM.sq_AddFunctionName("onEnd", "onEnd_appendage_SoulDrain")
}

function proc_appendage_SoulDrain(CQBYx68zl6b)
{
	if(!CQBYx68zl6b)	return;
	local CQRT3sLExN = CQBYx68zl6b.getParent();
	local CQQ2i5b2S2H9WJ = CQBYx68zl6b.getSource();
	if(!CQQ2i5b2S2H9WJ || !CQRT3sLExN) {
		CQBYx68zl6b.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_SoulDrain(CQP7qFD2mEinh3)
{
	if(!CQP7qFD2mEinh3)	return;
	local CQlwRw4G5riFxx = CQP7qFD2mEinh3.getParent();
	local CQIxiOGUUOf = sq_AddDrawOnlyAniFromParent(CQlwRw4G5riFxx, "character/swordman/effect/animation/atsouldrain/monsterloop_01.ani", 0, -1, CQlwRw4G5riFxx.getCurrentAnimation() ? sq_GetObjectHeight(CQlwRw4G5riFxx)/2:20);
	sq_moveWithParent(CQlwRw4G5riFxx, CQIxiOGUUOf);
	CQP7qFD2mEinh3.getVar("pool").push_obj_vector(CQIxiOGUUOf);
	return;
}

function onEnd_appendage_SoulDrain(CQ7dRBygS7PIc)
{
	if(!CQ7dRBygS7PIc)	return;
	destroyObjectByVar(CQ7dRBygS7PIc, "pool");
	local CQrMDgxNlw = CQ7dRBygS7PIc.getParent();
	CQrMDgxNlw = sq_GetCNRDObjectToActiveObject(CQrMDgxNlw);
	if(!CQrMDgxNlw) return;
	
	return;
}

