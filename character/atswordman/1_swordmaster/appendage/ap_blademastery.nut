
function sq_AddFunctionName(CQxAfNas1e7O)
{
	CQxAfNas1e7O.sq_AddFunctionName("proc", "proc_appendage_BladeMastery")
	CQxAfNas1e7O.sq_AddFunctionName("onStart", "onStart_appendage_BladeMastery")
	CQxAfNas1e7O.sq_AddFunctionName("onEnd", "onEnd_appendage_BladeMastery")
	CQxAfNas1e7O.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BladeMastery")
}

function onVaildTimeEnd_appendage_BladeMastery(CQPuuhUQYLayn)
{
	if(!CQPuuhUQYLayn) return;

	local CQ9UfqMjLk = CQPuuhUQYLayn.getParent();
	local CQtkAIAJgpDQ = CQPuuhUQYLayn.getSource();

	if(!CQtkAIAJgpDQ || !CQ9UfqMjLk) {
		CQPuuhUQYLayn.setValid(false);
		return;
	}

}

function proc_appendage_BladeMastery(CQB6cVeptJYxcZ)
{
	if(!CQB6cVeptJYxcZ)	return;
	local CQvCCfkn5hX = CQB6cVeptJYxcZ.getParent();
	local CQDSrU11UiQ3Y = CQB6cVeptJYxcZ.getSource();
	if(!CQDSrU11UiQ3Y || !CQvCCfkn5hX) {
		CQB6cVeptJYxcZ.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_BladeMastery(CQRi7aSFSF)
{
	if(!CQRi7aSFSF)	return;
	local CQiosZcylRuA = CQRi7aSFSF.getParent();
	
	return;
}

function onEnd_appendage_BladeMastery(CQ1q697fpydolK)
{
	if(!CQ1q697fpydolK)	return;
	
	local CQUlsvKBdVO = CQ1q697fpydolK.getParent();
	CQUlsvKBdVO = sq_GetCNRDObjectToActiveObject(CQUlsvKBdVO);
	if(!CQUlsvKBdVO) return;
	
	if(!CQUlsvKBdVO.isMovablePos(CQUlsvKBdVO.getXPos(), CQUlsvKBdVO.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQUlsvKBdVO,200);
	return;
}
