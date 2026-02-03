
function sq_AddFunctionName(CQxrBbyCV)
{
	CQxrBbyCV.sq_AddFunctionName("proc", "proc_appendage_HandAwakenToSin")
	CQxrBbyCV.sq_AddFunctionName("onStart", "onStart_appendage_HandAwakenToSin")
	CQxrBbyCV.sq_AddFunctionName("onEnd", "onEnd_appendage_HandAwakenToSin")
}

function proc_appendage_HandAwakenToSin(CQPYYpxOTUa)
{
	if(!CQPYYpxOTUa)	return;
	local CQ9RVLZe = CQPYYpxOTUa.getParent();
	if(!CQ9RVLZe)
	{
		CQPYYpxOTUa.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_HandAwakenToSin(CQtgW7E69R)
{
	if(!CQtgW7E69R)	return;
	local CQB38YnLayYJ = CQtgW7E69R.getParent();
	local CQvLOida1 = CQtgW7E69R.getSource();
	CQvLOida1 = sq_GetCNRDObjectToCharacter(CQvLOida1);
	if(!CQB38YnLayYJ || !CQvLOida1) return;
	
}

function onEnd_appendage_HandAwakenToSin(CQDOlHXkYdQ)
{
	if(!CQDOlHXkYdQ)	return;
	
	local CQRtL5s3 = CQDOlHXkYdQ.getParent();
	CQRtL5s3 = sq_GetCNRDObjectToActiveObject(CQRtL5s3);
	if(!CQRtL5s3) return;
	
	return;
}
