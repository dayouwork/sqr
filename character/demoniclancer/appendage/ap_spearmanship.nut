
function sq_AddFunctionName(CQ9Hux6)
{
	CQ9Hux6.sq_AddFunctionName("drawAppend", "drawAppend_appendage_SpearManship")
	CQ9Hux6.sq_AddFunctionName("proc", "proc_appendage_SpearManship")
	CQ9Hux6.sq_AddFunctionName("onStart", "onStart_appendage_SpearManship")
	CQ9Hux6.sq_AddFunctionName("onEnd", "onEnd_appendage_SpearManship")
	CQ9Hux6.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_SpearManship")
}

function onVaildTimeEnd_appendage_SpearManship(CQtafyJak)
{
	if(!CQtafyJak) return;

	local CQBeAFUmDC7 = CQtafyJak.getParent();
	local CQvcc3fh = CQtafyJak.getSource();

	if(!CQvcc3fh || !CQBeAFUmDC7) {
		CQtafyJak.setValid(false);
		return;
	}

}

function proc_appendage_SpearManship(CQDfClCHQe)
{
	if(!CQDfClCHQe)	return;
	local CQR1rrs = CQDfClCHQe.getParent();
	if(!CQR1rrs)
	{
		CQDfClCHQe.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_SpearManship(CQiJ6Smbc)
{
	if(!CQiJ6Smbc)	return;
	local CQ1Ie1RMsEX = CQiJ6Smbc.getParent();
	appendage_onStart_SpearManship(CQiJ6Smbc);
	return;
}

function onEnd_appendage_SpearManship(CQUW6jSD)
{
	if(!CQUW6jSD)	return;
	
	local CQHvsaWvth = CQUW6jSD.getParent();
	CQHvsaWvth = sq_GetCNRDObjectToActiveObject(CQHvsaWvth);
	if(!CQHvsaWvth) return;
	
	if(!CQHvsaWvth.isMovablePos(CQHvsaWvth.getXPos(), CQHvsaWvth.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQHvsaWvth,200);
	return;
}

function drawAppend_appendage_SpearManship(CQjgTZl, CQQhJ93VU, CQL4mbFW, CQlZ2otxTy, CQIPoK8)
{
	if(!CQjgTZl) return;
	local CQ7y27LIB = CQjgTZl.getParent();
	if(!CQ7y27LIB)
	{
		CQjgTZl.setValid(false);
		return;
	}
	
	return;
}
