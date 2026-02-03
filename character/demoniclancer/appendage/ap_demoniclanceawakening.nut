
function sq_AddFunctionName(CQTMxXuT6I4)
{
	CQTMxXuT6I4.sq_AddFunctionName("drawAppend", "drawAppend_appendage_DemonicLanceAwakening")
	CQTMxXuT6I4.sq_AddFunctionName("proc", "proc_appendage_DemonicLanceAwakening")
	CQTMxXuT6I4.sq_AddFunctionName("onStart", "onStart_appendage_DemonicLanceAwakening")
	CQTMxXuT6I4.sq_AddFunctionName("onEnd", "onEnd_appendage_DemonicLanceAwakening")
	CQTMxXuT6I4.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DemonicLanceAwakening")
}

function onVaildTimeEnd_appendage_DemonicLanceAwakening(CQsHZ9dL)
{
	if(!CQsHZ9dL) return;

	local CQ6awbXaBQ = CQsHZ9dL.getParent();
	local CQee5pa = CQsHZ9dL.getSource();

	if(!CQee5pa || !CQ6awbXaBQ) {
		CQsHZ9dL.setValid(false);
		return;
	}

}

function proc_appendage_DemonicLanceAwakening(CQXcaKU3E)
{
	if(!CQXcaKU3E)	return;
	local CQxf47fHfUK = CQXcaKU3E.getParent();
	if(!CQxf47fHfUK)
	{
		CQXcaKU3E.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DemonicLanceAwakening(CQP1EYCi)
{
	if(!CQP1EYCi)	return;
	local CQ9Jjueg31 = CQP1EYCi.getParent();
	
	return;
}

function onEnd_appendage_DemonicLanceAwakening(CQtsHHk)
{
	if(!CQtsHHk)	return;
	
	local CQBrU52SO = CQtsHHk.getParent();
	CQBrU52SO = sq_GetCNRDObjectToActiveObject(CQBrU52SO);
	if(!CQBrU52SO) return;
	
	if(!CQBrU52SO.isMovablePos(CQBrU52SO.getXPos(), CQBrU52SO.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQBrU52SO,200);
	return;
}

function drawAppend_appendage_DemonicLanceAwakening(CQvvMzDvjNa, CQDgutWd, CQR3fDlACP, CQULu23Wq, CQHZfToxFxX)
{
	if(!CQvvMzDvjNa) return;
	local CQjPAevC = CQvvMzDvjNa.getParent();
	if(!CQjPAevC)
	{
		CQvvMzDvjNa.setValid(false);
		return;
	}
	
	return;
}
