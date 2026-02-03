
function sq_AddFunctionName(CQLNGZRX)
{
	CQLNGZRX.sq_AddFunctionName("proc", "proc_appendage_BurstSlash")
	CQLNGZRX.sq_AddFunctionName("onStart", "onStart_appendage_BurstSlash")
	CQLNGZRX.sq_AddFunctionName("onEnd", "onEnd_appendage_BurstSlash")
}

function onVaildTimeEnd_appendage_BurstSlash(CQlGn8VrvP)
{
	if(!CQlGn8VrvP) return;

	local CQIENvI = CQlGn8VrvP.getParent();
	local CQ7wyoT5j = CQlGn8VrvP.getSource();

	if(!CQ7wyoT5j || !CQIENvI) {
		CQlGn8VrvP.setValid(false);
		return;
	}

}

function proc_appendage_BurstSlash(CQrxdJ3susU)
{
	if(!CQrxdJ3susU)	return;
	local CQCdA6FQ = CQrxdJ3susU.getParent();
	if(!CQCdA6FQ)
	{
		CQrxdJ3susU.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_BurstSlash(CQcMcxtkqT)
{
	if(!CQcMcxtkqT)	return;
	local CQAHPyz = CQcMcxtkqT.getParent();
	
	return;
}

function onEnd_appendage_BurstSlash(CQdJxG4px)
{
	if(!CQdJxG4px)	return;
	
	local CQysX3pUaUh = CQdJxG4px.getParent();
	CQysX3pUaUh = sq_GetCNRDObjectToActiveObject(CQysX3pUaUh);
	if(!CQysX3pUaUh) return;
	
	if(!CQysX3pUaUh.isMovablePos(CQysX3pUaUh.getXPos(), CQysX3pUaUh.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQysX3pUaUh,200);
	return;
}
