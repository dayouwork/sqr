
function sq_AddFunctionName(CQKFeKmjrqo)
{
	CQKFeKmjrqo.sq_AddFunctionName("proc", "proc_appendage_AtExecution")
	CQKFeKmjrqo.sq_AddFunctionName("onStart", "onStart_appendage_AtExecution")
	CQKFeKmjrqo.sq_AddFunctionName("onEnd", "onEnd_appendage_AtExecution")
	CQKFeKmjrqo.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_AtExecution")
}

function onVaildTimeEnd_appendage_AtExecution(CQTp67RJKJfYF)
{
	if(!CQTp67RJKJfYF) return;

	local CQsQsYBog3 = CQTp67RJKJfYF.getParent();
	local CQ6zTuOnPUz5 = CQTp67RJKJfYF.getSource();

	if(!CQ6zTuOnPUz5 || !CQsQsYBog3) {
		CQTp67RJKJfYF.setValid(false);
		return;
	}

}

function proc_appendage_AtExecution(CQe9KHQ15FKCPr)
{
	if(!CQe9KHQ15FKCPr)	return;
	local CQXNm4hDiRU = CQe9KHQ15FKCPr.getParent();
	local CQxG2zFyVbMEy = CQe9KHQ15FKCPr.getSource();
	if(!CQxG2zFyVbMEy || !CQXNm4hDiRU) {
		CQe9KHQ15FKCPr.setValid(false);
		return;
	}
	
	if(CQxG2zFyVbMEy.getState() == 12)
		CQe9KHQ15FKCPr.setValid(false);
	
	return;
}

function onStart_appendage_AtExecution(CQPEottflS)
{
	if(!CQPEottflS)	return;
	local CQ9w2DzBG97v = CQPEottflS.getParent();
	
	return;
}

function onEnd_appendage_AtExecution(CQtxi24PdYahew)
{
	if(!CQtxi24PdYahew)	return;
	
	local CQBdRTGcePj = CQtxi24PdYahew.getParent();
	CQBdRTGcePj = sq_GetCNRDObjectToActiveObject(CQBdRTGcePj);
	if(!CQBdRTGcePj) return;
	
	if(!CQBdRTGcePj.isMovablePos(CQBdRTGcePj.getXPos(), CQBdRTGcePj.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQBdRTGcePj,200);
	return;
}
