
function sq_AddFunctionName(CQX2pMUbd5d)
{
	CQX2pMUbd5d.sq_AddFunctionName("proc", "proc_appendage_Ecstasy")
	CQX2pMUbd5d.sq_AddFunctionName("onStart", "onStart_appendage_Ecstasy")
	CQX2pMUbd5d.sq_AddFunctionName("onEnd", "onEnd_appendage_Ecstasy")
	CQX2pMUbd5d.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Ecstasy")
}

function onVaildTimeEnd_appendage_Ecstasy(CQxKgjffwqOq3)
{
	if(!CQxKgjffwqOq3) return;

	local CQPIFwAS1J = CQxKgjffwqOq3.getParent();
	local CQ9WbOetYhHf = CQxKgjffwqOq3.getSource();

	if(!CQ9WbOetYhHf || !CQPIFwAS1J) {
		CQxKgjffwqOq3.setValid(false);
		return;
	}

}

function proc_appendage_Ecstasy(CQtvNBkcIUn2Nk)
{
	if(!CQtvNBkcIUn2Nk)	return;
	local CQBgbg1ChFB = CQtvNBkcIUn2Nk.getParent();
	local CQv3BmDOyRrCG = CQtvNBkcIUn2Nk.getSource();
	if(!CQv3BmDOyRrCG || !CQBgbg1ChFB) {
		CQtvNBkcIUn2Nk.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Ecstasy(CQDLtsWeXy)
{
	if(!CQDLtsWeXy)	return;
	local CQ1O9X77mSppHW = CQDLtsWeXy.getParent();
	
	return;
}

function onEnd_appendage_Ecstasy(CQUtPdKLD9g)
{
	if(!CQUtPdKLD9g)	return;
	
	local CQHbxnoa8WSYJ = CQUtPdKLD9g.getParent();
	CQHbxnoa8WSYJ = sq_GetCNRDObjectToActiveObject(CQHbxnoa8WSYJ);
	if(!CQHbxnoa8WSYJ) return;
	
	if(!CQHbxnoa8WSYJ.isMovablePos(CQHbxnoa8WSYJ.getXPos(), CQHbxnoa8WSYJ.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQHbxnoa8WSYJ,200);
	return;
}
