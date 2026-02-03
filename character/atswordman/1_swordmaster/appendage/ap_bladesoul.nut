
function sq_AddFunctionName(CQ85NKWT3NKMqV)
{
	CQ85NKWT3NKMqV.sq_AddFunctionName("proc", "proc_appendage_BladeSoul")
	CQ85NKWT3NKMqV.sq_AddFunctionName("onStart", "onStart_appendage_BladeSoul")
	CQ85NKWT3NKMqV.sq_AddFunctionName("onEnd", "onEnd_appendage_BladeSoul")
	CQ85NKWT3NKMqV.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BladeSoul")
}

function onVaildTimeEnd_appendage_BladeSoul(CQWXy683tfU)
{
	if(!CQWXy683tfU) return;
	local CQVAdcLHZyNIQ = CQWXy683tfU.getParent();
	if(!CQVAdcLHZyNIQ) {
		CQWXy683tfU.setValid(false);
		return;
	}
	
	local CQYuyypmUV = CQVAdcLHZyNIQ.getCurrentAnimation() ? sq_GetObjectHeight(CQVAdcLHZyNIQ)/2:20;
	local CQSm9GbgSx7U = sq_AddDrawOnlyAniFromParent(CQVAdcLHZyNIQ, "character/swordman/effect/animation/atbladesoul/end_bs_smoke.ani", 0 ,0 ,CQYuyypmUV);
	sq_moveWithParent(CQVAdcLHZyNIQ, CQSm9GbgSx7U); 
}

function onStart_appendage_BladeSoul(CQfTP49M7raTnC)
{
	if(!CQfTP49M7raTnC)	return;
	local CQylxlZipX = CQfTP49M7raTnC.getParent();
	
	if(!CQylxlZipX) return;
	local CQN8XWQbNlFM = CQylxlZipX.getCurrentAnimation() ? sq_GetObjectHeight(CQylxlZipX)/2:20;
	local CQbBeDhNxaYJYa = sq_AddDrawOnlyAniFromParent(CQylxlZipX, "character/swordman/effect/animation/atbladesoul/start_bs_smoke.ani", 0 ,0 ,CQN8XWQbNlFM);
	sq_moveWithParent(CQylxlZipX, CQbBeDhNxaYJYa);
	destroyObjectByVar(CQfTP49M7raTnC, "pool");
	CQfTP49M7raTnC.getVar("pool").push_obj_vector(CQbBeDhNxaYJYa);
	return;
}

function onEnd_appendage_BladeSoul(CQFF51NSJKX)
{
	if(!CQFF51NSJKX)	return;
	destroyObjectByVar(CQFF51NSJKX, "pool");
	
	local CQgpakPtRkQyv = CQFF51NSJKX.getParent();
	CQgpakPtRkQyv = sq_GetCNRDObjectToActiveObject(CQgpakPtRkQyv);
	if(!CQgpakPtRkQyv) return;
	
	return;
}

function proc_appendage_BladeSoul(CQoQ5ee9Wp)
{
	if(!CQoQ5ee9Wp)	return;
	local CQ2zaPkC4HiT = CQoQ5ee9Wp.getParent();
	local CQk9kNHObgdx8Q = CQoQ5ee9Wp.getSource();
	if(!CQk9kNHObgdx8Q || !CQ2zaPkC4HiT) 
	{
		CQoQ5ee9Wp.setValid(false);
		return;
	}
	
	local CQaNHguzXiOfh = CQoQ5ee9Wp.getVar("pool").get_obj_vector(0);
	if(!CQaNHguzXiOfh) return;
	local CQ5GUqc6kN = CQaNHguzXiOfh.getCurrentAnimation();
	if(CQ5GUqc6kN && sq_IsEnd(CQ5GUqc6kN))
	{
		local CQwE1I6LifJZ = CQ2zaPkC4HiT.getCurrentAnimation() ? sq_GetObjectHeight(CQ2zaPkC4HiT)/2:20;
		local CQoROdNsYwc = sq_AddDrawOnlyAniFromParent(CQ2zaPkC4HiT, "character/swordman/effect/animation/atbladesoul/loop_bs_smoke.ani", 0 ,0 ,CQwE1I6LifJZ);
		sq_moveWithParent(CQ2zaPkC4HiT, CQoROdNsYwc);
		destroyObjectByVar(CQoQ5ee9Wp, "pool");
		CQoQ5ee9Wp.getVar("pool").push_obj_vector(CQoROdNsYwc);
	}
	
	return;
}
