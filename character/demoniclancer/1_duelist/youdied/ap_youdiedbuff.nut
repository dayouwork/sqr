
function sq_AddFunctionName(CQtpAeANEJO)
{
	CQtpAeANEJO.sq_AddFunctionName("proc", "proc_appendage_YouDiedBuff")
	CQtpAeANEJO.sq_AddFunctionName("onStart", "onStart_appendage_YouDiedBuff")
	CQtpAeANEJO.sq_AddFunctionName("onEnd", "onEnd_appendage_YouDiedBuff")
}

function proc_appendage_YouDiedBuff(CQBQcAeS)
{
	if(!CQBQcAeS)	return;
	local CQvzCMTYco = CQBQcAeS.getParent();
	local CQD9rh2 = CQBQcAeS.getSource();
	if(!CQvzCMTYco || !CQD9rh2)
	{
		CQBQcAeS.setValid(false);
		return;
	}
	
	
	return;
}

function onStart_appendage_YouDiedBuff(CQRN7QiCg)
{
	if(!CQRN7QiCg)	return;
	local CQiGsIYrtur = CQRN7QiCg.getParent();
	
	return;
}

function onEnd_appendage_YouDiedBuff(CQ1ETV7z)
{
	if(!CQ1ETV7z)	return;
	
	local CQUasRK6Uc = CQ1ETV7z.getParent();
	CQUasRK6Uc = sq_GetCNRDObjectToActiveObject(CQUasRK6Uc);
	if(!CQUasRK6Uc) return;
	
	return;
}
