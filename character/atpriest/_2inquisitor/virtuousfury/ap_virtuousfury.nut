
function sq_AddFunctionName(CQihcOUSO)
{
	CQihcOUSO.sq_AddFunctionName("drawAppend", "drawAppend_appendage_VirtuousFury")
	CQihcOUSO.sq_AddFunctionName("proc", "proc_appendage_VirtuousFury")
	CQihcOUSO.sq_AddFunctionName("onStart", "onStart_appendage_VirtuousFury")
	CQihcOUSO.sq_AddFunctionName("onEnd", "onEnd_appendage_VirtuousFury")
	CQihcOUSO.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_VirtuousFury")
}

function onVaildTimeEnd_appendage_VirtuousFury(CQ14CBRt4w6)
{
	if(!CQ14CBRt4w6) return;

	local CQUZeRVc = CQ14CBRt4w6.getParent();
	local CQHP6mIVCk = CQ14CBRt4w6.getSource();

	if(!CQHP6mIVCk || !CQUZeRVc) {
		CQ14CBRt4w6.setValid(false);
		return;
	}

}

function proc_appendage_VirtuousFury(CQjyssTOTpSo)
{
	if(!CQjyssTOTpSo)	return;
	local CQEnTX2eF = CQjyssTOTpSo.getParent();
	if(!CQEnTX2eF)
	{
		CQjyssTOTpSo.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_VirtuousFury(CQ4jadD79gZ)
{
	
}

function onStart_appendage_VirtuousFury(CQQkknWL)
{
	if(!CQQkknWL)	return;
	local CQL6Jpla1N = CQQkknWL.getParent();
	appendage_onStart_VirtuousFury(CQQkknWL);
	return;
}

function onEnd_appendage_VirtuousFury(CQlCmL3TcfyZ)
{
	if(!CQlCmL3TcfyZ)	return;
	
	local CQIS28p3s = CQlCmL3TcfyZ.getParent();
	CQIS28p3s = sq_GetCNRDObjectToActiveObject(CQIS28p3s);
	if(!CQIS28p3s) return;
	
	if(!CQIS28p3s.isMovablePos(CQIS28p3s.getXPos(), CQIS28p3s.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQIS28p3s,200);
	return;
}

function drawAppend_appendage_VirtuousFury(CQ7oiYbHgVI, CQcqRi9mt9, CQAlDHZg5rGc, CQd8R5EMU, CQyBDxniSlV)
{
	if(!CQ7oiYbHgVI) return;
	local CQNFYtNb = CQ7oiYbHgVI.getParent();
	if(!CQNFYtNb)
	{
		CQ7oiYbHgVI.setValid(false);
		return;
	}
	
	return;
}
