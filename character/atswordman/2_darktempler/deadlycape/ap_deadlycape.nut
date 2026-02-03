
function sq_AddFunctionName(CQ4eShsAruoY)
{
	CQ4eShsAruoY.sq_AddFunctionName("proc", "proc_appendage_DeadlyCape")
	CQ4eShsAruoY.sq_AddFunctionName("onStart", "onStart_appendage_DeadlyCape")
	CQ4eShsAruoY.sq_AddFunctionName("onEnd", "onEnd_appendage_DeadlyCape")
	CQ4eShsAruoY.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DeadlyCape")
}

function onVaildTimeEnd_appendage_DeadlyCape(CQQccqmrKNfgWp)
{
	if(!CQQccqmrKNfgWp) return;

	local CQLfAIRzbYP = CQQccqmrKNfgWp.getParent();
	local CQl1cVVXPtzCv = CQQccqmrKNfgWp.getSource();

	if(!CQl1cVVXPtzCv || !CQLfAIRzbYP) {
		CQQccqmrKNfgWp.setValid(false);
		return;
	}

}

function proc_appendage_DeadlyCape(CQIJCfrs5C)
{
	if(!CQIJCfrs5C)	return;
	local CQ7seUTQixUp = CQIJCfrs5C.getParent();
	local CQrW6a25VrNezo = CQIJCfrs5C.getSource();
	if(!CQrW6a25VrNezo || !CQ7seUTQixUp) {
		CQIJCfrs5C.setValid(false);
		return;
	}
	if(CQrW6a25VrNezo.isObjectType(273) && CQrW6a25VrNezo.getState() != STATE_DEADLYCAPE)
		CQIJCfrs5C.setValid(false);
	
	return;
}

function onStart_appendage_DeadlyCape(CQCvsZDKlZt)
{
	if(!CQCvsZDKlZt)	return;
	local CQcgT9tpGT7gx = CQCvsZDKlZt.getParent();
	
	return;
}

function onEnd_appendage_DeadlyCape(CQA3Kvzjda)
{
	if(!CQA3Kvzjda)	return;
	
	local CQIuyJMhODdFAM = CQA3Kvzjda.getParent();
	CQIuyJMhODdFAM = sq_GetCNRDObjectToActiveObject(CQIuyJMhODdFAM);
	if(!CQIuyJMhODdFAM) return;
	
	if(!CQIuyJMhODdFAM.isMovablePos(CQIuyJMhODdFAM.getXPos(), CQIuyJMhODdFAM.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQIuyJMhODdFAM,200);
	return;
}
