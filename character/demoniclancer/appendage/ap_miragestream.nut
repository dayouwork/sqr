
function sq_AddFunctionName(CQZv4gT)
{
	CQZv4gT.sq_AddFunctionName("drawAppend", "drawAppend_appendage_MirageStream")
	CQZv4gT.sq_AddFunctionName("proc", "proc_appendage_MirageStream")
	CQZv4gT.sq_AddFunctionName("onStart", "onStart_appendage_MirageStream")
	CQZv4gT.sq_AddFunctionName("onEnd", "onEnd_appendage_MirageStream")
	CQZv4gT.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_MirageStream")
}

function onVaildTimeEnd_appendage_MirageStream(CQzgEq2tr)
{
	if(!CQzgEq2tr) return;

	local CQO3jIDdKDS = CQzgEq2tr.getParent();
	local CQ84GCtC = CQzgEq2tr.getSource();

	if(!CQ84GCtC || !CQO3jIDdKDS) {
		CQzgEq2tr.setValid(false);
		return;
	}

}

function proc_appendage_MirageStream(CQWZnfzOPt)
{
	if(!CQWZnfzOPt)	return;
	local CQVPMnL = CQWZnfzOPt.getParent();
	if(!CQVPMnL)
	{
		CQWZnfzOPt.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_MirageStream(CQYyuEp6u)
{
	if(!CQYyuEp6u)	return;
	local CQSnMZbLCry = CQYyuEp6u.getParent();
	appendage_onStart_MirageStream(CQYyuEp6u);
	return;
}

function onEnd_appendage_MirageStream(CQfjy89w)
{
	if(!CQfjy89w)	return;
	
	local CQu5dvZkF6 = CQfjy89w.getParent();
	CQu5dvZkF6 = sq_GetCNRDObjectToActiveObject(CQu5dvZkF6);
	if(!CQu5dvZkF6) return;
	
	if(!CQu5dvZkF6.isMovablePos(CQu5dvZkF6.getXPos(), CQu5dvZkF6.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQu5dvZkF6,200);
	return;
}

function drawAppend_appendage_MirageStream(CQMXAoE, CQnAcJhEa, CQGuX6Nm1jv, CQhmecA2, CQoT6yeGLH)
{
	if(!CQMXAoE) return;
	local CQ27eGkihg4 = CQMXAoE.getParent();
	if(!CQ27eGkihg4)
	{
		CQMXAoE.setValid(false);
		return;
	}
	
	return;
}
