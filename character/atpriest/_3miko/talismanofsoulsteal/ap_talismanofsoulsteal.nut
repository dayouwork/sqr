
function sq_AddFunctionName(CQK6qA29nrx)
{
	CQK6qA29nrx.sq_AddFunctionName("proc", "proc_appendage_TalismanOfSoulSteal")
	CQK6qA29nrx.sq_AddFunctionName("onStart", "onStart_appendage_TalismanOfSoulSteal")
	CQK6qA29nrx.sq_AddFunctionName("onEnd", "onEnd_appendage_TalismanOfSoulSteal")
	CQK6qA29nrx.sq_AddFunctionName("onStartMap", "onStartMap_appendage_TalismanOfSoulSteal")
}

function onStartMap_appendage_TalismanOfSoulSteal(CQTC3MDC)
{
	if(!CQTC3MDC) return;
	CQTC3MDC.setValid(false);
}

function proc_appendage_TalismanOfSoulSteal(CQl4nsadm)
{
	if(!CQl4nsadm)	return;
	local CQrN8TUx = CQl4nsadm.getParent();
	if(!CQrN8TUx)
	{
		CQl4nsadm.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_TalismanOfSoulSteal(CQFXeaCIPVpm)
{
	if(!CQFXeaCIPVpm)	return;
	local CQ4GWbxIiynI = CQFXeaCIPVpm.getParent();
	
	return;
}

function onEnd_appendage_TalismanOfSoulSteal(CQoR65iw4kn6)
{
	if(!CQoR65iw4kn6)	return;
	
	local CQ22szYTu = CQoR65iw4kn6.getParent();
	CQ22szYTu = sq_GetCNRDObjectToActiveObject(CQ22szYTu);
	if(!CQ22szYTu) return;
	CQoR65iw4kn6.sq_DeleteAppendages();
	return;
}
