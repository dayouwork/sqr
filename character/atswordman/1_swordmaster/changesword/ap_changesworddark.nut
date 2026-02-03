
function sq_AddFunctionName(CQY8uaFiD7)
{
	CQY8uaFiD7.sq_AddFunctionName("proc", "proc_appendage_ChangeSwordDark")
	CQY8uaFiD7.sq_AddFunctionName("onStart", "onStart_appendage_ChangeSwordDark")
	CQY8uaFiD7.sq_AddFunctionName("onEnd", "onEnd_appendage_ChangeSwordDark")
	CQY8uaFiD7.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ChangeSwordDark")
}

function onVaildTimeEnd_appendage_ChangeSwordDark(CQSBNZtb8eAe)
{
	if(!CQSBNZtb8eAe) return;

	local CQfFy9xdELzYij = CQSBNZtb8eAe.getParent();
	local CQupdvZSM5K = CQSBNZtb8eAe.getSource();

	if(!CQupdvZSM5K || !CQfFy9xdELzYij) {
		CQSBNZtb8eAe.setValid(false);
		return;
	}

}

function proc_appendage_ChangeSwordDark(CQMQAoEtxqU5o)
{
	if(!CQMQAoEtxqU5o)	return;
	local CQnzcKn9JJ = CQMQAoEtxqU5o.getParent();
	local CQG9X6dCRhtD = CQMQAoEtxqU5o.getSource();
	if(!CQG9X6dCRhtD || !CQnzcKn9JJ) {
		CQMQAoEtxqU5o.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ChangeSwordDark(CQhNecXOWU7Ev3)
{
	if(!CQhNecXOWU7Ev3)	return;
	local CQpG6uaz4Fa = CQhNecXOWU7Ev3.getParent();
	
	return;
}

function onEnd_appendage_ChangeSwordDark(CQ3EeGj6nRhWb)
{
	if(!CQ3EeGj6nRhWb)	return;
	
	local CQqw54MLAy = CQ3EeGj6nRhWb.getParent();
	CQqw54MLAy = sq_GetCNRDObjectToActiveObject(CQqw54MLAy);
	if(!CQqw54MLAy) return;
	
	if(!CQqw54MLAy.isMovablePos(CQqw54MLAy.getXPos(), CQqw54MLAy.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQqw54MLAy,200);
	return;
}
