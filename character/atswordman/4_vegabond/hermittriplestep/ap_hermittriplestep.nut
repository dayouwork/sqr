
function sq_AddFunctionName(CQ8LK9ogsT)
{
	CQ8LK9ogsT.sq_AddFunctionName("proc", "proc_appendage_HermitTripleStep")
	CQ8LK9ogsT.sq_AddFunctionName("onStart", "onStart_appendage_HermitTripleStep")
	CQ8LK9ogsT.sq_AddFunctionName("onEnd", "onEnd_appendage_HermitTripleStep")
	CQ8LK9ogsT.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_HermitTripleStep")
}

function onVaildTimeEnd_appendage_HermitTripleStep(CQaEfZtiKU7clY)
{
	if(!CQaEfZtiKU7clY) return;

	local CQ32XuGbx7VXyp = CQaEfZtiKU7clY.getParent();
	local CQqKxGufawe = CQaEfZtiKU7clY.getSource();

	if(!CQqKxGufawe || !CQ32XuGbx7VXyp) {
		CQaEfZtiKU7clY.setValid(false);
		return;
	}

}

function proc_appendage_ZweiVoltageEx(CQKIX4cDRI4on)
{
	if(!CQKIX4cDRI4on)	return;
	local CQTWel6yW5 = CQKIX4cDRI4on.getParent();
	local CQsv5WJc4qRc = CQKIX4cDRI4on.getSource();
	if(!CQsv5WJc4qRc || !CQTWel6yW5) {
		CQKIX4cDRI4on.setValid(false);
		return;
	}
	if(CQsv5WJc4qRc.getState() == 13 || CQsv5WJc4qRc.getState() == 23)
		CQKIX4cDRI4on.setValid(false);
	return;
}

function onStart_appendage_HermitTripleStep(CQ6gaDUVnHARcm)
{
	if(!CQ6gaDUVnHARcm)	return;
	local CQe3k1fPA3z = CQ6gaDUVnHARcm.getParent();
	
	return;
}

function onEnd_appendage_HermitTripleStep(CQXLJkCeTUKXY)
{
	if(!CQXLJkCeTUKXY)	return;
	
	local CQxOmes7iF = CQXLJkCeTUKXY.getParent();
	CQxOmes7iF = sq_GetCNRDObjectToActiveObject(CQxOmes7iF);
	if(!CQxOmes7iF) return;
	
	if(!CQxOmes7iF.isMovablePos(CQxOmes7iF.getXPos(), CQxOmes7iF.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQxOmes7iF,200);
	return;
}
