
function sq_AddFunctionName(CQY2ELgHxQ)
{
	CQY2ELgHxQ.sq_AddFunctionName("proc", "proc_appendage_DoubleShot")
	CQY2ELgHxQ.sq_AddFunctionName("onStart", "onStart_appendage_DoubleShot")
	CQY2ELgHxQ.sq_AddFunctionName("onEnd", "onEnd_appendage_DoubleShot")
	CQY2ELgHxQ.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DoubleShot")
}

function onVaildTimeEnd_appendage_DoubleShot(CQS3h7BoaJxo)
{
	if(!CQS3h7BoaJxo) return;

	local CQfLGYOhRhLQTz = CQS3h7BoaJxo.getParent();
	local CQuOnuQMrUm = CQS3h7BoaJxo.getSource();

	if(!CQuOnuQMrUm || !CQfLGYOhRhLQTz) {
		CQS3h7BoaJxo.setValid(false);
		return;
	}

}

function proc_appendage_DoubleShot(CQGtMH3DKG)
{
	if(!CQGtMH3DKG)	return;
	local CQhbu5FbbRy3 = CQGtMH3DKG.getParent();
	local CQphdztdPy8Zzu = CQGtMH3DKG.getSource();
	if(!CQphdztdPy8Zzu || !CQhbu5FbbRy3) {
		CQGtMH3DKG.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DoubleShot(CQ34AtzVkSs)
{
	if(!CQ34AtzVkSs)	return;
	local CQqZdF4tidjFd = CQ34AtzVkSs.getParent();
	
	return;
}

function onEnd_appendage_DoubleShot(CQKPA2GcVW)
{
	if(!CQKPA2GcVW)	return;
	
	local CQTycTn7QXve = CQKPA2GcVW.getParent();
	CQTycTn7QXve = sq_GetCNRDObjectToActiveObject(CQTycTn7QXve);
	if(!CQTycTn7QXve) return;
	
	if(!CQTycTn7QXve.isMovablePos(CQTycTn7QXve.getXPos(), CQTycTn7QXve.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQTycTn7QXve,200);
	return;
}
