
function sq_AddFunctionName(CQZVHxa7bbva)
{
	CQZVHxa7bbva.sq_AddFunctionName("proc", "proc_appendage_HeavySin")
	CQZVHxa7bbva.sq_AddFunctionName("onStart", "onStart_appendage_HeavySin")
	CQZVHxa7bbva.sq_AddFunctionName("onEnd", "onEnd_appendage_HeavySin")
}

function proc_appendage_HeavySin(CQzDUyUOX)
{
	if(!CQzDUyUOX)	return;
	local CQOo1GfwkNw = CQzDUyUOX.getParent();
	if(!CQOo1GfwkNw)
	{
		CQzDUyUOX.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_HeavySin(CQ8qi3CT)
{
	
}

function onStart_appendage_HeavySin(CQkGzcFk)
{
	if(!CQkGzcFk)	return;
	local CQouo6AE = CQkGzcFk.getParent();
	appendage_onStart_HeavySin(CQkGzcFk);
	return;
}

function onEnd_appendage_HeavySin(CQfBfS1mGxP)
{
	if(!CQfBfS1mGxP)	return;
	
	local CQuFS1S3 = CQfBfS1mGxP.getParent();
	CQuFS1S3 = sq_GetCNRDObjectToActiveObject(CQuFS1S3);
	if(!CQuFS1S3) return;
	
	return;
}
