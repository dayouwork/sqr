
function sq_AddFunctionName(CQuWgDZkKk)
{
	CQuWgDZkKk.sq_AddFunctionName("proc", "proc_appendage_Destroyer")
	CQuWgDZkKk.sq_AddFunctionName("onStart", "onStart_appendage_Destroyer")
	CQuWgDZkKk.sq_AddFunctionName("onEnd", "onEnd_appendage_Destroyer")
	CQuWgDZkKk.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Destroyer")
}

function onVaildTimeEnd_appendage_Destroyer(CQMvF2E3vq4U)
{
	if(!CQMvF2E3vq4U) return;

	local CQnggTnGOJpTm8 = CQMvF2E3vq4U.getParent();
	local CQGhDedU4hR = CQMvF2E3vq4U.getSource();

	if(!CQGhDedU4hR || !CQnggTnGOJpTm8) {
		CQMvF2E3vq4U.setValid(false);
		return;
	}

}

function proc_appendage_Destroyer(CQh4vAXguiAMq)
{
	if(!CQh4vAXguiAMq)	return;
	local CQpZBMaFCF = CQh4vAXguiAMq.getParent();
	local CQ3PthjuTRKI = CQh4vAXguiAMq.getSource();
	if(!CQ3PthjuTRKI || !CQpZBMaFCF) {
		CQh4vAXguiAMq.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Destroyer(CQqy8QMvFymyb6)
{
	if(!CQqy8QMvFymyb6)	return;
	local CQKUOOAN9SM = CQqy8QMvFymyb6.getParent();
	
	return;
}

function onEnd_appendage_Destroyer(CQTkzVrAw9tTn)
{
	if(!CQTkzVrAw9tTn)	return;
	
	local CQs6ORTW1W = CQTkzVrAw9tTn.getParent();
	CQs6ORTW1W = sq_GetCNRDObjectToActiveObject(CQs6ORTW1W);
	if(!CQs6ORTW1W) return;
	
	if(!CQs6ORTW1W.isMovablePos(CQs6ORTW1W.getXPos(), CQs6ORTW1W.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQs6ORTW1W,200);
	return;
}
