
function sq_AddFunctionName(CQfDkRAFZc)
{
	CQfDkRAFZc.sq_AddFunctionName("drawAppend", "drawAppend_appendage_DemonicLanceRelease")
	CQfDkRAFZc.sq_AddFunctionName("proc", "proc_appendage_DemonicLanceRelease")
	CQfDkRAFZc.sq_AddFunctionName("onStart", "onStart_appendage_DemonicLanceRelease")
	CQfDkRAFZc.sq_AddFunctionName("onEnd", "onEnd_appendage_DemonicLanceRelease")
	CQfDkRAFZc.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DemonicLanceRelease")
}

function onVaildTimeEnd_appendage_DemonicLanceRelease(CQuoHUe)
{
	if(!CQuoHUe) return;

	local CQMqUa5fu = CQuoHUe.getParent();
	local CQnl1XHB7zw = CQuoHUe.getSource();

	if(!CQnl1XHB7zw || !CQMqUa5fu) {
		CQuoHUe.setValid(false);
		return;
	}

}

function proc_appendage_DemonicLanceRelease(CQp8i9uAqs)
{
	if(!CQp8i9uAqs)	return;
	local CQ3Bfbc = CQp8i9uAqs.getParent();
	if(!CQ3Bfbc)
	{
		CQp8i9uAqs.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DemonicLanceRelease(CQqGSp68x)
{
	if(!CQqGSp68x)	return;
	local CQJEYKJXaE = CQqGSp68x.getParent();
	
	return;
}

function onEnd_appendage_DemonicLanceRelease(CQkwS7U)
{
	if(!CQkwS7U)	return;
	
	local CQaxYYRlW = CQkwS7U.getParent();
	CQaxYYRlW = sq_GetCNRDObjectToActiveObject(CQaxYYRlW);
	if(!CQaxYYRlW) return;
	
	if(!CQaxYYRlW.isMovablePos(CQaxYYRlW.getXPos(), CQaxYYRlW.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQaxYYRlW,200);
	return;
}

function drawAppend_appendage_DemonicLanceRelease(CQFKjG4T6, CQcqvbf, CQZ174qqPv, CQzJIzg, CQOsltDJi)
{
	if(!CQFKjG4T6) return;
	local CQ8rsDWoVch = CQFKjG4T6.getParent();
	if(!CQ8rsDWoVch)
	{
		CQFKjG4T6.setValid(false);
		return;
	}
	
	return;
}
