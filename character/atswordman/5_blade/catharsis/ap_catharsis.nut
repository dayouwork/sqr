
function sq_AddFunctionName(CQJNEZIWrg8H44)
{
	CQJNEZIWrg8H44.sq_AddFunctionName("proc", "proc_appendage_Catharsis")
	CQJNEZIWrg8H44.sq_AddFunctionName("onStart", "onStart_appendage_Catharsis")
	CQJNEZIWrg8H44.sq_AddFunctionName("onEnd", "onEnd_appendage_Catharsis")
	CQJNEZIWrg8H44.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Catharsis")
	CQJNEZIWrg8H44.sq_AddFunctionName("drawAppend", "drawAppend_appendage_Catharsis")
}

function onVaildTimeEnd_appendage_Catharsis(CQkGh9qzKiI)
{
	if(!CQkGh9qzKiI) return;

	local CQaaGbgXbNkOZ = CQkGh9qzKiI.getParent();
	local CQ4ehoBIPYGuGF = CQkGh9qzKiI.getSource();

	if(!CQ4ehoBIPYGuGF || !CQaaGbgXbNkOZ) {
		CQkGh9qzKiI.setValid(false);
		return;
	}

}

function onStart_appendage_Catharsis(CQQcGKOz5tv)
{
	if(!CQQcGKOz5tv)	return;
	local CQLfn7z5iVClH = CQQcGKOz5tv.getParent();
	
	CQQcGKOz5tv.getVar("line").clear_ani_vector();
	local CQl1Nc4KVx = CQLfn7z5iVClH.getVar().GetAnimationMap("line", "character/swordman/effect/animation/atrustynail/wire/wire.ani");
	CQQcGKOz5tv.getVar("line").push_ani_vector(CQl1Nc4KVx);
	
	return;
}

function proc_appendage_Catharsis(CQIJyuGQlI41)
{
	if(!CQIJyuGQlI41)	return;
	local CQ7sdGyjFZoKSi = CQIJyuGQlI41.getParent();
	local CQrrA4x29lf = CQIJyuGQlI41.getSource();
	if(!CQrrA4x29lf || !CQ7sdGyjFZoKSi) {
		CQIJyuGQlI41.setValid(false);
		return;
	}
	if(CQrrA4x29lf.getState() != STATE_CATHARSIS)
		CQIJyuGQlI41.setValid(false);
	return;
}


function onEnd_appendage_Catharsis(CQAYcz5paaAuD)
{
	if(!CQAYcz5paaAuD)	return;
	destroyObjectByVar(CQAYcz5paaAuD, "Pool");
	local CQdRPWEn13zm = CQAYcz5paaAuD.getParent();
	CQdRPWEn13zm = sq_GetCNRDObjectToActiveObject(CQdRPWEn13zm);
	if(!CQdRPWEn13zm) return;
	
	if(!CQdRPWEn13zm.isMovablePos(CQdRPWEn13zm.getXPos(), CQdRPWEn13zm.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQdRPWEn13zm,200);
	return;
}
