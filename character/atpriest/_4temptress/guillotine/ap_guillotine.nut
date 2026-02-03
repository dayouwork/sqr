
function sq_AddFunctionName(CQw4JcrUWQx)
{
	CQw4JcrUWQx.sq_AddFunctionName("proc", "proc_appendage_Guillotine")
	CQw4JcrUWQx.sq_AddFunctionName("onStart", "onStart_appendage_Guillotine")
	CQw4JcrUWQx.sq_AddFunctionName("onEnd", "onEnd_appendage_Guillotine")
}

function onStart_appendage_Guillotine(CQZZmuTg)
{
	if(!CQZZmuTg)	return;
	local CQzA1G2Mn4 = CQZZmuTg.getParent();
	appendage_onStart_Guillotine(CQZZmuTg);
	return;
}

function appendage_onStart_Guillotine(CQOui4iuAm15)
{
	if(!CQOui4iuAm15)	return;
	local CQ8URzYvT = CQOui4iuAm15.getParent();
	CQ8URzYvT = sq_GetCNRDObjectToActiveObject(CQ8URzYvT);
	if(!CQ8URzYvT) return;
	
	local CQWkDW7diR8 = CQOui4iuAm15.getSource();
	CQWkDW7diR8 = sq_GetCNRDObjectToSQRCharacter(CQWkDW7diR8);
	if(!isSameObject(CQ8URzYvT, CQWkDW7diR8))
		return;
	sq_SendMessage(CQ8URzYvT, OBJECT_MESSAGE_INVINCIBLE, 1, 0);
}

function proc_appendage_Guillotine(CQV6YDKA)
{
	if(!CQV6YDKA)	return;
	local CQYCV2oWQD = CQV6YDKA.getParent();
	local CQSSYkvxGdGv = CQV6YDKA.getSource();
	CQSSYkvxGdGv = sq_GetCNRDObjectToSQRCharacter(CQSSYkvxGdGv);
	if(!CQYCV2oWQD || !CQSSYkvxGdGv)
	{
		CQV6YDKA.setValid(false);
		return;
	}
	
	if(isSameObject(CQYCV2oWQD, CQSSYkvxGdGv))
		return;
	
	if(CQSSYkvxGdGv.getState() != STATE_GUILLOTINE)
		CQV6YDKA.setValid(false);
	
	return;
}

function onEnd_appendage_Guillotine(CQfiVeVXc)
{
	if(!CQfiVeVXc)	return;
	
	local CQumWAOIsAC = CQfiVeVXc.getParent();
	CQumWAOIsAC = sq_GetCNRDObjectToActiveObject(CQumWAOIsAC);
	local CQMq7NQz = CQfiVeVXc.getSource();
	CQMq7NQz = sq_GetCNRDObjectToSQRCharacter(CQMq7NQz);
	if(!CQumWAOIsAC) return;
	if(!isSameObject(CQumWAOIsAC, CQMq7NQz))
		return;
	sq_SendMessage(CQumWAOIsAC, OBJECT_MESSAGE_INVINCIBLE, 0, 0);
	return;
}
