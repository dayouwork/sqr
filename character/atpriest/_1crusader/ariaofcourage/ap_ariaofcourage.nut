
function sq_AddFunctionName(CQPi58K8)
{
	CQPi58K8.sq_AddFunctionName("proc", "proc_appendage_AriaOfCourage")
	CQPi58K8.sq_AddFunctionName("onStart", "onStart_appendage_AriaOfCourage")
	CQPi58K8.sq_AddFunctionName("onEnd", "onEnd_appendage_AriaOfCourage")
	CQPi58K8.sq_AddFunctionName("getImmuneTypeDamageRate", "getImmuneTypeDamageRate_appendage_AriaOfCourage")
	
}

function getImmuneTypeDamageRate_appendage_AriaOfCourage(CQ9mavoXVT, CQvT5iRrQ, CQD7EJVlGK7)
{
	if (!CQ9mavoXVT)
		return CQvT5iRrQ;
	if(!CQ9mavoXVT.getParent())
	{
		CQ9mavoXVT.setValid(false);
		return;
	}
	
	local CQRBj6I5 = CQ9mavoXVT.getVar("DeRate").getInt(0);
	CQRBj6I5 = CQRBj6I5 > 99 ? 99:CQRBj6I5;
	
	return CQvT5iRrQ - CQRBj6I5;
}

function proc_appendage_AriaOfCourage(CQuFHxqss)
{
	if(!CQuFHxqss)	return;
	local CQMpUygQ2GD = CQuFHxqss.getParent();
	if(!CQMpUygQ2GD)
	{
		CQuFHxqss.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_AriaOfCourage(CQnQ1GN4)
{
	
}

function onStart_appendage_AriaOfCourage(CQGzu3tJZu)
{
	if(!CQGzu3tJZu)	return;
	local CQh9flzpjDQQ = CQGzu3tJZu.getParent();
	appendage_onStart_AriaOfCourage(CQGzu3tJZu);
	return;
}

function onEnd_appendage_AriaOfCourage(CQpNur4hy)
{
	if(!CQpNur4hy)	return;
	
	return;
}
