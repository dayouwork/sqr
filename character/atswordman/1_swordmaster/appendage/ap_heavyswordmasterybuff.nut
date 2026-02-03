
function sq_AddFunctionName(CQ8t8UUfcBFh45)
{
	CQ8t8UUfcBFh45.sq_AddFunctionName("proc", "proc_appendage_HeavySwordMasteryBuff")
	CQ8t8UUfcBFh45.sq_AddFunctionName("onStart", "onStart_appendage_HeavySwordMasteryBuff")
	CQ8t8UUfcBFh45.sq_AddFunctionName("onEnd", "onEnd_appendage_HeavySwordMasteryBuff")
	CQ8t8UUfcBFh45.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_HeavySwordMasteryBuff")
}

function onVaildTimeEnd_appendage_HeavySwordMasteryBuff(CQWbWafVscY)
{
	if(!CQWbWafVscY) return;

	local CQVh7ZCPgOXC5 = CQWbWafVscY.getParent();
	local CQY4I9sct7 = CQWbWafVscY.getSource();

	if(!CQY4I9sct7 || !CQVh7ZCPgOXC5) {
		CQWbWafVscY.setValid(false);
		return;
	}

}

function proc_appendage_HeavySwordMasteryBuff(CQSZlyq75z3H)
{
	if(!CQSZlyq75z3H)	return;
	local CQfPLF2ZUsis14 = CQSZlyq75z3H.getParent();
	local CQuyQ3DeA4d = CQSZlyq75z3H.getSource();
	if(!CQuyQ3DeA4d || !CQfPLF2ZUsis14) {
		CQSZlyq75z3H.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_HeavySwordMasteryBuff(CQMn3TWTTqOn2)
{
	if(!CQMn3TWTTqOn2)	return;
	local CQnjprl4oE = CQMn3TWTTqOn2.getParent();
	
	return;
}

function onEnd_appendage_HeavySwordMasteryBuff(CQG53S3aB2J8)
{
	if(!CQG53S3aB2J8)	return;
	
	local CQhXpMFmwnnNB2 = CQG53S3aB2J8.getParent();
	CQhXpMFmwnnNB2 = sq_GetCNRDObjectToActiveObject(CQhXpMFmwnnNB2);
	if(!CQhXpMFmwnnNB2) return;
	
	if(!CQhXpMFmwnnNB2.isMovablePos(CQhXpMFmwnnNB2.getXPos(), CQhXpMFmwnnNB2.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQhXpMFmwnnNB2,200);
	return;
}
