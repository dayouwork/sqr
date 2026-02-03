
function sq_AddFunctionName(CQfCXr8R)
{
	CQfCXr8R.sq_AddFunctionName("drawAppend", "drawAppend_appendage_Decollation")
	CQfCXr8R.sq_AddFunctionName("proc", "proc_appendage_Decollation")
	CQfCXr8R.sq_AddFunctionName("onStart", "onStart_appendage_Decollation")
	CQfCXr8R.sq_AddFunctionName("onEnd", "onEnd_appendage_Decollation")
	CQfCXr8R.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Decollation")
}

function onVaildTimeEnd_appendage_Decollation(CQuSeSLFmZEK)
{
	if(!CQuSeSLFmZEK) return;

	local CQMi6MpuD = CQuSeSLFmZEK.getParent();
	local CQnosjnY7QS = CQuSeSLFmZEK.getSource();

	if(!CQnosjnY7QS || !CQMi6MpuD) {
		CQuSeSLFmZEK.setValid(false);
		return;
	}

}

function proc_appendage_Decollation(CQGqTwdB)
{
	if(!CQGqTwdB)	return;
	local CQhzJOXANj = CQGqTwdB.getParent();
	if(!CQhzJOXANj)
	{
		CQGqTwdB.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_Decollation(CQp9mBwrxoqd)
{
	
}

function onStart_appendage_Decollation(CQ3NJRj8J)
{
	if(!CQ3NJRj8J)	return;
	local CQqGmmMXRgy = CQ3NJRj8J.getParent();
	appendage_onStart_Decollation(CQ3NJRj8J);
	return;
}

function onEnd_appendage_Decollation(CQKE2KAr)
{
	if(!CQKE2KAr)	return;
	
	local CQTwi6el4D = CQKE2KAr.getParent();
	CQTwi6el4D = sq_GetCNRDObjectToActiveObject(CQTwi6el4D);
	if(!CQTwi6el4D) return;
	
	if(!CQTwi6el4D.isMovablePos(CQTwi6el4D.getXPos(), CQTwi6el4D.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQTwi6el4D,200);
	return;
}

function drawAppend_appendage_Decollation(CQsxRck5ndko, CQ6dDuHsC, CQeMvGiqTCv, CQXHB4Yj, CQxaYl7J8r)
{
	if(!CQsxRck5ndko) return;
	local CQPeVWKoQZ4X = CQsxRck5ndko.getParent();
	if(!CQPeVWKoQZ4X)
	{
		CQsxRck5ndko.setValid(false);
		return;
	}
	
	return;
}
