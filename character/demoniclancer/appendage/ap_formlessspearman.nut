
function sq_AddFunctionName(CQY4gwl)
{
	CQY4gwl.sq_AddFunctionName("drawAppend", "drawAppend_appendage_FormlessSpearman")
	CQY4gwl.sq_AddFunctionName("proc", "proc_appendage_FormlessSpearman")
	CQY4gwl.sq_AddFunctionName("onStart", "onStart_appendage_FormlessSpearman")
	CQY4gwl.sq_AddFunctionName("onEnd", "onEnd_appendage_FormlessSpearman")
	CQY4gwl.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_FormlessSpearman")
}

function onVaildTimeEnd_appendage_FormlessSpearman(CQSZDOKCY)
{
	if(!CQSZDOKCY) return;

	local CQfPvBoOIPK = CQSZDOKCY.getParent();
	local CQuyBgbz = CQSZDOKCY.getSource();

	if(!CQuyBgbz || !CQfPvBoOIPK) {
		CQSZDOKCY.setValid(false);
		return;
	}

}

function proc_appendage_FormlessSpearman(CQMntm96yw)
{
	if(!CQMntm96yw)	return;
	local CQnj9sZ = CQMntm96yw.getParent();
	if(!CQnj9sZ)
	{
		CQMntm96yw.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_FormlessSpearman(CQjvzvu7)
{
	if(!CQjvzvu7)	return;
	local CQQl3Brqq = CQjvzvu7.getParent();
	
	return;
}

function onEnd_appendage_FormlessSpearman(CQA3uYKH)
{
	if(!CQA3uYKH)	return;
	
	local CQ18q5kH = CQA3uYKH.getParent();
	CQ18q5kH = sq_GetCNRDObjectToActiveObject(CQ18q5kH);
	if(!CQ18q5kH) return;
	
	if(!CQ18q5kH.isMovablePos(CQ18q5kH.getXPos(), CQ18q5kH.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ18q5kH,200);
	return;
}

function drawAppend_appendage_FormlessSpearman(CQye1SIo, CQNYuMThPi, CQbRfj2, CQF2SwFDU, CQgKYOtbVyx)
{
	if(!CQye1SIo) return;
	local CQoIVBzf = CQye1SIo.getParent();
	if(!CQoIVBzf)
	{
		CQye1SIo.setValid(false);
		return;
	}
	
	return;
}
