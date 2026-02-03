
function sq_AddFunctionName(CQSMdAZRPq)
{
	CQSMdAZRPq.sq_AddFunctionName("proc", "proc_appendage_ShadowPuppet")
	CQSMdAZRPq.sq_AddFunctionName("onStart", "onStart_appendage_ShadowPuppet")
	CQSMdAZRPq.sq_AddFunctionName("onEnd", "onEnd_appendage_ShadowPuppet")
}

function proc_appendage_ShadowPuppet(CQfHAMENkaTS)
{
	if(!CQfHAMENkaTS)	return;
	local CQuaxhnSi3Hofr = CQfHAMENkaTS.getParent();
	local CQMeXEdYVUn = CQfHAMENkaTS.getSource();
	if(!CQMeXEdYVUn || !CQuaxhnSi3Hofr) {
		CQfHAMENkaTS.setValid(false);
		return;
	}
	
	if(CQuaxhnSi3Hofr.getState() == 3) {
		CQfHAMENkaTS.getVar().setBool(0, true);
	}
	
	local CQnceZX9QFBx1 = sq_GetDistancePos(CQMeXEdYVUn.getXPos(), CQMeXEdYVUn.getDirection(), -55);
	if(CQfHAMENkaTS.getVar().getBool(0))
		sq_SetCurrentPos(CQuaxhnSi3Hofr, CQnceZX9QFBx1, CQuaxhnSi3Hofr.getYPos(), CQuaxhnSi3Hofr.getZPos());
	
	return;
}


function onStart_appendage_ShadowPuppet(CQpf68aAG1rR)
{
	if(!CQpf68aAG1rR)	return;
	local CQ31avjWdb532F = CQpf68aAG1rR.getParent();
	
	return;
}

function onEnd_appendage_ShadowPuppet(CQq35o1zsSp)
{
	if(!CQq35o1zsSp)	return;
	
	local CQJLaJSX2NgVK = CQq35o1zsSp.getParent();
	CQJLaJSX2NgVK = sq_GetCNRDObjectToActiveObject(CQJLaJSX2NgVK);
	if(!CQJLaJSX2NgVK) return;
	
	if(!CQJLaJSX2NgVK.isMovablePos(CQJLaJSX2NgVK.getXPos(), CQJLaJSX2NgVK.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQJLaJSX2NgVK,200);
	return;
}
