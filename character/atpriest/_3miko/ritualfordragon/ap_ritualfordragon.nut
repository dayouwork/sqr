
function sq_AddFunctionName(CQxWRKbhi5hx)
{
	CQxWRKbhi5hx.sq_AddFunctionName("drawAppend", "drawAppend_appendage_RitualForDragon")
	CQxWRKbhi5hx.sq_AddFunctionName("proc", "proc_appendage_RitualForDragon")
	CQxWRKbhi5hx.sq_AddFunctionName("onStart", "onStart_appendage_RitualForDragon")
	CQxWRKbhi5hx.sq_AddFunctionName("onEnd", "onEnd_appendage_RitualForDragon")
	CQxWRKbhi5hx.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_RitualForDragon")
}

function appendage_onStart_RitualForDragon(CQPbi7dMV)
{
	
}

function onVaildTimeEnd_appendage_RitualForDragon(CQ8hRcXDlJY)
{
	if(!CQ8hRcXDlJY) return;

	local CQW4DuwbG3XZ = CQ8hRcXDlJY.getParent();
	local CQVZvGjdd = CQ8hRcXDlJY.getSource();

	if(!CQVZvGjdd || !CQW4DuwbG3XZ) {
		CQ8hRcXDlJY.setValid(false);
		return;
	}

}

function proc_appendage_RitualForDragon(CQYXV4MVwF2)
{
	if(!CQYXV4MVwF2)	return;
	local CQSAWzAt = CQYXV4MVwF2.getParent();
	if(!CQSAWzAt)
	{
		CQYXV4MVwF2.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_RitualForDragon(CQfu8WexYb)
{
	if(!CQfu8WexYb)	return;
	local CQuUWDk7LSOR = CQfu8WexYb.getParent();
	appendage_onStart_RitualForDragon(CQfu8WexYb);
	return;
}

function onEnd_appendage_RitualForDragon(CQMk82HOh)
{
	if(!CQMk82HOh)	return;
	
	local CQn6IkuwyWH = CQMk82HOh.getParent();
	CQn6IkuwyWH = sq_GetCNRDObjectToActiveObject(CQn6IkuwyWH);
	if(!CQn6IkuwyWH) return;
	
	if(!CQn6IkuwyWH.isMovablePos(CQn6IkuwyWH.getXPos(), CQn6IkuwyWH.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQn6IkuwyWH,200);
	return;
}

function drawAppend_appendage_RitualForDragon(CQGCleY6, CQhSLP7Lm7, CQpiQNKaDwrE, CQ3m4hokz, CQqlpqR3E5E)
{
	if(!CQGCleY6) return;
	local CQK83IVH = CQGCleY6.getParent();
	if(!CQK83IVH)
	{
		CQGCleY6.setValid(false);
		return;
	}
	
	return;
}
