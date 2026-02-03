
function sq_AddFunctionName(CQcsRZhj9FTVGB)
{
	CQcsRZhj9FTVGB.sq_AddFunctionName("proc", "proc_appendage_Inhalation")
	CQcsRZhj9FTVGB.sq_AddFunctionName("onStart", "onStart_appendage_Inhalation")
	CQcsRZhj9FTVGB.sq_AddFunctionName("onEnd", "onEnd_appendage_Inhalation")
	CQcsRZhj9FTVGB.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Inhalation")
}

function onVaildTimeEnd_appendage_Inhalation(CQArD8N1wfH)
{
	if(!CQArD8N1wfH) return;

	local CQdYvvAo1tnaE = CQArD8N1wfH.getParent();
	local CQyRVienYA = CQArD8N1wfH.getSource();

	if(!CQyRVienYA || !CQdYvvAo1tnaE) {
		CQArD8N1wfH.setValid(false);
		return;
	}

}

function proc_appendage_Inhalation(CQN2YJ51L9rb)
{
	if(!CQN2YJ51L9rb)	return;
	local CQbKV6HDhr5juV = CQN2YJ51L9rb.getParent();
	local CQFIWxuyyZE = CQN2YJ51L9rb.getSource();
	if(!CQFIWxuyyZE || !CQbKV6HDhr5juV) {
		CQN2YJ51L9rb.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Inhalation(CQgW7ycf66gBi)
{
	if(!CQgW7ycf66gBi)	return;
	local CQovIG6Vmw = CQgW7ycf66gBi.getParent();
	
	return;
}

function onEnd_appendage_Inhalation(CQ2gl3JPDKxa)
{
	if(!CQ2gl3JPDKxa)	return;
	
	local CQk3LlUcljLrtP = CQ2gl3JPDKxa.getParent();
	CQk3LlUcljLrtP = sq_GetCNRDObjectToActiveObject(CQk3LlUcljLrtP);
	if(!CQk3LlUcljLrtP) return;
	
	if(!CQk3LlUcljLrtP.isMovablePos(CQk3LlUcljLrtP.getXPos(), CQk3LlUcljLrtP.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQk3LlUcljLrtP,200);
	return;
}
