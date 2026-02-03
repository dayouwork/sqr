
function sq_AddFunctionName(CQ82F6pGCMG)
{
	CQ82F6pGCMG.sq_AddFunctionName("drawAppend", "drawAppend_appendage_FlameOfBaptism")
	CQ82F6pGCMG.sq_AddFunctionName("proc", "proc_appendage_FlameOfBaptism")
	CQ82F6pGCMG.sq_AddFunctionName("onStart", "onStart_appendage_FlameOfBaptism")
	CQ82F6pGCMG.sq_AddFunctionName("onEnd", "onEnd_appendage_FlameOfBaptism")
	CQ82F6pGCMG.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_FlameOfBaptism")
}

function onVaildTimeEnd_appendage_FlameOfBaptism(CQWKbxnU)
{
	if(!CQWKbxnU) return;

	local CQVINydgFS = CQWKbxnU.getParent();
	local CQYWyFXM99wA = CQWKbxnU.getSource();

	if(!CQYWyFXM99wA || !CQVINydgFS) {
		CQWKbxnU.setValid(false);
		return;
	}

}

function proc_appendage_FlameOfBaptism(CQSv93wuw)
{
	if(!CQSv93wuw)	return;
	local CQMgPljv1Oo = CQSv93wuw.getParent();
	if(!CQMgPljv1Oo)
	{
		CQSv93wuw.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_FlameOfBaptism(CQn3xrMdY7)
{
	
}

function onStart_appendage_FlameOfBaptism(CQGLPSAALwPR)
{
	if(!CQGLPSAALwPR)	return;
	local CQhOx1eWg = CQGLPSAALwPR.getParent();
	appendage_onStart_FlameOfBaptism(CQGLPSAALwPR);
	return;
}

function onEnd_appendage_FlameOfBaptism(CQpyZUkxt4K)
{
	if(!CQpyZUkxt4K)	return;
	
	local CQ3nwaJX = CQpyZUkxt4K.getParent();
	CQ3nwaJX = sq_GetCNRDObjectToActiveObject(CQ3nwaJX);
	if(!CQ3nwaJX) return;
	
	if(!CQ3nwaJX.isMovablePos(CQ3nwaJX.getXPos(), CQ3nwaJX.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ3nwaJX,200);
	return;
}

function drawAppend_appendage_FlameOfBaptism(CQqj5XiIUH, CQK5a9YwS2WQ, CQTXkb75l, CQsAHoKKpFa, CQ6ujKoE)
{
	if(!CQqj5XiIUH) return;
	local CQeUH7Rkev = CQqj5XiIUH.getParent();
	if(!CQeUH7Rkev)
	{
		CQqj5XiIUH.setValid(false);
		return;
	}
	
	return;
}
