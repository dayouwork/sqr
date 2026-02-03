
function sq_AddFunctionName(CQ15mt6hyi4)
{
	CQ15mt6hyi4.sq_AddFunctionName("proc", "proc_appendage_ThirdRibHold")
	CQ15mt6hyi4.sq_AddFunctionName("onStart", "onStart_appendage_ThirdRibHold")
	CQ15mt6hyi4.sq_AddFunctionName("onEnd", "onEnd_appendage_ThirdRibHold")
	CQ15mt6hyi4.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ThirdRibHold")
}

function onVaildTimeEnd_appendage_ThirdRibHold(CQUX1DJ1)
{
	if(!CQUX1DJ1) return;
	destroyObjectByVar(CQUX1DJ1, "Pool");
	local CQHAi2oimv = CQUX1DJ1.getParent();
	if(!CQHAi2oimv) {
		CQUX1DJ1.setValid(false);
		return;
	}
	local CQjuRkRbByAQ = CQHAi2oimv.getCurrentAnimation() ? CQHAi2oimv.getObjectHeight()/2:20;
	sq_AddDrawOnlyAniFromParent(CQHAi2oimv, "character/priest/effect/animation/atthirdrib/split_finish.ani", 0 , 1, CQjuRkRbByAQ);
	
	print("onVaildTimeEnd_appendage_ThirdRibHold")
}

function onEnd_appendage_ThirdRibHold(CQEiDeVMl)
{
	if(!CQEiDeVMl)	return;
	destroyObjectByVar(CQEiDeVMl, "Pool");
	
	local CQ4mvAISpcL = CQEiDeVMl.getParent();
	CQ4mvAISpcL = sq_GetCNRDObjectToActiveObject(CQ4mvAISpcL);
	if(!CQ4mvAISpcL) return;
	
	if(!CQ4mvAISpcL.isMovablePos(CQ4mvAISpcL.getXPos(), CQ4mvAISpcL.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ4mvAISpcL,200);
	
	return;
}

function onStart_appendage_ThirdRibHold(CQQTSNqt)
{
	if(!CQQTSNqt)	return;
	local CQL7YhgdeX = CQQTSNqt.getParent();
	
	return;
}
